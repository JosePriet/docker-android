.class public final Lfr/testudo/spacecorsair/mod/ModUpdate;
.super Ljava/lang/Object;
.source "ModUpdate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModUpdate$Job;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;,
        Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;
    }
.end annotation


# static fields
.field private static final ACTION:Ljava/lang/String; = "fr.testudo.spacecorsair.mod.UPDATE_INSTALL"

.field static final BASE:Ljava/lang/String; = "https://github.com/JosePriet/docker-android/releases/download/channel-stable/"

.field static final DAY_MS:J = 0x44aa200L

.field static final MARGIN:J = 0x1400000L

.field private static final PREFS:Ljava/lang/String; = "corsair_update"

.field static final PUB:Ljava/lang/String; = "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEwwv/CvQj2cg3ChnIOPTfwkLaxXUDJ1dYJ34bPAsZimbvTYn1i7TMod0MIEWB2ijJJWkso+yh4f9pHGetaTA/1Q=="

.field static volatile allDone:J

.field static volatile allTotal:J

.field private static app:Landroid/content/Context;

.field private static autoDone:Z

.field private static volatile busy:Z

.field private static final checkLock:Ljava/lang/Object;

.field static volatile currentPack:Ljava/lang/String;

.field private static front:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field static volatile last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

.field private static volatile launching:Z

.field private static menuLabel:Landroid/widget/TextView;

.field private static offer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/app/AlertDialog;",
            ">;"
        }
    .end annotation
.end field

.field static volatile packDone:J

.field static volatile packTotal:J

.field private static panelRefresh:Ljava/lang/Runnable;

.field static volatile pauseDownload:Z

.field private static receiver:Z

.field private static volatile restartNeeded:Z

.field private static volatile status:Ljava/lang/String;

.field static volatile transferring:Z

.field private static ui:Landroid/os/Handler;

.field private static waitUntil:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 182
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->currentPack:Ljava/lang/String;

    .line 193
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    .line 329
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->checkLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .registers 1

    .prologue
    .line 60
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1002(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 60
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(J)J
    .registers 2

    .prologue
    .line 60
    sput-wide p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->waitUntil:J

    return-wide p0
.end method

.method static synthetic access$1102(Z)Z
    .registers 1

    .prologue
    .line 60
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    return p0
.end method

.method static synthetic access$1200()V
    .registers 0

    .prologue
    .line 60
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 60
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->openLink(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1402(Z)Z
    .registers 1

    .prologue
    .line 60
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    return p0
.end method

.method static synthetic access$200(Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 1

    .prologue
    .line 60
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->prompt(Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Runnable;)V
    .registers 1

    .prologue
    .line 60
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 60
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->execute(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V
    .registers 2

    .prologue
    .line 60
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->work(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V

    return-void
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .prologue
    .line 60
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z

    return p0
.end method

.method static synthetic access$700(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 60
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V
    .registers 3

    .prologue
    .line 60
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$902(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .prologue
    .line 60
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->panelRefresh:Ljava/lang/Runnable;

    return-object p0
.end method

.method static applyPatch(Ljava/io/File;Ljava/io/InputStream;Ljava/io/File;)V
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 141
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    move-object/from16 v0, p1

    invoke-direct {v3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 142
    const/4 v3, 0x4

    new-array v3, v3, [B

    invoke-virtual {v2, v3}, Ljava/io/DataInputStream;->readFully([B)V

    .line 143
    const-string v4, "SCP1"

    new-instance v5, Ljava/lang/String;

    const-string v6, "US-ASCII"

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_29

    new-instance v2, Ljava/io/IOException;

    const-string v3, "not a patch"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 144
    :cond_29
    const/16 v3, 0x20

    new-array v3, v3, [B

    const/16 v4, 0x20

    new-array v6, v4, [B

    invoke-virtual {v2, v3}, Ljava/io/DataInputStream;->readFully([B)V

    invoke-virtual {v2, v6}, Ljava/io/DataInputStream;->readFully([B)V

    .line 145
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v8

    .line 146
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModContent;->hex([B)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModContent;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    new-instance v2, Ljava/io/IOException;

    const-string v3, "patch is for another installed version"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 147
    :cond_51
    new-instance v7, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/util/zip/InflaterInputStream;

    invoke-direct {v4, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    const/high16 v2, 0x10000

    invoke-direct {v3, v4, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v7, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 148
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v10

    .line 149
    new-instance v11, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    move-object/from16 v0, p0

    invoke-direct {v11, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 150
    new-instance v12, Ljava/io/FileOutputStream;

    move-object/from16 v0, p2

    invoke-direct {v12, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 151
    const-wide/16 v2, 0x0

    .line 152
    const/4 v4, 0x0

    .line 154
    const/high16 v5, 0x10000

    :try_start_7d
    new-array v13, v5, [B

    .line 156
    :cond_7f
    invoke-virtual {v7}, Ljava/io/DataInputStream;->read()I

    move-result v5

    .line 157
    if-nez v5, :cond_ab

    .line 169
    cmp-long v2, v2, v8

    if-nez v2, :cond_155

    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z
    :try_end_90
    .catchall {:try_start_7d .. :try_end_90} :catchall_dc

    move-result v2

    if-eqz v2, :cond_155

    const/4 v3, 0x1

    .line 170
    :goto_94
    if-nez v3, :cond_158

    :try_start_96
    new-instance v2, Ljava/io/IOException;

    const-string v4, "rebuilt game does not match the release"

    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_9e
    .catchall {:try_start_96 .. :try_end_9e} :catchall_9e

    .line 172
    :catchall_9e
    move-exception v2

    :goto_9f
    :try_start_9f
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_a2
    .catch Ljava/lang/Throwable; {:try_start_9f .. :try_end_a2} :catch_166

    .line 173
    :goto_a2
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V

    .line 174
    if-nez v3, :cond_aa

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 175
    :cond_aa
    throw v2

    .line 158
    :cond_ab
    const/4 v14, 0x1

    if-ne v5, v14, :cond_104

    .line 159
    :try_start_ae
    invoke-virtual {v7}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v14

    invoke-virtual {v7}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 160
    if-ltz v5, :cond_d4

    const-wide/16 v16, 0x0

    cmp-long v16, v14, v16

    if-ltz v16, :cond_d4

    int-to-long v0, v5

    move-wide/from16 v16, v0

    add-long v16, v16, v14

    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v18

    cmp-long v16, v16, v18

    if-gtz v16, :cond_d4

    int-to-long v0, v5

    move-wide/from16 v16, v0

    add-long v16, v16, v2

    cmp-long v16, v16, v8

    if-lez v16, :cond_df

    :cond_d4
    new-instance v2, Ljava/io/IOException;

    const-string v3, "bad copy"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 172
    :catchall_dc
    move-exception v2

    move v3, v4

    goto :goto_9f

    .line 161
    :cond_df
    invoke-virtual {v11, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 162
    :goto_e2
    if-lez v5, :cond_7f

    const/4 v14, 0x0

    array-length v15, v13

    invoke-static {v5, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-virtual {v11, v13, v14, v15}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v14

    if-gtz v14, :cond_f8

    new-instance v2, Ljava/io/IOException;

    const-string v3, "short read"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_f8
    const/4 v15, 0x0

    invoke-virtual {v12, v13, v15, v14}, Ljava/io/OutputStream;->write([BII)V

    const/4 v15, 0x0

    invoke-virtual {v10, v13, v15, v14}, Ljava/security/MessageDigest;->update([BII)V

    sub-int/2addr v5, v14

    int-to-long v14, v14

    add-long/2addr v2, v14

    goto :goto_e2

    .line 163
    :cond_104
    const/4 v14, 0x2

    if-ne v5, v14, :cond_13c

    .line 164
    invoke-virtual {v7}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 165
    if-ltz v5, :cond_113

    int-to-long v14, v5

    add-long/2addr v14, v2

    cmp-long v14, v14, v8

    if-lez v14, :cond_126

    :cond_113
    new-instance v2, Ljava/io/IOException;

    const-string v3, "bad data"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 166
    :cond_11b
    const/4 v15, 0x0

    invoke-virtual {v12, v13, v15, v14}, Ljava/io/OutputStream;->write([BII)V

    const/4 v15, 0x0

    invoke-virtual {v10, v13, v15, v14}, Ljava/security/MessageDigest;->update([BII)V

    sub-int/2addr v5, v14

    int-to-long v14, v14

    add-long/2addr v2, v14

    :cond_126
    if-lez v5, :cond_7f

    const/4 v14, 0x0

    array-length v15, v13

    invoke-static {v5, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-virtual {v7, v13, v14, v15}, Ljava/io/DataInputStream;->read([BII)I

    move-result v14

    if-gtz v14, :cond_11b

    new-instance v2, Ljava/io/IOException;

    const-string v3, "short patch"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 167
    :cond_13c
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bad op "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_155
    .catchall {:try_start_ae .. :try_end_155} :catchall_dc

    .line 169
    :cond_155
    const/4 v3, 0x0

    goto/16 :goto_94

    .line 172
    :cond_158
    :try_start_158
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_15b
    .catch Ljava/lang/Throwable; {:try_start_158 .. :try_end_15b} :catch_164

    .line 173
    :goto_15b
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V

    .line 174
    if-nez v3, :cond_163

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 176
    :cond_163
    return-void

    .line 172
    :catch_164
    move-exception v2

    goto :goto_15b

    :catch_166
    move-exception v4

    goto/16 :goto_a2
.end method

.method static b64(Ljava/lang/String;)[B
    .registers 9

    .prologue
    const/4 v3, 0x0

    .line 914
    const-string v4, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    .line 915
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 917
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    array-length v7, v6

    move v2, v3

    move v0, v3

    move v1, v3

    :goto_10
    if-ge v2, v7, :cond_30

    aget-char v3, v6, v2

    .line 918
    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 919
    if-gez v3, :cond_1d

    .line 917
    :cond_1a
    :goto_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 920
    :cond_1d
    shl-int/lit8 v1, v1, 0x6

    or-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x6

    .line 921
    const/16 v3, 0x8

    if-lt v0, v3, :cond_1a

    add-int/lit8 v0, v0, -0x8

    shr-int v3, v1, v0

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v5, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1a

    .line 923
    :cond_30
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static base()Ljava/lang/String;
    .registers 2

    .prologue
    .line 223
    const-string v0, "corsair_upd_url"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 224
    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2b

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    :goto_16
    return-object v0

    :cond_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_2b
    const-string v0, "https://github.com/JosePriet/docker-android/releases/download/channel-stable/"

    goto :goto_16
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .registers 7

    .prologue
    .line 865
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 866
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 867
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 868
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 869
    return-object v0
.end method

.method static chainFor(Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;I)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;",
            "I)",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;",
            ">;"
        }
    .end annotation

    .prologue
    .line 129
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 130
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->packs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->build:I

    if-eq v3, p1, :cond_1f

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->build:I

    if-nez v3, :cond_b

    :cond_1f
    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->api:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_b

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->revoked:Ljava/util/Set;

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 131
    :cond_32
    return-object v1
.end method

.method static complete(Ljava/io/File;JLjava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 231
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static dismissUpdates()V
    .registers 2

    .prologue
    .line 890
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_11

    const/4 v0, 0x0

    .line 891
    :goto_5
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 892
    :cond_10
    return-void

    .line 890
    :cond_11
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    goto :goto_5
.end method

.method static download(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 483
    invoke-static {p1, p2, p3, p4}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 486
    :goto_8
    return-void

    :cond_9
    move v0, v1

    .line 485
    :goto_a
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferPoint(Z)V

    .line 486
    :try_start_d
    invoke-static/range {p0 .. p5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->download1(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V
    :try_end_10
    .catch Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged; {:try_start_d .. :try_end_10} :catch_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_13

    goto :goto_8

    .line 487
    :catch_11
    move-exception v0

    throw v0

    .line 488
    :catch_13
    move-exception v4

    .line 489
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    if-eqz v2, :cond_1d

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-eqz v2, :cond_1d

    throw v4

    .line 490
    :cond_1d
    invoke-static {p1, p4}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partial(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 491
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_88

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v2, v6, v8

    if-lez v2, :cond_88

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v2, v6, p2

    if-gez v2, :cond_88

    move v2, v1

    .line 492
    :goto_3a
    const-string v6, "update"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "download try "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " stopped at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ": "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_8a

    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    const-string v5, "download damaged"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8a

    .line 494
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download was damaged and was deleted. Tap the button again to download it again."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_88
    move v2, v3

    .line 491
    goto :goto_3a

    .line 496
    :cond_8a
    const/4 v4, 0x6

    if-lt v0, v4, :cond_99

    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download stopped. Tap the button again to continue where it stopped."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 497
    :cond_99
    if-nez v2, :cond_a2

    const-wide/16 v4, 0x7d0

    int-to-long v6, v0

    mul-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 484
    :cond_a2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_a
.end method

.method private static download1(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 503
    move-object/from16 v0, p1

    move-object/from16 v1, p4

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partial(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    .line 504
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 505
    :goto_12
    cmp-long v6, v4, p2

    if-nez v6, :cond_33

    move-wide/from16 v0, p2

    move-object/from16 v2, p4

    invoke-static {v10, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 506
    move-object/from16 v0, p1

    invoke-virtual {v10, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_15f

    new-instance v4, Ljava/io/IOException;

    const-string v5, "could not save the download"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 504
    :cond_30
    const-wide/16 v4, 0x0

    goto :goto_12

    .line 509
    :cond_33
    cmp-long v6, v4, p2

    if-ltz v6, :cond_3c

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    const-wide/16 v4, 0x0

    .line 510
    :cond_3c
    const/4 v6, 0x0

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferPoint(Z)V

    .line 511
    move-object/from16 v0, p0

    invoke-static {v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 512
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xce

    if-ne v6, v7, :cond_a2

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_a2

    const/4 v6, 0x1

    .line 513
    :goto_55
    const-wide/16 v8, 0x0

    cmp-long v7, v4, v8

    if-lez v7, :cond_a4

    if-eqz v6, :cond_96

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bytes "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/16 v8, 0x1

    sub-long v8, p2, v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-wide/from16 v0, p2

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Content-Range"

    invoke-virtual {v11, v8}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a4

    .line 514
    :cond_96
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 515
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 516
    new-instance v4, Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;-><init>()V

    throw v4

    .line 512
    :cond_a2
    const/4 v6, 0x0

    goto :goto_55

    .line 519
    :cond_a4
    const-string v7, "Content-Length"

    invoke-virtual {v11, v7}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    sub-long v12, p2, v4

    cmp-long v7, v8, v12

    if-lez v7, :cond_bd

    .line 520
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 521
    new-instance v4, Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;-><init>()V

    throw v4

    .line 523
    :cond_bd
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    .line 524
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v10, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 526
    const/high16 v6, 0x10000

    :try_start_c8
    new-array v14, v6, [B

    .line 527
    const-wide/16 v8, 0x0

    move-wide v6, v4

    .line 530
    :goto_cd
    cmp-long v4, v6, p2

    if-gez v4, :cond_104

    .line 531
    sget-boolean v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    if-eqz v4, :cond_f0

    sget-boolean v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-eqz v4, :cond_f0

    new-instance v4, Ljava/io/IOException;

    const-string v5, "Paused"

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_e5
    .catchall {:try_start_c8 .. :try_end_e5} :catchall_e5

    .line 537
    :catchall_e5
    move-exception v4

    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v4

    .line 532
    :cond_f0
    const/4 v4, 0x0

    sub-long v16, p2, v6

    :try_start_f3
    array-length v5, v14

    int-to-long v0, v5

    move-wide/from16 v18, v0

    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v16

    move-wide/from16 v0, v16

    long-to-int v5, v0

    invoke-virtual {v12, v14, v4, v5}, Ljava/io/InputStream;->read([BII)I
    :try_end_101
    .catchall {:try_start_f3 .. :try_end_101} :catchall_e5

    move-result v4

    .line 533
    if-gtz v4, :cond_11d

    .line 537
    :cond_104
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 538
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v4, v4, p2

    if-eqz v4, :cond_138

    new-instance v4, Ljava/io/IOException;

    const-string v5, "download incomplete"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 534
    :cond_11d
    const/4 v5, 0x0

    :try_start_11e
    invoke-virtual {v13, v14, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v4, v4

    add-long/2addr v6, v4

    .line 535
    if-eqz p5, :cond_160

    sub-long v4, v6, v8

    const-wide/32 v16, 0x40000

    cmp-long v4, v4, v16

    if-lez v4, :cond_160

    move-object/from16 v0, p5

    move-wide/from16 v1, p2

    invoke-interface {v0, v6, v7, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;->at(JJ)V
    :try_end_135
    .catchall {:try_start_11e .. :try_end_135} :catchall_e5

    move-wide v4, v6

    :goto_136
    move-wide v8, v4

    .line 536
    goto :goto_cd

    .line 539
    :cond_138
    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModContent;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14f

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    new-instance v4, Ljava/io/IOException;

    const-string v5, "download damaged (checksum)"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 540
    :cond_14f
    move-object/from16 v0, p1

    invoke-virtual {v10, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_15f

    new-instance v4, Ljava/io/IOException;

    const-string v5, "could not save the download"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 541
    :cond_15f
    return-void

    :cond_160
    move-wide v4, v8

    goto :goto_136
.end method

.method static downloading()Z
    .registers 1

    .prologue
    .line 183
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z

    return v0
.end method

.method private static execute(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 545
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-eq p1, v0, :cond_11

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download size changed. Check the new size and try again."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 546
    :cond_11
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->plan(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v2

    .line 547
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 548
    if-eqz p2, :cond_37

    iget-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    iget-wide v4, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_2b

    iget-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    iget-wide v4, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_4f

    .line 550
    :cond_2b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download size changed. Check the new size and try again."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 548
    :cond_37
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v4, v3, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_2b

    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v4, v3, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_2b

    .line 551
    :cond_4f
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v4

    if-eqz p2, :cond_6b

    iget-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    :goto_5b
    cmp-long v0, v4, v0

    if-gez v0, :cond_70

    .line 552
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not enough free space on the phone."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 551
    :cond_6b
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    goto :goto_5b

    .line 554
    :cond_70
    if-eqz p2, :cond_82

    :try_start_72
    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->runGame(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_92

    .line 559
    :goto_75
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-ne v0, v2, :cond_81

    :try_start_79
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->plan(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_81} :catch_a9

    .line 561
    :cond_81
    :goto_81
    return-void

    .line 555
    :cond_82
    :try_start_82
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_a0

    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->myBuild(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->runContent(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;I)V
    :try_end_91
    .catchall {:try_start_82 .. :try_end_91} :catchall_92

    goto :goto_75

    .line 559
    :catchall_92
    move-exception v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-ne v1, v2, :cond_9f

    :try_start_97
    iget-object v1, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->plan(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_97 .. :try_end_9f} :catch_ad

    .line 560
    :cond_9f
    :goto_9f
    throw v0

    .line 556
    :cond_a0
    :try_start_a0
    const-string v0, "Content verified."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;
    :try_end_a8
    .catchall {:try_start_a0 .. :try_end_a8} :catchall_92

    goto :goto_75

    .line 559
    :catch_a9
    move-exception v0

    sput-object v6, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    goto :goto_81

    :catch_ad
    move-exception v1

    sput-object v6, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    goto :goto_9f
.end method

.method static fetch(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    .registers 3

    .prologue
    .line 331
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->checkLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->fetchLocked(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :catchall_9
    move-exception v0

    monitor-exit v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v0
.end method

.method private static fetchLocked(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 336
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->base()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "manifest.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->get(Ljava/lang/String;I)[B

    move-result-object v1

    .line 337
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->base()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "manifest.sig"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1000

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->get(Ljava/lang/String;I)[B

    move-result-object v2

    .line 338
    const-string v3, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEwwv/CvQj2cg3ChnIOPTfwkLaxXUDJ1dYJ34bPAsZimbvTYn1i7TMod0MIEWB2ijJJWkso+yh4f9pHGetaTA/1Q=="

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->verify([B[BLjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    const-string v1, "Update check failed: the update list is not signed by the game\'s key."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    .line 351
    :goto_4b
    return-object v0

    .line 339
    :cond_4c
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->parse(Ljava/lang/String;)Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    move-result-object v2

    .line 340
    if-eqz v2, :cond_5d

    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->seq:I

    if-gez v1, :cond_88

    :cond_5d
    const-string v1, "Update check failed: the update list could not be read."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_65} :catch_66

    goto :goto_4b

    .line 348
    :catch_66
    move-exception v1

    .line 349
    const-string v2, "Update check failed: no connection."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    .line 350
    const-string v2, "update"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "check failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    .line 341
    :cond_88
    :try_start_88
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "seq"

    const/4 v4, -0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 342
    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->seq:I

    if-ge v3, v1, :cond_a2

    const-string v1, "No new updates."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    goto :goto_4b

    .line 343
    :cond_a2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "seq"

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->seq:I

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v1, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 344
    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->plan(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 345
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->available()Z

    move-result v1

    if-eqz v1, :cond_11b

    const-string v1, "Updates are available."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_d3
    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    .line 346
    const-string v1, "update"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "manifest seq "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->seq:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " apk "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkVersion:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkBuild:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " packs "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->packs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    goto/16 :goto_4b

    .line 345
    :cond_11b
    const-string v1, "Your game is up to date."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;
    :try_end_120
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_120} :catch_66

    move-result-object v1

    goto :goto_d3
.end method

.method private static fill(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V
    .registers 15

    .prologue
    const-wide/16 v10, 0x0

    const/16 v9, 0xa

    .line 794
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 795
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 796
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 797
    if-nez v4, :cond_f0

    const/4 v0, 0x0

    move-object v1, v0

    .line 798
    :goto_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 799
    const-string v0, "Game version"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->myVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 800
    const-string v0, "Content"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModContent;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 801
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "checked"

    invoke-interface {v0, v2, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 802
    cmp-long v0, v6, v10

    if-lez v0, :cond_95

    const-string v0, "Last check"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v2

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v8}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x20

    .line 803
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v2

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v8}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 804
    :cond_95
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_aa

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 805
    :cond_aa
    if-eqz v1, :cond_183

    .line 806
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v6

    .line 807
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->myBuild(Landroid/content/Context;)I

    move-result v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->chainFor(Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_bc
    :goto_bc
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    .line 808
    if-eqz v6, :cond_f5

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_f5

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    .line 809
    :goto_d4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_bc

    const-string v8, "\n\u2022 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ": "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bc

    .line 797
    :cond_f0
    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    move-object v1, v0

    goto/16 :goto_11

    .line 808
    :cond_f5
    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->en:Ljava/lang/String;

    goto :goto_d4

    .line 811
    :cond_f8
    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v0, :cond_158

    .line 812
    const-string v0, "\n\u2022 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "New game version"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkVersion:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    iget-wide v8, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 813
    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_158

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Content after installation"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v6, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-object v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v8, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    .line 814
    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 816
    :cond_158
    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_183

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Content"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v6, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-object v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v8, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 818
    :cond_183
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->text(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 819
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-eqz v0, :cond_1a0

    const-string v0, "Working..."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->text(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    :cond_19f
    :goto_19f
    return-void

    .line 820
    :cond_1a0
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModActivation;->pending:Z

    if-eqz v0, :cond_1a8

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModActivation;->deliver(Landroid/app/Activity;)V

    goto :goto_19f

    .line 821
    :cond_1a8
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    if-eqz v0, :cond_1be

    const-string v0, "Restart the game now"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$14;

    invoke-direct {v2, p0}, Lfr/testudo/spacecorsair/mod/ModUpdate$14;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 822
    :cond_1be
    if-eqz v4, :cond_201

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    if-nez v0, :cond_201

    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_201

    .line 823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Download content"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v6, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$15;

    invoke-direct {v2, p0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModUpdate$15;-><init>(Landroid/app/Activity;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 827
    :cond_201
    if-eqz v4, :cond_278

    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v0, :cond_278

    .line 828
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update the game"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$16;

    invoke-direct {v2, p0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModUpdate$16;-><init>(Landroid/app/Activity;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 831
    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    if-nez v0, :cond_278

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Download the full game in the browser"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    const-wide/16 v8, 0x2

    iget-wide v10, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    mul-long/2addr v8, v10

    const-wide/32 v10, 0x1400000

    add-long/2addr v8, v10

    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$17;

    invoke-direct {v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$17;-><init>(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)V

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 835
    :cond_278
    const-string v0, "Check now"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$18;

    invoke-direct {v1, p0, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate$18;-><init>(Landroid/app/Activity;Landroid/content/Context;)V

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 838
    const-string v0, "Undo last update"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$19;

    invoke-direct {v1, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate$19;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 844
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModContent;->safeMode(Landroid/content/Context;)Z

    move-result v1

    .line 845
    if-eqz v1, :cond_2ce

    const-string v0, "Use downloaded content again"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2a8
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$20;

    invoke-direct {v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$20;-><init>(Landroid/content/Context;Z)V

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 851
    if-eqz v4, :cond_19f

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    if-nez v0, :cond_19f

    const-string v0, "Repair content"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$21;

    invoke-direct {v1, p0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModUpdate$21;-><init>(Landroid/app/Activity;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_19f

    .line 845
    :cond_2ce
    const-string v0, "Use built-in content only"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2a8
.end method

.method static front(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 393
    if-eqz p0, :cond_9

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->front:Ljava/lang/ref/WeakReference;

    :cond_9
    return-void
.end method

.method static get(Ljava/lang/String;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 439
    const-wide/16 v0, -0x1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 440
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 442
    :try_start_a
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 443
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 444
    :cond_13
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_33

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    if-le v4, p1, :cond_13

    new-instance v0, Ljava/io/IOException;

    const-string v3, "too large"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_2b

    .line 446
    :catchall_2b
    move-exception v0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 445
    :cond_33
    :try_start_33
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_2b

    move-result-object v0

    .line 446
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 445
    return-object v0
.end method

.method private static icon()Landroid/graphics/Bitmap;
    .registers 14

    .prologue
    const v13, 0x3f0f5c29    # 0.56f

    const v12, 0x3ee147ae    # 0.44f

    const v11, 0x3ea8f5c3    # 0.33f

    const v4, 0x3e47ae14    # 0.195f

    const v10, 0x3f051eb8    # 0.52f

    .line 738
    const/16 v7, 0x80

    .line 739
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 740
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 741
    new-instance v5, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 742
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 743
    int-to-float v1, v7

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v2

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 744
    const v1, -0xd13b10

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 745
    new-instance v1, Landroid/graphics/RectF;

    int-to-float v2, v7

    mul-float/2addr v2, v4

    int-to-float v3, v7

    mul-float/2addr v3, v4

    int-to-float v4, v7

    const v6, 0x3f4e147b    # 0.805f

    mul-float/2addr v4, v6

    int-to-float v6, v7

    const v9, 0x3f4e147b    # 0.805f

    mul-float/2addr v6, v9

    invoke-direct {v1, v2, v3, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 746
    const/4 v2, 0x0

    move v6, v2

    :goto_4a
    const/4 v2, 0x4

    if-ge v6, v2, :cond_5c

    mul-int/lit8 v2, v6, 0x5a

    add-int/lit8 v2, v2, 0xc

    int-to-float v2, v2

    const/high16 v3, 0x42840000    # 66.0f

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_4a

    .line 747
    :cond_5c
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 748
    const/4 v1, -0x1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 749
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 750
    int-to-float v2, v7

    mul-float/2addr v2, v12

    int-to-float v3, v7

    mul-float/2addr v3, v11

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float v2, v7

    mul-float/2addr v2, v13

    int-to-float v3, v7

    mul-float/2addr v3, v11

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    int-to-float v2, v7

    mul-float/2addr v2, v13

    int-to-float v3, v7

    mul-float/2addr v3, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    int-to-float v2, v7

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    int-to-float v3, v7

    mul-float/2addr v3, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 751
    int-to-float v2, v7

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    int-to-float v3, v7

    const v4, 0x3f2e147b    # 0.68f

    mul-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    int-to-float v2, v7

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    int-to-float v3, v7

    mul-float/2addr v3, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    int-to-float v2, v7

    mul-float/2addr v2, v12

    int-to-float v3, v7

    mul-float/2addr v3, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 752
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 753
    return-object v8
.end method

.method private static install(Landroid/content/Context;Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 645
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_10

    iget-object v0, p2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkUrl:Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->openLink(Landroid/content/Context;Ljava/lang/String;)V

    .line 680
    :goto_f
    return-void

    .line 646
    :cond_10
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->receiver:Z

    if-nez v0, :cond_27

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$8;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$8;-><init>()V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "fr.testudo.spacecorsair.mod.UPDATE_INSTALL"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 662
    :cond_27
    sput-boolean v10, Lfr/testudo/spacecorsair/mod/ModUpdate;->receiver:Z

    .line 663
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 664
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getPackageInstaller"

    new-array v3, v9, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v9, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 665
    const-string v0, "android.content.pm.PackageInstaller$SessionParams"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 666
    new-array v2, v10, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v9

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 667
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "createSession"

    new-array v5, v10, [Ljava/lang/Class;

    aput-object v0, v5, v9

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v10, [Ljava/lang/Object;

    aput-object v2, v3, v9

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 668
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "openSession"

    new-array v4, v10, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v9

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 669
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "openWrite"

    new-array v4, v7, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v9

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v10

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Object;

    const-string v4, "base.apk"

    aput-object v4, v3, v9

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/OutputStream;

    .line 670
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 672
    const/high16 v4, 0x10000

    :try_start_d0
    new-array v4, v4, [B

    .line 673
    :goto_d2
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_e5

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_dc
    .catchall {:try_start_d0 .. :try_end_dc} :catchall_dd

    goto :goto_d2

    .line 675
    :catchall_dd
    move-exception v1

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    throw v1

    .line 674
    :cond_e5
    :try_start_e5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "fsync"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Ljava/io/OutputStream;

    aput-object v8, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_100
    .catchall {:try_start_e5 .. :try_end_100} :catchall_dd

    .line 675
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 676
    new-instance v0, Landroid/content/Intent;

    const-string v3, "fr.testudo.spacecorsair.mod.UPDATE_INSTALL"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 677
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 678
    const/high16 v3, 0x8000000

    invoke-static {p0, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 679
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "commit"

    new-array v4, v10, [Ljava/lang/Class;

    const-class v5, Landroid/content/IntentSender;

    aput-object v5, v4, v9

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v10, [Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v0

    aput-object v0, v3, v9

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f
.end method

.method static installed()Z
    .registers 1

    .prologue
    .line 186
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    return v0
.end method

.method static launchDownload(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 572
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-eqz v0, :cond_6

    .line 584
    :goto_5
    return-void

    .line 573
    :cond_6
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z

    .line 574
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    .line 575
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    .line 576
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->currentPack:Ljava/lang/String;

    .line 577
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->packTotal:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->packDone:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->allDone:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->allTotal:J

    .line 578
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$4;

    invoke-direct {v0, p0, p1}, Lfr/testudo/spacecorsair/mod/ModUpdate$4;-><init>(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->work(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V

    goto :goto_5
.end method

.method static launchGame(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 4

    .prologue
    .line 565
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 566
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->show(Landroid/app/Activity;)V

    .line 567
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-eqz v1, :cond_13

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v1, :cond_13

    sget-object p1, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 568
    :cond_13
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$3;

    invoke-direct {v1, v0, p1}, Lfr/testudo/spacecorsair/mod/ModUpdate$3;-><init>(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->work(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V

    .line 569
    return-void
.end method

.method static mb(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 909
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.2f MB"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    long-to-double v4, p0

    const-wide v6, 0x40c3880000000000L    # 10000.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static menuEntry(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 9

    .prologue
    .line 694
    if-eqz p1, :cond_10

    if-eqz p2, :cond_10

    :try_start_4
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_10

    const-string v1, "corsair_upd_entry"

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 725
    :cond_10
    :goto_10
    return-void

    .line 695
    :cond_11
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 696
    const-string v1, "corsair_upd_entry"

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 697
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 698
    const/16 v1, 0x11

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 699
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 700
    instance-of v1, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_af

    move-object v0, v2

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    move-object v1, v0

    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 701
    :goto_32
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {v4, v5, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 703
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 704
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->icon()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 705
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 706
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 708
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 709
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 710
    const/4 v4, 0x0

    invoke-virtual {v1}, Landroid/widget/TextView;->getTextSize()F

    move-result v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 711
    invoke-virtual {v1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 712
    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 713
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 714
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 715
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->menuLabel:Landroid/widget/TextView;

    .line 716
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshLabel()V

    .line 717
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$9;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModUpdate$9;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 723
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_aa} :catch_ac

    goto/16 :goto_10

    .line 724
    :catch_ac
    move-exception v1

    goto/16 :goto_10

    .line 700
    :cond_af
    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_32
.end method

.method static myBuild(Landroid/content/Context;)I
    .registers 4

    .prologue
    .line 213
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_12

    add-int/lit16 v0, v0, -0x3e8

    :goto_11
    return v0

    :catch_12
    move-exception v0

    const/4 v0, -0x1

    goto :goto_11
.end method

.method private static myVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 217
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    :goto_f
    return-object v0

    :catch_10
    move-exception v0

    const-string v0, "?"

    goto :goto_f
.end method

.method public static onActivity(Landroid/app/Activity;)V
    .registers 5

    .prologue
    .line 362
    :try_start_0
    instance-of v0, p0, Lfr/testudo/spacecorsair/activity/Main;

    if-eqz v0, :cond_1d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->attach(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 363
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    .line 364
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->autoDone:Z

    if-nez v0, :cond_19

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->resumePending(Landroid/content/Context;)V

    .line 365
    :cond_19
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->autoDone:Z

    .line 388
    :cond_1c
    :goto_1c
    return-void

    .line 368
    :cond_1d
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->autoDone:Z

    if-nez v0, :cond_1c

    if-eqz p0, :cond_1c

    .line 369
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->autoDone:Z

    .line 370
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    .line 371
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->resumePending(Landroid/content/Context;)V

    .line 372
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 373
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    if-eqz v0, :cond_43

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->toast(Ljava/lang/String;)V

    .line 374
    :cond_43
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->online(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 375
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1770

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->waitUntil:J

    .line 376
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$1;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$1;-><init>()V

    const-string v2, "update-check"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 386
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_63} :catch_64

    goto :goto_1c

    .line 387
    :catch_64
    move-exception v0

    goto :goto_1c
.end method

.method static online(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 430
    :try_start_1
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 431
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 432
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_12} :catch_19

    move-result v0

    if-eqz v0, :cond_17

    move v0, v1

    .line 433
    :goto_16
    return v0

    .line 432
    :cond_17
    const/4 v0, 0x0

    goto :goto_16

    .line 433
    :catch_19
    move-exception v0

    move v0, v1

    goto :goto_16
.end method

.method private static open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 451
    move v1, v2

    .line 452
    :goto_2
    const/4 v0, 0x6

    if-ge v1, v0, :cond_a2

    .line 453
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 454
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 455
    const/16 v3, 0x3a98

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 456
    const/16 v3, 0x7530

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 457
    const-string v3, "User-Agent"

    const-string v4, "SpaceCorsairMod"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 460
    const-wide/16 v4, 0x0

    cmp-long v3, p1, v4

    if-lez v3, :cond_52

    const-string v3, "Range"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bytes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    :cond_52
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 462
    const/16 v4, 0x12c

    if-lt v3, v4, :cond_79

    const/16 v4, 0x190

    if-ge v3, v4, :cond_79

    .line 463
    const-string v3, "Location"

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 464
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 465
    if-eqz p0, :cond_71

    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9d

    :cond_71
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad redirect"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 469
    :cond_79
    const/16 v1, 0xc8

    if-eq v3, v1, :cond_aa

    const/16 v1, 0xce

    if-eq v3, v1, :cond_aa

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 452
    :cond_9d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_2

    .line 472
    :cond_a2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "too many redirects"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 470
    :cond_aa
    return-object v0
.end method

.method private static openLink(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 684
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 685
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 686
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_14

    .line 688
    :goto_13
    return-void

    .line 687
    :catch_14
    move-exception v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->setStatus(Ljava/lang/String;)V

    goto :goto_13
.end method

.method static parse(Ljava/lang/String;)Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;
    .registers 11

    .prologue
    .line 94
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;-><init>()V

    .line 95
    const/4 v1, 0x0

    .line 96
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v0, 0x0

    move v3, v0

    :goto_f
    if-ge v3, v5, :cond_168

    aget-object v0, v4, v3

    .line 97
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 98
    const/16 v6, 0x3d

    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 99
    if-gtz v6, :cond_24

    move v0, v1

    .line 96
    :goto_20
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_f

    .line 100
    :cond_24
    const/4 v7, 0x0

    invoke-virtual {v0, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 101
    const-string v6, "sc-manifest"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3e

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_20

    .line 102
    :cond_3e
    const-string v6, "seq"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4f

    const/4 v6, -0x1

    invoke-static {v0, v6}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->seq:I

    move v0, v1

    goto :goto_20

    .line 103
    :cond_4f
    const-string v6, "apk.version"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5b

    iput-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkVersion:Ljava/lang/String;

    move v0, v1

    goto :goto_20

    .line 104
    :cond_5b
    const-string v6, "apk.build"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    const/4 v6, -0x1

    invoke-static {v0, v6}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkBuild:I

    move v0, v1

    goto :goto_20

    .line 105
    :cond_6c
    const-string v6, "apk.sha256"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7e

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    move v0, v1

    goto :goto_20

    .line 106
    :cond_7e
    const-string v6, "apk.size"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8e

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    move v0, v1

    goto :goto_20

    .line 107
    :cond_8e
    const-string v6, "apk.url"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9a

    iput-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkUrl:Ljava/lang/String;

    move v0, v1

    goto :goto_20

    .line 108
    :cond_9a
    const-string v6, "revoked"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_aa

    iget-object v6, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->revoked:Ljava/util/Set;

    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v0, v1

    goto/16 :goto_20

    .line 109
    :cond_aa
    const-string v6, "patch"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f1

    .line 110
    const-string v6, "\\|"

    const/4 v7, -0x1

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 111
    array-length v6, v0

    const/4 v7, 0x4

    if-ge v6, v7, :cond_c0

    move v0, v1

    goto/16 :goto_20

    .line 112
    :cond_c0
    new-instance v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    invoke-direct {v6}, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;-><init>()V

    const/4 v7, 0x0

    aget-object v7, v0, v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->from:Ljava/lang/String;

    const/4 v7, 0x1

    aget-object v7, v0, v7

    iput-object v7, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->url:Ljava/lang/String;

    const/4 v7, 0x2

    aget-object v7, v0, v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->sha:Ljava/lang/String;

    const/4 v7, 0x3

    aget-object v0, v0, v7

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    .line 113
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->patches:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v1

    .line 114
    goto/16 :goto_20

    :cond_f1
    const-string v6, "pack"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15f

    .line 115
    const-string v6, "\\|"

    const/4 v7, -0x1

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 116
    array-length v0, v6

    const/4 v7, 0x6

    if-ge v0, v7, :cond_107

    move v0, v1

    goto/16 :goto_20

    .line 117
    :cond_107
    new-instance v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    invoke-direct {v7}, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;-><init>()V

    .line 118
    const/4 v0, 0x0

    aget-object v0, v6, v0

    const/4 v8, -0x1

    invoke-static {v0, v8}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->build:I

    const/4 v0, 0x1

    aget-object v0, v6, v0

    const/4 v8, -0x1

    invoke-static {v0, v8}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->api:I

    const/4 v0, 0x2

    aget-object v0, v6, v0

    iput-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    const/4 v0, 0x3

    aget-object v0, v6, v0

    iput-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->url:Ljava/lang/String;

    .line 119
    const/4 v0, 0x4

    aget-object v0, v6, v0

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    const/4 v0, 0x5

    aget-object v0, v6, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    .line 120
    array-length v0, v6

    const/4 v8, 0x6

    if-le v0, v8, :cond_162

    const/4 v0, 0x6

    aget-object v0, v6, v0

    :goto_145
    iput-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->en:Ljava/lang/String;

    array-length v0, v6

    const/4 v8, 0x7

    if-le v0, v8, :cond_165

    const/4 v0, 0x7

    aget-object v0, v6, v0

    :goto_14e
    iput-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    .line 121
    iget-object v0, v7, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    const-string v6, "[A-Za-z0-9._-]{1,64}"

    invoke-virtual {v0, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15f

    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->packs:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15f
    move v0, v1

    goto/16 :goto_20

    .line 120
    :cond_162
    const-string v0, ""

    goto :goto_145

    :cond_165
    const-string v0, ""

    goto :goto_14e

    .line 124
    :cond_168
    if-eqz v1, :cond_16c

    move-object v0, v2

    :goto_16b
    return-object v0

    :cond_16c
    const/4 v0, 0x0

    goto :goto_16b
.end method

.method static parseLong(Ljava/lang/String;)J
    .registers 3

    .prologue
    .line 911
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_9

    move-result-wide v0

    :goto_8
    return-wide v0

    :catch_9
    move-exception v0

    const-wide/16 v0, -0x1

    goto :goto_8
.end method

.method static partial(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 6

    .prologue
    .line 242
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 243
    const-string v1, "new.apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "update.scp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    :cond_14
    const-string v0, "[a-f0-9]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 244
    :goto_2f
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".part"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 243
    :cond_50
    const-string v0, ""

    goto :goto_2f
.end method

.method static partialRemaining(Ljava/io/File;JLjava/lang/String;)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const-wide/16 v0, 0x0

    .line 248
    invoke-static {p0, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partial(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 249
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 250
    :goto_10
    cmp-long v5, v2, p1

    if-gez v5, :cond_18

    sub-long/2addr p1, v2

    :cond_15
    :goto_15
    return-wide p1

    :cond_16
    move-wide v2, v0

    .line 249
    goto :goto_10

    .line 250
    :cond_18
    invoke-static {v4, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    move-wide p1, v0

    goto :goto_15
.end method

.method static patchFor(Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;Ljava/lang/String;)Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;
    .registers 10

    .prologue
    .line 283
    const/4 v1, 0x0

    .line 284
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->patches:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    .line 285
    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->from:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_30

    if-eqz v1, :cond_2d

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    iget-wide v6, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    cmp-long v3, v4, v6

    if-gez v3, :cond_30

    :cond_2d
    :goto_2d
    move-object v1, v0

    goto :goto_7

    .line 286
    :cond_2f
    return-object v1

    :cond_30
    move-object v0, v1

    goto :goto_2d
.end method

.method static declared-synchronized pauseTransfer()V
    .registers 2

    .prologue
    .line 187
    const-class v1, Lfr/testudo/spacecorsair/mod/ModUpdate;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_c

    :cond_a
    monitor-exit v1

    return-void

    :catchall_c
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static plan(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 320
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->myBuild(Landroid/content/Context;)I

    move-result v3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-ge v4, v5, :cond_1f

    const/4 v5, 0x1

    :goto_1a
    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;-><init>(Ljava/io/File;Ljava/io/File;ILfr/testudo/spacecorsair/mod/ModUpdate$Manifest;Z)V

    return-object v0

    :cond_1f
    const/4 v5, 0x0

    goto :goto_1a
.end method

.method private static declared-synchronized post(Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 900
    const-class v1, Lfr/testudo/spacecorsair/mod/ModUpdate;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    if-nez v0, :cond_12

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    monitor-exit v1

    return-void

    :catchall_19
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static declared-synchronized post2(Ljava/lang/Runnable;J)V
    .registers 6

    .prologue
    .line 894
    const-class v1, Lfr/testudo/spacecorsair/mod/ModUpdate;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    if-nez v0, :cond_12

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    monitor-exit v1

    return-void

    :catchall_19
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 220
    const-string v0, "corsair_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static prompt(Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 13

    .prologue
    const/4 v0, 0x0

    .line 397
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    .line 398
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->front:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_2a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->front:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    move-object v3, v0

    .line 399
    :goto_10
    if-eqz v3, :cond_20

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_20

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-nez v0, :cond_20

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    if-eqz v0, :cond_2c

    :cond_20
    const-string v0, "A game update is ready. Open the menu, then Updates."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->toast(Ljava/lang/String;)V

    .line 426
    :goto_29
    return-void

    :cond_2a
    move-object v3, v0

    .line 398
    goto :goto_10

    .line 401
    :cond_2c
    :try_start_2c
    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 402
    iget-boolean v5, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    .line 403
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 404
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v7

    .line 405
    if-eqz v5, :cond_e0

    .line 406
    const-string v0, "New game version"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    :cond_52
    const-string v0, "\n\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v5, :cond_126

    iget-wide v8, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    iget-wide v10, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    invoke-static {v8, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v0

    :goto_62
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    if-eqz v5, :cond_96

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_96

    const-string v0, "\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Content after installation"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v8, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v10, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    .line 415
    invoke-static {v8, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    :cond_96
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Update available"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Download update"

    .line 417
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$2;

    invoke-direct {v2, v3, v4, p0, v5}, Lfr/testudo/spacecorsair/mod/ModUpdate$2;-><init>(Landroid/app/Activity;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Later"

    .line 423
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 424
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;
    :try_end_d2
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_d2} :catch_d4

    goto/16 :goto_29

    .line 425
    :catch_d4
    move-exception v0

    const-string v0, "A game update is ready. Open the menu, then Updates."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->toast(Ljava/lang/String;)V

    goto/16 :goto_29

    .line 408
    :cond_e0
    :try_start_e0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_e8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    .line 409
    if-eqz v7, :cond_11d

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_11d

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    .line 410
    :goto_100
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_120

    const-string v2, "\n"

    :goto_108
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "\u2022 "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_123

    move-object v0, v1

    :goto_119
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e8

    .line 409
    :cond_11d
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->en:Ljava/lang/String;

    goto :goto_100

    .line 410
    :cond_120
    const-string v2, ""

    goto :goto_108

    :cond_123
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    goto :goto_119

    .line 413
    :cond_126
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v8, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;
    :try_end_131
    .catch Ljava/lang/Throwable; {:try_start_e0 .. :try_end_131} :catch_d4

    move-result-object v0

    goto/16 :goto_62
.end method

.method static quote(JJ)Ljava/lang/String;
    .registers 6

    .prologue
    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Download"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Free space required"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static refreshLabel()V
    .registers 4

    .prologue
    .line 729
    :try_start_0
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->menuLabel:Landroid/widget/TextView;

    .line 730
    if-nez v1, :cond_5

    .line 735
    :goto_4
    return-void

    .line 731
    :cond_5
    invoke-virtual {v1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    .line 732
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    if-nez v0, :cond_18

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-eqz v0, :cond_3a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->available()Z

    move-result v0

    if-eqz v0, :cond_3a

    :cond_18
    const/4 v0, 0x1

    .line 733
    :goto_19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Updates"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v0, :cond_3c

    const-string v0, " \u2022"

    :goto_2c
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 734
    :catch_38
    move-exception v0

    goto :goto_4

    .line 732
    :cond_3a
    const/4 v0, 0x0

    goto :goto_19

    .line 733
    :cond_3c
    const-string v0, ""
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3e} :catch_38

    goto :goto_2c
.end method

.method private static refreshPanel()V
    .registers 1

    .prologue
    .line 896
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->panelRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->post(Ljava/lang/Runnable;)V

    :cond_7
    return-void
.end method

.method static remaining(Ljava/io/File;JLjava/lang/String;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const-wide/16 v0, 0x0

    .line 235
    cmp-long v2, p1, v0

    if-lez v2, :cond_d

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, p1, v2

    if-lez v2, :cond_15

    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid update size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :cond_15
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 237
    :goto_1b
    return-wide v0

    :cond_1c
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partialRemaining(Ljava/io/File;JLjava/lang/String;)J

    move-result-wide v0

    goto :goto_1b
.end method

.method static restart(Landroid/app/Activity;)Z
    .registers 11

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 874
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 875
    if-eqz v3, :cond_4c

    .line 876
    const v0, 0x10008000

    invoke-virtual {v3, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 877
    const/16 v4, 0x1267

    const/high16 v5, 0x10000000

    .line 878
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v0, v6, :cond_4a

    const/high16 v0, 0x4000000

    :goto_22
    or-int/2addr v0, v5

    .line 877
    invoke-static {p0, v4, v3, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 879
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 880
    const/4 v4, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x1194

    add-long/2addr v6, v8

    invoke-virtual {v0, v4, v6, v7, v3}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3a} :catch_4e

    .line 884
    const/4 v0, 0x1

    :try_start_3b
    invoke-virtual {p0, v0}, Landroid/app/Activity;->moveTaskToBack(Z)Z
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_3e} :catch_51

    .line 885
    :goto_3e
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$22;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate$22;-><init>()V

    const-wide/16 v2, 0x7d0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->post2(Ljava/lang/Runnable;J)V

    move v0, v1

    .line 886
    :goto_49
    return v0

    :cond_4a
    move v0, v2

    .line 878
    goto :goto_22

    :cond_4c
    move v0, v2

    .line 881
    goto :goto_49

    .line 882
    :catch_4e
    move-exception v0

    move v0, v2

    goto :goto_49

    .line 884
    :catch_51
    move-exception v0

    goto :goto_3e
.end method

.method static runContent(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 587
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 588
    const-wide/16 v0, 0x0

    .line 589
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    add-long/2addr v0, v2

    move-wide v2, v0

    goto :goto_e

    .line 590
    :cond_1f
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->allTotal:J

    .line 591
    const-wide/16 v0, 0x0

    .line 592
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->want:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-wide v8, v0

    :goto_2a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    .line 593
    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferPoint(Z)V

    .line 594
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->packFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 595
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    .line 596
    if-eqz v11, :cond_63

    .line 598
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->currentPack:Ljava/lang/String;

    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packDone:J

    iget-wide v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packTotal:J

    .line 599
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->url:Ljava/lang/String;

    iget-wide v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    iget-object v4, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModUpdate$5;

    invoke-direct {v5, v8, v9, v6}, Lfr/testudo/spacecorsair/mod/ModUpdate$5;-><init>(JLfr/testudo/spacecorsair/mod/ModUpdate$Pack;)V

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->download(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V

    .line 606
    :cond_63
    iget-wide v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    invoke-static {v1, v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update refused"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 607
    :cond_92
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v1, v0, p2, v2}, Lfr/testudo/spacecorsair/mod/ModContent;->validate(Ljava/io/File;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    .line 608
    if-eqz v0, :cond_ca

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Update refused"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 609
    :cond_ca
    if-eqz v11, :cond_123

    iget-wide v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->allDone:J

    iget-wide v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packDone:J

    .line 610
    :goto_d5
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide v8, v0

    .line 611
    goto/16 :goto_2a

    .line 612
    :cond_e8
    const/4 v0, 0x1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferPoint(Z)V

    .line 613
    invoke-static {p0, v7}, Lfr/testudo/spacecorsair/mod/ModContent;->setChain(Landroid/content/Context;Ljava/util/List;)V

    .line 614
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z

    if-nez v0, :cond_f6

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModActivation;->pending:Z

    .line 615
    :cond_f6
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->restartNeeded:Z

    .line 616
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_120

    const-string v0, "Contenido instalado."

    :goto_101
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    .line 617
    const-string v0, "update"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chain set "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    return-void

    .line 616
    :cond_120
    const-string v0, "Content installed."

    goto :goto_101

    :cond_123
    move-wide v0, v8

    goto :goto_d5
.end method

.method static runGame(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 621
    iget-object v6, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    .line 622
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    if-eqz v0, :cond_c

    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkUrl:Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->openLink(Landroid/content/Context;Ljava/lang/String;)V

    .line 641
    :goto_b
    return-void

    .line 623
    :cond_c
    iget-object v7, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->apk:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 624
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 625
    new-instance v1, Ljava/io/File;

    const-string v2, "build.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkBuild:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 626
    iget-object v4, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    .line 627
    iget-wide v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    iget-object v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    invoke-static {v7, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6b

    .line 628
    if-eqz v4, :cond_8a

    .line 629
    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->delta:Ljava/io/File;

    .line 630
    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->url:Ljava/lang/String;

    iget-wide v2, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->sha:Ljava/lang/String;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModUpdate$6;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/mod/ModUpdate$6;-><init>()V

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->download(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V

    .line 631
    const-string v0, "Building the new game version..."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->setStatus(Ljava/lang/String;)V

    .line 632
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 633
    :try_start_60
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->installed:Ljava/io/File;

    invoke-static {v0, v2, v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->applyPatch(Ljava/io/File;Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_65
    .catchall {:try_start_60 .. :try_end_65} :catchall_82

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 638
    :cond_6b
    :goto_6b
    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModContent;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v1, "rebuilt game does not match the release"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 633
    :catchall_82
    move-exception v0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw v0

    .line 635
    :cond_8a
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkUrl:Ljava/lang/String;

    iget-wide v2, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    iget-object v4, v6, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModUpdate$7;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/mod/ModUpdate$7;-><init>()V

    move-object v1, v7

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->download(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Lfr/testudo/spacecorsair/mod/ModUpdate$Progress;)V

    goto :goto_6b

    .line 639
    :cond_9a
    const-string v0, "Opening the installer..."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->setStatus(Ljava/lang/String;)V

    .line 640
    invoke-static {p0, v7, v6}, Lfr/testudo/spacecorsair/mod/ModUpdate;->install(Landroid/content/Context;Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;)V

    goto/16 :goto_b
.end method

.method private static setStatus(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 898
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModUpdate;->status:Ljava/lang/String;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V

    return-void
.end method

.method static show(Landroid/app/Activity;)V
    .registers 5

    .prologue
    .line 757
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    .line 758
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 759
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 760
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 761
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 762
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 763
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 764
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 765
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Game updates"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Close"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 766
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$10;

    invoke-direct {v2, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate$10;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->panelRefresh:Ljava/lang/Runnable;

    .line 767
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModUpdate$11;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate$11;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 768
    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    .line 769
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 770
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;

    .line 771
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-nez v0, :cond_7b

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-nez v0, :cond_7b

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$12;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate$12;-><init>()V

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->work(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V

    .line 772
    :cond_7b
    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .prologue
    .line 857
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 858
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 859
    const v1, -0x1f1f20

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 860
    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 861
    return-object v0
.end method

.method private static toast(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 903
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$23;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModUpdate$23;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->post(Ljava/lang/Runnable;)V

    .line 904
    return-void
.end method

.method static tr(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 907
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object p0

    :goto_4
    return-object p0

    :catch_5
    move-exception v0

    goto :goto_4
.end method

.method private static declared-synchronized transferPoint(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 189
    const-class v1, Lfr/testudo/spacecorsair/mod/ModUpdate;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_13

    if-nez v0, :cond_9

    .line 192
    :cond_7
    :goto_7
    monitor-exit v1

    return-void

    .line 190
    :cond_9
    :try_start_9
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-eqz v0, :cond_16

    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_13

    .line 189
    :catchall_13
    move-exception v0

    monitor-exit v1

    throw v0

    .line 191
    :cond_16
    if-eqz p0, :cond_7

    const/4 v0, 0x0

    :try_start_19
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_13

    goto :goto_7
.end method

.method static verify([B[BLjava/lang/String;)Z
    .registers 6

    .prologue
    .line 83
    :try_start_0
    const-string v0, "EC"

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    new-instance v1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->b64(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v0

    .line 84
    const-string v1, "SHA256withECDSA"

    invoke-static {v1}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v1

    .line 85
    invoke-virtual {v1, v0}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 86
    invoke-virtual {v1, p0}, Ljava/security/Signature;->update([B)V

    .line 87
    invoke-virtual {v1, p1}, Ljava/security/Signature;->verify([B)Z
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_22} :catch_24

    move-result v0

    .line 89
    :goto_23
    return v0

    .line 88
    :catch_24
    move-exception v0

    .line 89
    const/4 v0, 0x0

    goto :goto_23
.end method

.method static waitForUpdate()Z
    .registers 6

    .prologue
    .line 203
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_2b

    const/4 v0, 0x0

    .line 204
    :goto_5
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-nez v1, :cond_29

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->waitUntil:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_29

    if-eqz v0, :cond_34

    .line 205
    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_34

    :cond_29
    const/4 v0, 0x1

    .line 204
    :goto_2a
    return v0

    .line 203
    :cond_2b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->offer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    goto :goto_5

    .line 205
    :cond_34
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method private static work(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Job;)V
    .registers 5

    .prologue
    .line 777
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    if-eqz v0, :cond_5

    .line 791
    :goto_4
    return-void

    .line 778
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    .line 779
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V

    .line 780
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModUpdate$13;

    invoke-direct {v1, p1, p0}, Lfr/testudo/spacecorsair/mod/ModUpdate$13;-><init>(Lfr/testudo/spacecorsair/mod/ModUpdate$Job;Landroid/app/Activity;)V

    const-string v2, "update-job"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 790
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_4
.end method

.method static working()Z
    .registers 1

    .prologue
    .line 184
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->busy:Z

    return v0
.end method
