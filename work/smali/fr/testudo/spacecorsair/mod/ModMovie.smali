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
    .line 34
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    .line 120
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$9;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$9;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    .line 35
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    .line 36
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    .line 37
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "story-movie"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 39
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    .line 40
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setKeepScreenOn(Z)V

    .line 41
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 42
    return-void
.end method

.method static synthetic access$000(Lfr/testudo/spacecorsair/mod/ModMovie;)Z
    .registers 2

    .prologue
    .line 15
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    return v0
.end method

.method static synthetic access$100(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$1002(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    return p1
.end method

.method static synthetic access$1102(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    return p1
.end method

.method static synthetic access$1200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1300(Lfr/testudo/spacecorsair/mod/ModMovie;)Z
    .registers 2

    .prologue
    .line 15
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    return v0
.end method

.method static synthetic access$200(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method static synthetic access$300(Lfr/testudo/spacecorsair/mod/ModMovie;)V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->release()V

    return-void
.end method

.method static synthetic access$400(Lfr/testudo/spacecorsair/mod/ModMovie;)Ljava/io/File;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    return-object v0
.end method

.method static synthetic access$500(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->open(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method static synthetic access$600(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method static synthetic access$700(Lfr/testudo/spacecorsair/mod/ModMovie;)Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    .registers 2

    .prologue
    .line 15
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    return-object v0
.end method

.method static synthetic access$800(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$902(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    .registers 2

    .prologue
    .line 15
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    return p1
.end method

.method private fail(Landroid/media/MediaPlayer;)V
    .registers 3

    .prologue
    .line 130
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_9

    .line 133
    :cond_8
    :goto_8
    return-void

    .line 131
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 132
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModMovie$10;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$10;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    goto :goto_8
.end method

.method private open(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 80
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModMovie;->release()V

    .line 81
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    if-nez v0, :cond_c

    .line 102
    :cond_b
    :goto_b
    return-void

    .line 82
    :cond_c
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 83
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 85
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$5;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$5;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 88
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$6;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$6;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 93
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$7;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie$7;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 97
    :try_start_2b
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 99
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 100
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_3e} :catch_3f

    goto :goto_b

    .line 101
    :catch_3f
    move-exception v1

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_b
.end method

.method private prepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .prologue
    .line 106
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    .line 107
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    if-lez v2, :cond_11

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    invoke-virtual {p1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 108
    :cond_11
    const/4 v2, 0x1

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 109
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModMovie$8;

    invoke-direct {v2, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie$8;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;II)V

    invoke-direct {p0, v2}, Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V

    .line 116
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_23} :catch_24

    .line 118
    :goto_23
    return-void

    .line 117
    :catch_24
    move-exception v0

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V

    goto :goto_23
.end method

.method private release()V
    .registers 3

    .prologue
    .line 136
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 137
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z

    .line 138
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 139
    const/4 v1, 0x0

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;

    .line 140
    if-eqz v0, :cond_14

    :try_start_11
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_14} :catch_15

    .line 141
    :cond_14
    :goto_14
    return-void

    .line 140
    :catch_15
    move-exception v0

    goto :goto_14
.end method

.method private tell(Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 144
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->ui:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$11;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$11;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 145
    return-void
.end method


# virtual methods
.method close()V
    .registers 3

    .prologue
    .line 58
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    if-eqz v0, :cond_5

    .line 67
    :goto_4
    return-void

    .line 59
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z

    .line 60
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$2;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$2;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method protected onMeasure(II)V
    .registers 7

    .prologue
    .line 149
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 150
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    if-lez v2, :cond_1e

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    if-lez v2, :cond_1e

    .line 151
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v2, v0

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    mul-int/2addr v3, v1

    if-ge v2, v3, :cond_22

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I

    mul-int/2addr v1, v0

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I

    div-int/2addr v1, v2

    .line 154
    :cond_1e
    :goto_1e
    invoke-virtual {p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->setMeasuredDimension(II)V

    .line 155
    return-void

    .line 152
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
    .line 48
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$1;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$1;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    return-void
.end method

.method position()I
    .registers 2

    .prologue
    .line 45
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->position:I

    return v0
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .prologue
    .line 73
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 71
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$3;

    invoke-direct {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModMovie$3;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 4

    .prologue
    .line 75
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->surface:Z

    .line 76
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$4;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$4;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 77
    return-void
.end method
