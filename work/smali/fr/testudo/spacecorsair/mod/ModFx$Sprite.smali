.class public final Lfr/testudo/spacecorsair/mod/ModFx$Sprite;
.super Lfr/testudo/spacecorsair/display/Drawable;
.source "ModFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sprite"
.end annotation


# instance fields
.field additive:Z

.field blend:I

.field private bu0:F

.field private bu1:F

.field private bv0:F

.field private bv1:F

.field private col:Ljava/nio/FloatBuffer;

.field edgeA:[F

.field flat:Z

.field h:F

.field repeatT:Z

.field u0:F

.field u1:F

.field private uv:Ljava/nio/FloatBuffer;

.field v0:F

.field v1:F

.field w:F


# direct methods
.method constructor <init>()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 72
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lfr/testudo/spacecorsair/display/Drawable;-><init>(ILfr/testudo/spacecorsair/display/Texture;)V

    .line 40
    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 43
    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 52
    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu0:F

    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv0:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu1:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv1:F

    .line 73
    return-void
.end method

.method private uvBuf()Ljava/nio/FloatBuffer;
    .registers 5

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 60
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_21

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_21

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_21

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_21

    # getter for: Lfr/testudo/spacecorsair/mod/ModFx;->UV:Ljava/nio/FloatBuffer;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFx;->access$000()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 68
    :goto_20
    return-object v0

    .line 61
    :cond_21
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    if-eqz v0, :cond_45

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu0:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_45

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv0:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_45

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu1:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_45

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv1:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_a7

    .line 62
    :cond_45
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    if-nez v0, :cond_53

    const/16 v0, 0x8

    new-array v0, v0, [F

    # invokes: Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->access$100([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    .line 63
    :cond_53
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    invoke-virtual {v0, v3, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x1

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x3

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 64
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x4

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x5

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x6

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    const/4 v1, 0x7

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    invoke-virtual {v0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 65
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 66
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu0:F

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv0:F

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bu1:F

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->bv1:F

    .line 68
    :cond_a7
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uv:Ljava/nio/FloatBuffer;

    goto/16 :goto_20
.end method


# virtual methods
.method public draw(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/engine/Vector2;FZFFFFZZ)V
    .registers 23

    .prologue
    .line 77
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-ne p0, v4, :cond_8

    .line 78
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModArt;->pump(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 158
    :cond_7
    :goto_7
    return-void

    .line 81
    :cond_8
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 82
    if-eqz v5, :cond_7

    .line 83
    instance-of v4, v5, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    if-eqz v4, :cond_16

    move-object v4, v5

    check-cast v4, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    invoke-static {p1, v4}, Lfr/testudo/spacecorsair/mod/ModArt;->use(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/mod/ModArt$Lazy;)V

    .line 84
    :cond_16
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    if-eqz v4, :cond_20

    const/16 v4, 0x302

    const/4 v6, 0x1

    invoke-interface {p1, v4, v6}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 85
    :cond_20
    const/16 v4, 0xde1

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 86
    const/16 v4, 0xde1

    iget v5, v5, Lfr/testudo/spacecorsair/display/Texture;->name:I

    invoke-interface {p1, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 87
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glLoadIdentity()V

    .line 88
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->config:Lfr/testudo/spacecorsair/game/Config;

    iget v4, v4, Lfr/testudo/spacecorsair/game/Config;->Zindex:F

    neg-float v5, v4

    if-eqz p9, :cond_1cd

    const/4 v4, 0x0

    :goto_39
    sub-float v4, v5, v4

    .line 89
    if-eqz p4, :cond_1d5

    .line 90
    iget v5, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget v6, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthX:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    iget v6, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v7, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthY:I

    int-to-float v7, v7

    sub-float/2addr v6, v7

    invoke-interface {p1, v5, v6, v4}, Ljavax/microedition/khronos/opengles/GL10;->glTranslatef(FFF)V

    .line 94
    :goto_4c
    const v4, 0x8074

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 95
    const v4, 0x8078

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 96
    move/from16 v0, p6

    move/from16 v1, p7

    move/from16 v2, p8

    move/from16 v3, p5

    invoke-interface {p1, v0, v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glColor4f(FFFF)V

    .line 97
    const/4 v4, 0x3

    const/16 v5, 0x1406

    const/4 v6, 0x0

    # getter for: Lfr/testudo/spacecorsair/mod/ModFx;->QUAD:Ljava/nio/FloatBuffer;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFx;->access$200()Ljava/nio/FloatBuffer;

    move-result-object v7

    invoke-interface {p1, v4, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    .line 98
    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->uvBuf()Ljava/nio/FloatBuffer;

    move-result-object v7

    invoke-interface {p1, v4, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    .line 99
    iget-boolean v7, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 100
    if-eqz v7, :cond_87

    const/16 v4, 0xde1

    const/16 v5, 0x2803

    const v6, 0x46240400    # 10497.0f

    invoke-interface {p1, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 101
    :cond_87
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {p1, p3, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glRotatef(FFFF)V

    .line 102
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {p1, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glScalef(FFF)V

    .line 103
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 104
    iget v8, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->blend:I

    .line 105
    if-eqz v8, :cond_26c

    const/4 v4, 0x0

    move v6, v4

    .line 106
    :goto_9f
    if-eqz v8, :cond_120

    .line 109
    const/16 v4, 0x2300

    const/16 v5, 0x2200

    const v9, 0x47057000    # 34160.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 110
    const/16 v4, 0x2300

    const v5, 0x8571

    const/high16 v9, 0x46040000    # 8448.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 111
    const/16 v4, 0x2300

    const v5, 0x8580

    const v9, 0x47057700    # 34167.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 112
    const/16 v4, 0x2300

    const v5, 0x8590

    const/high16 v9, 0x44400000    # 768.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 113
    const/16 v4, 0x2300

    const v5, 0x8581

    const v9, 0x45b81000    # 5890.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 114
    const/16 v4, 0x2300

    const v5, 0x8591

    const v9, 0x44408000    # 770.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 115
    const/16 v4, 0x2300

    const v5, 0x8572

    const/high16 v9, 0x46040000    # 8448.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 116
    const/16 v4, 0x2300

    const v5, 0x8588

    const v9, 0x45b81000    # 5890.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 117
    const/16 v4, 0x2300

    const v5, 0x8598

    const v9, 0x44408000    # 770.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 118
    const/16 v4, 0x2300

    const v5, 0x8589

    const v9, 0x47057700    # 34167.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 119
    const/16 v4, 0x2300

    const v5, 0x8599

    const v9, 0x44408000    # 770.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 120
    const/4 v4, 0x1

    if-ne v8, v4, :cond_1f0

    const/16 v4, 0x307

    const/16 v5, 0x303

    invoke-interface {p1, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 123
    :cond_120
    :goto_120
    if-eqz v6, :cond_182

    .line 125
    const/16 v4, 0x2300

    const/16 v5, 0x2200

    const v9, 0x47057000    # 34160.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 126
    const/16 v4, 0x2300

    const v5, 0x8571

    const v9, 0x45f00800    # 7681.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 127
    const/16 v4, 0x2300

    const v5, 0x8580

    const v9, 0x47057700    # 34167.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 128
    const/16 v4, 0x2300

    const v5, 0x8590

    const/high16 v9, 0x44400000    # 768.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 129
    const/16 v4, 0x2300

    const v5, 0x8572

    const/high16 v9, 0x46040000    # 8448.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 130
    const/16 v4, 0x2300

    const v5, 0x8588

    const v9, 0x45b81000    # 5890.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 131
    const/16 v4, 0x2300

    const v5, 0x8598

    const v9, 0x44408000    # 770.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 132
    const/16 v4, 0x2300

    const v5, 0x8589

    const v9, 0x47057700    # 34167.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 133
    const/16 v4, 0x2300

    const v5, 0x8599

    const v9, 0x44408000    # 770.0f

    invoke-interface {p1, v4, v5, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 135
    :cond_182
    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->edgeA:[F

    .line 136
    if-eqz v9, :cond_20c

    .line 137
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    if-nez v4, :cond_194

    const/16 v4, 0x10

    new-array v4, v4, [F

    # invokes: Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->access$100([F)Ljava/nio/FloatBuffer;

    move-result-object v4

    iput-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    .line 138
    :cond_194
    const/4 v4, 0x0

    move v5, v4

    :goto_196
    const/4 v4, 0x4

    if-ge v5, v4, :cond_1fd

    .line 139
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    mul-int/lit8 v10, v5, 0x4

    move/from16 v0, p6

    invoke-virtual {v4, v10, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    mul-int/lit8 v10, v5, 0x4

    add-int/lit8 v10, v10, 0x1

    move/from16 v0, p7

    invoke-virtual {v4, v10, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    mul-int/lit8 v10, v5, 0x4

    add-int/lit8 v10, v10, 0x2

    move/from16 v0, p8

    invoke-virtual {v4, v10, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 140
    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    mul-int/lit8 v4, v5, 0x4

    add-int/lit8 v11, v4, 0x3

    const/4 v4, 0x2

    if-ge v5, v4, :cond_1f9

    const/4 v4, 0x0

    aget v4, v9, v4

    :goto_1c4
    mul-float v4, v4, p5

    invoke-virtual {v10, v11, v4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 138
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_196

    .line 88
    :cond_1cd
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->camera:Lfr/testudo/spacecorsair/engine/Camera;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Camera;->curZDecal:F

    goto/16 :goto_39

    .line 92
    :cond_1d5
    iget v5, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->camera:Lfr/testudo/spacecorsair/engine/Camera;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/Camera;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v5, v6

    iget v6, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v7, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v7, v7, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->camera:Lfr/testudo/spacecorsair/engine/Camera;

    iget-object v7, v7, Lfr/testudo/spacecorsair/engine/Camera;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v6, v7

    invoke-interface {p1, v5, v6, v4}, Ljavax/microedition/khronos/opengles/GL10;->glTranslatef(FFF)V

    goto/16 :goto_4c

    .line 121
    :cond_1f0
    const/16 v4, 0x306

    const/16 v5, 0x303

    invoke-interface {p1, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto/16 :goto_120

    .line 140
    :cond_1f9
    const/4 v4, 0x1

    aget v4, v9, v4

    goto :goto_1c4

    .line 142
    :cond_1fd
    const v4, 0x8076

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 143
    const/4 v4, 0x4

    const/16 v5, 0x1406

    const/4 v10, 0x0

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->col:Ljava/nio/FloatBuffer;

    invoke-interface {p1, v4, v5, v10, v11}, Ljavax/microedition/khronos/opengles/GL10;->glColorPointer(IIILjava/nio/Buffer;)V

    .line 145
    :cond_20c
    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v10, 0x4

    invoke-interface {p1, v4, v5, v10}, Ljavax/microedition/khronos/opengles/GL10;->glDrawArrays(III)V

    .line 146
    if-eqz v9, :cond_21a

    const v4, 0x8076

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    .line 147
    :cond_21a
    if-eqz v6, :cond_225

    const/16 v4, 0x2300

    const/16 v5, 0x2200

    const/high16 v6, 0x46040000    # 8448.0f

    invoke-interface {p1, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 148
    :cond_225
    if-eqz v8, :cond_237

    .line 149
    const/16 v4, 0x2300

    const/16 v5, 0x2200

    const/high16 v6, 0x46040000    # 8448.0f

    invoke-interface {p1, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    .line 150
    const/16 v4, 0x302

    const/16 v5, 0x303

    invoke-interface {p1, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 152
    :cond_237
    if-eqz v7, :cond_243

    const/16 v4, 0xde1

    const/16 v5, 0x2803

    const v6, 0x47012f00    # 33071.0f

    invoke-interface {p1, v4, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 153
    :cond_243
    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {p1, v4, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glColor4f(FFFF)V

    .line 154
    const v4, 0x8074

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    .line 155
    const v4, 0x8078

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    .line 156
    const/16 v4, 0xde1

    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 157
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    if-eqz v4, :cond_7

    const/16 v4, 0x302

    const/16 v5, 0x303

    invoke-interface {p1, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto/16 :goto_7

    :cond_26c
    move v6, v4

    goto/16 :goto_9f
.end method

.method fullUV()V
    .registers 3

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 57
    return-void
.end method
