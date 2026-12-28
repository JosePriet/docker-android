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

.field private final work:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModMovie$Events;)V
    .registers 6

    .prologue
    .line 38
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    .line 32
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$1;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 136
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$10;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$10;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    .line 39
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    .line 40
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    .line 41
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "story-movie"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 43
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    .line 44
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setKeepScreenOn(Z)V

    .line 45
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 46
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
    .line 146
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_9

    .line 149
    :cond_8
    :goto_8
    return-void

    .line 147
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 148
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$11;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$11;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    goto :goto_8
.end method

.method private focus(Z)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 63
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z

    if-ne v0, p1, :cond_7

    .line 70
    :goto_6
    return-void

    .line 65
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 66
    if-eqz p1, :cond_2c

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v4, 0x3

    const/4 v5, 0x2

    invoke-virtual {v0, v3, v4, v5}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    if-ne v0, v1, :cond_2a

    move v0, v1

    :goto_20
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_22} :catch_23

    goto :goto_6

    .line 69
    :catch_23
    move-exception v0

    const-string v1, "ModMovie.focus"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_2a
    move v0, v2

    .line 66
    goto :goto_20

    .line 68
    :cond_2c
    const/4 v1, 0x0

    :try_start_2d
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focus:Z

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->focusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_34} :catch_23

    goto :goto_6
.end method

.method private open(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 96
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->release()V

    .line 97
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_c

    .line 118
    :cond_b
    :goto_b
    return-void

    .line 98
    :cond_c
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 99
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 101
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$6;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$6;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 104
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$7;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$7;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 109
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$8;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$8;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 113
    :try_start_2b
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 115
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 116
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_3e} :catch_3f

    goto :goto_b

    .line 117
    :catch_3f
    move-exception v1

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_b
.end method

.method private prepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .prologue
    .line 122
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    .line 123
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    if-lez v2, :cond_11

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    invoke-virtual {p1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 124
    :cond_11
    const/4 v2, 0x1

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 125
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModMovie$9;

    invoke-direct {v2, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie$9;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;II)V

    invoke-direct {p0, v2}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    .line 132
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_23} :catch_24

    .line 134
    :goto_23
    return-void

    .line 133
    :catch_24
    move-exception v0

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_23
.end method

.method private release()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 152
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 153
    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 154
    invoke-direct {p0, v2}, Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V

    .line 155
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 156
    const/4 v1, 0x0

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 157
    if-eqz v0, :cond_17

    :try_start_14
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_17} :catch_18

    .line 158
    :cond_17
    :goto_17
    return-void

    .line 157
    :catch_18
    move-exception v0

    goto :goto_17
.end method

.method private tell(Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 161
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$12;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$12;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 162
    return-void
.end method


# virtual methods
.method close()V
    .registers 3

    .prologue
    .line 74
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-eqz v0, :cond_5

    .line 83
    :goto_4
    return-void

    .line 75
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    .line 76
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$3;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$3;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method protected onMeasure(II)V
    .registers 7

    .prologue
    .line 166
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 167
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    if-lez v2, :cond_1e

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    if-lez v2, :cond_1e

    .line 168
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v2, v0

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    mul-int/2addr v3, v1

    if-ge v2, v3, :cond_22

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v1, v0

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    div-int/2addr v1, v2

    .line 171
    :cond_1e
    :goto_1e
    invoke-virtual {p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setMeasuredDimension(II)V

    .line 172
    return-void

    .line 169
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
    .line 52
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$2;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$2;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 59
    return-void
.end method

.method position()I
    .registers 2

    .prologue
    .line 49
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    return v0
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .prologue
    .line 89
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 86
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 87
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$4;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$4;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 88
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 91
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 92
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$5;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$5;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    return-void
.end method
