.class final Lfr/testudo/spacecorsair/mod/ModMovie;
.super Landroid/view/SurfaceView;
.source "ModMovie.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    }
.end annotation


# instance fields
.field private volatile closed:Z

.field private final events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

.field private final file:Ljava/io/File;

.field private focus:Z

.field private final focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private player:Landroid/media/MediaPlayer;

.field private final poll:Ljava/lang/Runnable;

.field private volatile position:I

.field private prepared:Z

.field private volatile surface:Z

.field private final ui:Landroid/os/Handler;

.field private videoHeight:I

.field private videoWidth:I

.field private volatile wanted:Z

.field private final work:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModMovie$Events;)V
    .registers 6

    .prologue
    .line 39
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    .line 33
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$1;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 142
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$10;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$10;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    .line 40
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    .line 41
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    .line 42
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "story-movie"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 44
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    .line 45
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setKeepScreenOn(Z)V

    .line 46
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 47
    return-void
.end method

.method static synthetic access$000(Lfr/testudo/spacecorsair/mod/ModMovie;)Z
    .registers 2

    .prologue
    .line 15
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    return v0
.end method

.method static synthetic access$100(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V

    return-void
.end method

.method static synthetic access$1002(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    return p1
.end method

.method static synthetic access$1102(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    return p1
.end method

.method static synthetic access$1202(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    return p1
.end method

.method static synthetic access$1300(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400(Lfr/testudo/spacecorsair/mod/ModMovie;)Z
    .registers 2

    .prologue
    .line 15
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    return v0
.end method

.method static synthetic access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$300(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method static synthetic access$400(Lfr/testudo/spacecorsair/mod/ModMovie;)V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->release()V

    return-void
.end method

.method static synthetic access$500(Lfr/testudo/spacecorsair/mod/ModMovie;)Ljava/io/File;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    return-object v0
.end method

.method static synthetic access$600(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->open(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method static synthetic access$700(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method static synthetic access$800(Lfr/testudo/spacecorsair/mod/ModMovie;)Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    return-object v0
.end method

.method static synthetic access$900(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    return-void
.end method

.method private fail(Landroid/media/MediaPlayer;)V
    .registers 3

    .prologue
    .line 152
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_9

    .line 155
    :cond_8
    :goto_8
    return-void

    .line 153
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 154
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$11;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$11;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    goto :goto_8
.end method

.method private declared-synchronized focus(Z)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 67
    monitor-enter p0

    :try_start_3
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z

    if-eq v0, p1, :cond_15

    if-eqz p1, :cond_17

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->wanted:Z
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_3a

    if-nez v0, :cond_17

    .line 74
    :cond_15
    :goto_15
    monitor-exit p0

    return-void

    .line 69
    :cond_17
    :try_start_17
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 70
    if-eqz p1, :cond_3f

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v4, 0x3

    const/4 v5, 0x2

    invoke-virtual {v0, v3, v4, v5}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    if-ne v0, v1, :cond_3d

    move v0, v1

    :goto_30
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_32} :catch_33
    .catchall {:try_start_17 .. :try_end_32} :catchall_3a

    goto :goto_15

    .line 73
    :catch_33
    move-exception v0

    :try_start_34
    const-string v1, "ModMovie.focus"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    goto :goto_15

    .line 67
    :catchall_3a
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_3d
    move v0, v2

    .line 70
    goto :goto_30

    .line 72
    :cond_3f
    const/4 v1, 0x0

    :try_start_40
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_47} :catch_33
    .catchall {:try_start_40 .. :try_end_47} :catchall_3a

    goto :goto_15
.end method

.method private open(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 102
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->release()V

    .line 103
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_c

    .line 124
    :cond_b
    :goto_b
    return-void

    .line 104
    :cond_c
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 105
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 107
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$6;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$6;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 110
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$7;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$7;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 115
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$8;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$8;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 119
    :try_start_2b
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 121
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 122
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_3e} :catch_3f

    goto :goto_b

    .line 123
    :catch_3f
    move-exception v1

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_b
.end method

.method private prepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .prologue
    .line 128
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    .line 129
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    if-lez v2, :cond_11

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    invoke-virtual {p1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 130
    :cond_11
    const/4 v2, 0x1

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 131
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModMovie$9;

    invoke-direct {v2, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie$9;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;II)V

    invoke-direct {p0, v2}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    .line 138
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_23} :catch_24

    .line 140
    :goto_23
    return-void

    .line 139
    :catch_24
    move-exception v0

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_23
.end method

.method private release()V
    .registers 3

    .prologue
    .line 158
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 159
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 160
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 161
    const/4 v1, 0x0

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 162
    if-eqz v0, :cond_14

    :try_start_11
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_14} :catch_15

    .line 163
    :cond_14
    :goto_14
    return-void

    .line 162
    :catch_15
    move-exception v0

    goto :goto_14
.end method

.method private tell(Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 166
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$12;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$12;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 167
    return-void
.end method


# virtual methods
.method close()V
    .registers 3

    .prologue
    .line 78
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-eqz v0, :cond_5

    .line 88
    :goto_4
    return-void

    .line 79
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V

    .line 81
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$3;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$3;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method protected onMeasure(II)V
    .registers 7

    .prologue
    .line 171
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 172
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    if-lez v2, :cond_1e

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    if-lez v2, :cond_1e

    .line 173
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v2, v0

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    mul-int/2addr v3, v1

    if-ge v2, v3, :cond_22

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v1, v0

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    div-int/2addr v1, v2

    .line 176
    :cond_1e
    :goto_1e
    invoke-virtual {p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setMeasuredDimension(II)V

    .line 177
    return-void

    .line 174
    :cond_22
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    mul-int/2addr v0, v1

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    div-int/2addr v0, v2

    goto :goto_1e
.end method

.method play(Z)V
    .registers 4

    .prologue
    .line 53
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->wanted:Z

    .line 54
    if-nez p1, :cond_8

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V

    .line 55
    :cond_8
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$2;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$2;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    return-void
.end method

.method position()I
    .registers 2

    .prologue
    .line 50
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    return v0
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .prologue
    .line 94
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 92
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$4;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$4;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 96
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 97
    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V

    .line 98
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$5;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$5;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 99
    return-void
.end method
