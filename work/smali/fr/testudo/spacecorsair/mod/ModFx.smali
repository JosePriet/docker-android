.class public final Lfr/testudo/spacecorsair/mod/ModFx;
.super Ljava/lang/Object;
.source "ModFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModFx$Sprite;,
        Lfr/testudo/spacecorsair/mod/ModFx$Arrival;
    }
.end annotation


# static fields
.field static final ARRIVAL_MS:J = 0x4b0L

.field static final BOOM_COLS:I = 0x8

.field static final BOOM_FRAMES:I = 0x40

.field static final BOOM_MAX:I = 0x18

.field static final BOOM_TEX:Ljava/lang/String; = "vfx_explosion_sheet"

.field static final CAP_DROP:I = 0x1

.field static final DARKEN:I = 0x2

.field static final DRAW:I = 0x0

.field public static final EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final INVERT:I = 0x1

.field static final MAX:I = 0x168

.field public static PERF_FRAME_INDEX:Z = false

.field public static PERF_RADAR_BUFFER:Z = false

.field static final PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field private static final QUAD:Ljava/nio/FloatBuffer;

.field private static final RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final SOFT_DROP:I = 0x2

.field public static final TEXTURES:[Ljava/lang/String;

.field private static final UV:Ljava/nio/FloatBuffer;

.field static addArea:F

.field static addCap:F

.field static addSoft:F

.field private static final arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

.field private static arrowTex:Lfr/testudo/spacecorsair/display/Texture;

.field private static arrows:[Lfr/testudo/spacecorsair/display/Drawable;

.field private static final at:Lfr/testudo/spacecorsair/engine/Vector2;

.field static final bage:[F

.field static final bb:[F

.field static final bdur:[F

.field static final bg:[F

.field static blendNext:I

.field static booms:I

.field static final br:[F

.field static final brot:[F

.field static final bsize:[F

.field public static budget:I

.field static final bx:[F

.field static final by:[F

.field static capDrops:I

.field static cosmetic:Z

.field static flatNext:Z

.field private static glowNext:Z

.field private static final la:Lfr/testudo/spacecorsair/engine/Vector2;

.field static last:I

.field private static final lb:Lfr/testudo/spacecorsair/engine/Vector2;

.field static live:I

.field private static nextArrival:I

.field static final pa:[F

.field static final padd:[Z

.field static final pb:[F

.field static final pdrag:[F

.field static final pg:[F

.field static final plife:[F

.field static final pmax:[F

.field static final pover:[Z

.field static final pr:[F

.field static final prot:[F

.field static final ps0:[F

.field static final ps1:[F

.field static final pstretch:[F

.field static final ptex:[Ljava/lang/String;

.field private static final pumpAt:Lfr/testudo/spacecorsair/engine/Vector2;

.field static final pvrot:[F

.field static final pvx:[F

.field static final pvy:[F

.field static final px:[F

.field static final py:[F

.field static relative:Z

.field private static ringPos:I

.field static softDrops:I

.field static final v:Lfr/testudo/spacecorsair/engine/Vector2;

.field static viewArea:F

.field static viewCx:F

.field static viewCy:F

.field static viewHh:F

.field static viewHw:F


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const v7, 0x4e6e6b28    # 1.0E9f

    const/16 v6, 0x8

    const/4 v1, 0x0

    const/16 v5, 0x18

    const/16 v4, 0x168

    .line 22
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_RADAR_BUFFER:Z

    .line 23
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_FRAME_INDEX:Z

    .line 26
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_184

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->QUAD:Ljava/nio/FloatBuffer;

    .line 27
    new-array v0, v6, [F

    fill-array-data v0, :array_1a0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->UV:Ljava/nio/FloatBuffer;

    .line 151
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 154
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 155
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pumpAt:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 157
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v2, Lfr/testudo/spacecorsair/display/Texture;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/display/Texture;-><init>()V

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 161
    const/16 v0, 0xc80

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move v0, v1

    .line 164
    :goto_4b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    if-ge v0, v2, :cond_5c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v3}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    .line 182
    :cond_5c
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 297
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    .line 298
    sput v7, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    sput v7, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    .line 385
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->la:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 421
    const/16 v0, 0x17

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "fx_glow"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "fx_core"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "fx_ring"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "fx_shock"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "fx_smoke"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "fx_fire"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "fx_spark"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "fx_plus"

    aput-object v2, v0, v1

    const-string v1, "fx_hex"

    aput-object v1, v0, v6

    const/16 v1, 0x9

    const-string v2, "fx_flame"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "fx_beam"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "fx_beamcore"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "fx_bolt"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "fx_streak"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "fx_scorch"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "fx_crack"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "fx_lance"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "vfx_shield_bubble"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "vfx_shield_hit"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "vfx_explosion_sheet"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "vfx_nova_ring"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "vfx_doomsday_charge"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "vfx_lance_core"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->TEXTURES:[Ljava/lang/String;

    .line 432
    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    .line 433
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    .line 434
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    .line 435
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    .line 436
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    .line 437
    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    .line 479
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    .line 480
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->br:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bg:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bb:[F

    .line 574
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 591
    new-array v0, v6, [Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    return-void

    .line 26
    nop

    :array_184
    .array-data 4
        -0x41000000    # -0.5f
        -0x41000000    # -0.5f
        0x0
        0x3f000000    # 0.5f
        -0x41000000    # -0.5f
        0x0
        -0x41000000    # -0.5f
        0x3f000000    # 0.5f
        0x0
        0x3f000000    # 0.5f
        0x3f000000    # 0.5f
        0x0
    .end array-data

    .line 27
    :array_1a0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/nio/FloatBuffer;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->UV:Ljava/nio/FloatBuffer;

    return-object v0
.end method

.method static synthetic access$100([F)Ljava/nio/FloatBuffer;
    .registers 2

    .prologue
    .line 18
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200()Ljava/nio/FloatBuffer;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->QUAD:Ljava/nio/FloatBuffer;

    return-object v0
.end method

.method static addScreens()F
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 324
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    cmpl-float v1, v1, v0

    if-lez v1, :cond_c

    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    div-float/2addr v0, v1

    :cond_c
    return v0
.end method

.method static arrival(Lfr/testudo/spacecorsair/engine/Vector2;FFFF)V
    .registers 11

    .prologue
    .line 596
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->nextArrival:I

    .line 597
    add-int/lit8 v0, v1, 0x1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    array-length v2, v2

    rem-int/2addr v0, v2

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->nextArrival:I

    .line 598
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    aget-object v0, v0, v1

    .line 599
    if-nez v0, :cond_1a

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;-><init>(Lfr/testudo/spacecorsair/mod/ModFx$1;)V

    aput-object v0, v2, v1

    .line 600
    :cond_1a
    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->y:F

    iput p1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->size:F

    .line 601
    iput p2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->r:F

    iput p3, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->g:F

    iput p4, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->b:F

    .line 602
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->start:J

    .line 603
    return-void
.end method

.method static arrow(Lfr/testudo/spacecorsair/display/Texture;F)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 5

    .prologue
    const/16 v2, 0x800

    .line 406
    float-to-int v1, p1

    .line 407
    if-ltz v1, :cond_7

    if-lt v1, v2, :cond_12

    :cond_7
    new-instance v0, Lfr/testudo/spacecorsair/display/Drawable;

    new-instance v1, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v1, p1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-direct {v0, v1, p0}, Lfr/testudo/spacecorsair/display/Drawable;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;)V

    .line 417
    :cond_11
    :goto_11
    return-object v0

    .line 408
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrowTex:Lfr/testudo/spacecorsair/display/Texture;

    if-eq v0, p0, :cond_20

    .line 409
    :cond_1a
    new-array v0, v2, [Lfr/testudo/spacecorsair/display/Drawable;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    .line 410
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModFx;->arrowTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 412
    :cond_20
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    aget-object v0, v0, v1

    .line 413
    if-nez v0, :cond_11

    .line 414
    new-instance v0, Lfr/testudo/spacecorsair/display/Drawable;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v2, p1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-direct {v0, v2, p0}, Lfr/testudo/spacecorsair/display/Drawable;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;)V

    .line 415
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    aput-object v0, v2, v1

    goto :goto_11
.end method

.method public static boom(FFFFFFF)V
    .registers 13

    .prologue
    .line 488
    const-string v0, "vfx_explosion_sheet"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-nez v0, :cond_9

    .line 492
    :goto_8
    return-void

    .line 489
    :cond_9
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_4c

    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 490
    :goto_15
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    aput p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    aput p2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    aput v2, v1, v0

    .line 491
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    const/4 v2, 0x0

    aput v2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->br:[F

    aput p4, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bg:[F

    aput p5, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bb:[F

    aput p6, v1, v0

    goto :goto_8

    .line 489
    :cond_4c
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4038000000000000L    # 24.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_15
.end method

.method private static buf([F)Ljava/nio/FloatBuffer;
    .registers 3

    .prologue
    .line 30
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 31
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 32
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 33
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 34
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 35
    return-object v0
.end method

.method static capFrame(FF)V
    .registers 7

    .prologue
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    const v3, 0x4cbebc20    # 1.0E8f

    const/4 v2, 0x0

    .line 305
    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    .line 307
    :try_start_9
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->camera:Lfr/testudo/spacecorsair/engine/Camera;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/Camera;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 308
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->halfW()F

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    .line 309
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->halfH()F

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    .line 310
    if-eqz v0, :cond_29

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    cmpl-float v1, v1, v3

    if-gez v1, :cond_29

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_34

    :cond_29
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    .line 320
    :goto_33
    return-void

    .line 311
    :cond_34
    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewCx:F

    .line 312
    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewCy:F

    .line 313
    const/high16 v0, 0x40800000    # 4.0f

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    mul-float/2addr v0, v1

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    mul-float/2addr v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    .line 314
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    mul-float/2addr v0, p0

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    .line 315
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    mul-float/2addr v0, p1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_50} :catch_51

    goto :goto_33

    .line 316
    :catch_51
    move-exception v0

    .line 317
    sput v4, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    sput v4, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    .line 318
    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    goto :goto_33
.end method

.method static capVerdict(FFFFZZ)I
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 353
    if-eqz p4, :cond_8

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    .line 356
    :cond_8
    :goto_8
    return v0

    .line 354
    :cond_9
    add-float v1, p0, p1

    cmpl-float v1, v1, p2

    if-lez v1, :cond_11

    const/4 v0, 0x1

    goto :goto_8

    .line 355
    :cond_11
    if-eqz p5, :cond_8

    add-float v1, p0, p1

    cmpl-float v1, v1, p3

    if-lez v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8
.end method

.method public static clear()V
    .registers 1

    .prologue
    const/4 v0, 0x0

    .line 569
    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 570
    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 571
    return-void
.end method

.method private static copy(II)V
    .registers 4

    .prologue
    .line 526
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    aget-object v1, v1, p0

    aput-object v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v1, v1, p0

    aput v1, v0, p1

    .line 527
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    aget v1, v1, p0

    aput v1, v0, p1

    .line 528
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    aget v1, v1, p0

    aput v1, v0, p1

    .line 529
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    aget v1, v1, p0

    aput v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    aget v1, v1, p0

    aput v1, v0, p1

    .line 530
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aget-boolean v1, v1, p0

    aput-boolean v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aget-boolean v1, v1, p0

    aput-boolean v1, v0, p1

    .line 531
    return-void
.end method

.method static drawArrivals(J)V
    .registers 18

    .prologue
    .line 607
    sget-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    sget-boolean v13, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 608
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 610
    :try_start_9
    sget-object v14, Lfr/testudo/spacecorsair/mod/ModFx;->arrivals:[Lfr/testudo/spacecorsair/mod/ModFx$Arrival;

    array-length v15, v14

    const/4 v0, 0x0

    move v11, v0

    :goto_e
    if-ge v11, v15, :cond_57

    aget-object v8, v14, v11

    .line 611
    if-eqz v8, :cond_1b

    iget v0, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->size:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1f

    .line 610
    :cond_1b
    :goto_1b
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_e

    .line 612
    :cond_1f
    iget-wide v0, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->start:J

    sub-long v0, p0, v0

    .line 613
    const-wide/16 v2, 0x4b0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_33

    const/4 v0, 0x0

    iput v0, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->size:F
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_2d

    goto :goto_1b

    .line 618
    :catchall_2d
    move-exception v0

    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 619
    sput-boolean v13, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 620
    throw v0

    .line 614
    :cond_33
    const/high16 v2, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x4b0

    sub-long v0, v4, v0

    long-to-float v0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v0, v1

    :try_start_3d
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 615
    const-string v0, "fx_shock"

    iget v1, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->x:F

    iget v2, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->y:F

    iget v3, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->size:F

    iget v4, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->size:F

    const/4 v5, 0x0

    iget v6, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->r:F

    iget v7, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->g:F

    iget v8, v8, Lfr/testudo/spacecorsair/mod/ModFx$Arrival;->b:F

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_56
    .catchall {:try_start_3d .. :try_end_56} :catchall_2d

    goto :goto_1b

    .line 618
    :cond_57
    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 619
    sput-boolean v13, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 621
    return-void
.end method

.method public static drawParticles(Z)V
    .registers 6

    .prologue
    .line 535
    if-nez p0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pumpAt:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;F)V

    .line 536
    :cond_f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 537
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 539
    :try_start_14
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFx;->drawParticlesNow(Z)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_1a

    .line 541
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 543
    return-void

    .line 541
    :catchall_1a
    move-exception v1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 542
    throw v1
.end method

.method private static drawParticlesNow(Z)V
    .registers 15

    .prologue
    .line 546
    if-eqz p0, :cond_47

    .line 547
    const/4 v0, 0x0

    move v13, v0

    :goto_4
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    if-ge v13, v0, :cond_47

    .line 548
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v0, v0, v13

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    aget v1, v1, v13

    div-float/2addr v0, v1

    .line 549
    const/16 v1, 0x3f

    const/high16 v2, 0x42800000    # 64.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 550
    const-string v0, "vfx_explosion_sheet"

    const/16 v1, 0x8

    const/16 v2, 0x8

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    aget v4, v4, v13

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    aget v5, v5, v13

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    aget v6, v6, v13

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    aget v7, v7, v13

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFx;->br:[F

    aget v8, v8, v13

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModFx;->bg:[F

    aget v9, v9, v13

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFx;->bb:[F

    aget v10, v10, v13

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v0 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->flip(Ljava/lang/String;IIIFFFFFFFFZ)V

    .line 547
    add-int/lit8 v0, v13, 0x1

    move v13, v0

    goto :goto_4

    .line 553
    :cond_47
    const/4 v0, 0x0

    move v11, v0

    :goto_49
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    if-ge v11, v0, :cond_12b

    .line 554
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aget-boolean v0, v0, v11

    if-eq v0, p0, :cond_57

    .line 553
    :goto_53
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_49

    .line 555
    :cond_57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aget v0, v0, v11

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f8

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v3, v3, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aget v4, v4, v11

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 556
    :goto_77
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    aget v2, v2, v11

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    aget v3, v3, v11

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float v3, v1, v2

    .line 557
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    aget v1, v1, v11

    const v2, 0x3e19999a    # 0.15f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_fc

    const v2, 0x3e19999a    # 0.15f

    div-float/2addr v0, v2

    :goto_96
    mul-float v9, v1, v0

    .line 558
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    aget v0, v0, v11

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_105

    .line 559
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v0, v0, v11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v1, v1, v11

    mul-float/2addr v0, v1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v2, v2, v11

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v4, v0

    .line 560
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v0, v0, v11

    float-to-double v0, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v2, v2, v11

    float-to-double v6, v2

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v5, v0, v1

    .line 561
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    aget-object v0, v0, v11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aget v2, v2, v11

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    aget v6, v6, v11

    mul-float/2addr v4, v6

    add-float/2addr v4, v3

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    aget v6, v6, v11

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    aget v7, v7, v11

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    aget v8, v8, v11

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aget-boolean v10, v10, v11

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_53

    .line 555
    :cond_f8
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_77

    .line 557
    :cond_fc
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v0, v2, v0

    const v2, 0x3f59999a    # 0.85f

    div-float/2addr v0, v2

    goto :goto_96

    .line 563
    :cond_105
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    aget-object v0, v0, v11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aget v2, v2, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    aget v5, v4, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    aget v6, v4, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    aget v7, v4, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    aget v8, v4, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aget-boolean v10, v4, v11

    move v4, v3

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_53

    .line 566
    :cond_12b
    return-void
.end method

.method public static fixed(Ljava/lang/String;FFZ)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;
    .registers 6

    .prologue
    .line 169
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    .line 170
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFx;->tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 171
    iput p1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 172
    iput p2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 173
    iput-boolean p3, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 174
    return-object v0
.end method

.method public static flip(Ljava/lang/String;IIIFFFFFFFFZ)V
    .registers 30

    .prologue
    .line 211
    mul-int v1, p1, p2

    .line 212
    if-ltz p3, :cond_8

    move/from16 v0, p3

    if-lt v0, v1, :cond_9

    .line 216
    :cond_8
    :goto_8
    return-void

    .line 213
    :cond_9
    const/high16 v1, 0x3f800000    # 1.0f

    move/from16 v0, p1

    int-to-float v2, v0

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p2

    int-to-float v3, v0

    div-float/2addr v2, v3

    .line 214
    rem-int v3, p3, p1

    div-int v4, p3, p1

    .line 215
    int-to-float v5, v3

    mul-float v12, v5, v1

    int-to-float v5, v4

    mul-float v13, v5, v2

    add-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    mul-float v14, v3, v1

    add-int/lit8 v1, v4, 0x1

    int-to-float v1, v1

    mul-float v15, v1, v2

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    invoke-static/range {v1 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprUV(Ljava/lang/String;FFFFFFFFFZFFFFZ)V

    goto :goto_8
.end method

.method public static flipR(Ljava/lang/String;IIIFFFFFFFFZ)V
    .registers 29

    .prologue
    .line 271
    mul-int v1, p1, p2

    .line 272
    if-ltz p3, :cond_8

    move/from16 v0, p3

    if-lt v0, v1, :cond_9

    .line 278
    :cond_8
    :goto_8
    return-void

    .line 273
    :cond_9
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    .line 274
    if-eqz v1, :cond_8

    .line 275
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p1

    int-to-float v3, v0

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, p2

    int-to-float v4, v0

    div-float/2addr v3, v4

    .line 276
    rem-int v4, p3, p1

    div-int v5, p3, p1

    .line 277
    int-to-float v6, v4

    mul-float v12, v6, v2

    int-to-float v6, v5

    mul-float v13, v6, v3

    add-int/lit8 v4, v4, 0x1

    int-to-float v4, v4

    mul-float v14, v4, v2

    add-int/lit8 v2, v5, 0x1

    int-to-float v2, v2

    mul-float v15, v2, v3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    invoke-static/range {v1 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_8
.end method

.method public static hudTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFF)V
    .registers 20

    .prologue
    .line 240
    if-eqz p0, :cond_d

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p8, v1

    if-lez v1, :cond_d

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    if-gtz v1, :cond_e

    .line 255
    :cond_d
    :goto_d
    return-void

    .line 241
    :cond_e
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 242
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    aget-object v4, v1, v2

    .line 243
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    add-int/lit8 v1, v1, 0x1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    rem-int/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    .line 244
    iput-object p0, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 245
    const/4 v1, 0x0

    iput v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    const/4 v1, 0x0

    iput v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 246
    const/4 v1, 0x0

    iput-boolean v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 247
    const/4 v1, 0x0

    iput-boolean v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 248
    const/4 v1, 0x0

    iput v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->blend:I

    .line 249
    const/4 v1, 0x0

    iput-object v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->edgeA:[F

    .line 250
    iput p3, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 251
    iput p4, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 252
    const/4 v1, 0x0

    iput-boolean v1, v4, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 253
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p1, p2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 254
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v0, p8

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v1 .. v10}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;FZFFFF)V

    goto :goto_d
.end method

.method public static lastDrag(F)V
    .registers 3

    .prologue
    .line 472
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p0, v0, v1

    return-void
.end method

.method public static lastSpin(FF)V
    .registers 4

    .prologue
    .line 474
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p0, v0, v1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p1, v0, v1

    return-void
.end method

.method public static lastStretch(F)V
    .registers 3

    .prologue
    .line 473
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p0, v0, v1

    return-void
.end method

.method public static line(FFFFFFFF)V
    .registers 16

    .prologue
    .line 389
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    if-gtz v0, :cond_5

    .line 394
    :goto_4
    return-void

    .line 390
    :cond_5
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 391
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->la:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p0, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 392
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 393
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->la:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v3, 0x0

    move v4, p7

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;ZFFFF)V

    goto :goto_4
.end method

.method public static local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 9

    .prologue
    .line 578
    invoke-virtual {p4, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    invoke-virtual {v0, p0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 579
    return-object p4
.end method

.method public static part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    .registers 22

    .prologue
    .line 446
    const/4 v0, 0x0

    cmpl-float v0, p5, v0

    if-gtz v0, :cond_6

    .line 467
    :goto_5
    return-void

    .line 448
    :cond_6
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    const/16 v1, 0x168

    if-ge v0, v1, :cond_79

    .line 449
    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    add-int/lit8 v0, v2, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 459
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    aput-object p0, v0, v2

    .line 460
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aput p1, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aput p2, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aput p3, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aput p4, v0, v2

    .line 461
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aput p5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aput p5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    aput p6, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    aput p7, v0, v2

    .line 462
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    aput p8, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    aput p9, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    aput p10, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    aput p11, v0, v2

    .line 463
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x4076800000000000L    # 360.0

    mul-double/2addr v4, v6

    double-to-float v1, v4

    aput v1, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x403e000000000000L    # 30.0

    sub-double/2addr v4, v6

    double-to-float v1, v4

    aput v1, v0, v2

    .line 464
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    const/4 v1, 0x0

    aput v1, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    const/4 v1, 0x0

    aput v1, v0, v2

    .line 465
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aput-boolean p12, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aput-boolean p13, v0, v2

    .line 466
    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    goto :goto_5

    .line 452
    :cond_79
    const/4 v2, 0x0

    .line 453
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 454
    const/4 v3, 0x0

    :goto_7e
    const/16 v0, 0x168

    if-ge v3, v0, :cond_12

    .line 455
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aget v0, v0, v3

    const/4 v4, 0x0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_9d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v0, v0, v3

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aget v4, v4, v3

    div-float/2addr v0, v4

    .line 456
    :goto_94
    cmpg-float v4, v0, v1

    if-gez v4, :cond_9f

    move v2, v3

    .line 454
    :goto_99
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_7e

    .line 455
    :cond_9d
    const/4 v0, 0x0

    goto :goto_94

    :cond_9f
    move v0, v1

    goto :goto_99
.end method

.method private static queue(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;FFFFFFFFFZ)V
    .registers 22

    .prologue
    .line 360
    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 361
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 362
    if-eqz p10, :cond_39

    .line 363
    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModFx;->visibleArea(FFFFFZ)F

    move-result v2

    .line 364
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    sget-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    move v6, v7

    invoke-static/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModFx;->capVerdict(FFFFZZ)I

    move-result v1

    .line 365
    const/4 v3, 0x1

    if-ne v1, v3, :cond_2a

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    .line 374
    :goto_29
    return-void

    .line 366
    :cond_2a
    const/4 v3, 0x2

    if-ne v1, v3, :cond_34

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    goto :goto_29

    .line 367
    :cond_34
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    add-float/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    .line 369
    :cond_39
    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 370
    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 371
    move/from16 v0, p10

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 372
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p1, p2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 373
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    const/4 v6, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p9

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    move-object v4, p0

    move/from16 v5, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v1 .. v10}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;FZFFFF)V

    goto :goto_29
.end method

.method public static rebind(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 179
    if-eqz p0, :cond_8

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModFx;->tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 180
    :cond_8
    return-void
.end method

.method static rnd(FF)F
    .registers 4

    .prologue
    .line 583
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    double-to-float v0, v0

    sub-float v1, p1, p0

    mul-float/2addr v0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method public static spr(Ljava/lang/String;FFFFFFFFFZ)V
    .registers 23

    .prologue
    .line 189
    move/from16 v0, p9

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->take(Ljava/lang/String;F)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-result-object v1

    .line 190
    if-nez v1, :cond_9

    .line 195
    :goto_8
    return-void

    .line 191
    :cond_9
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->fullUV()V

    .line 192
    const/4 v2, 0x0

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 193
    const/4 v2, 0x0

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->blend:I

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    .line 194
    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->queue(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;FFFFFFFFFZ)V

    goto :goto_8
.end method

.method public static sprR(Ljava/lang/String;FFFFFFFFFZ)V
    .registers 26

    .prologue
    .line 265
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 266
    if-eqz v0, :cond_23

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 267
    :cond_23
    return-void
.end method

.method public static sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V
    .registers 27

    .prologue
    .line 221
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 222
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 223
    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->blendNext:I

    .line 224
    const/4 v1, 0x0

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->blendNext:I

    .line 225
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 226
    if-eqz p0, :cond_1a

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p9, v1

    if-lez v1, :cond_1a

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    if-gtz v1, :cond_1b

    .line 236
    :cond_1a
    :goto_1a
    return-void

    .line 227
    :cond_1b
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 228
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    aget-object v1, v1, v4

    .line 229
    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v5, v5

    rem-int/2addr v4, v5

    sput v4, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    .line 230
    iput-object p0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 231
    move/from16 v0, p11

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    move/from16 v0, p12

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    move/from16 v0, p13

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    move/from16 v0, p14

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 232
    const/4 v4, 0x0

    iput-boolean v4, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 233
    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 234
    iput v3, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->blend:I

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    .line 235
    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->queue(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;FFFFFFFFFZ)V

    goto :goto_1a
.end method

.method public static sprUV(Ljava/lang/String;FFFFFFFFFZFFFFZ)V
    .registers 28

    .prologue
    .line 200
    move/from16 v0, p9

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->take(Ljava/lang/String;F)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-result-object v1

    .line 201
    if-nez v1, :cond_9

    .line 207
    :goto_8
    return-void

    .line 202
    :cond_9
    const/4 v2, 0x0

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 203
    const/4 v2, 0x0

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->blend:I

    .line 204
    move/from16 v0, p11

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    move/from16 v0, p12

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    move/from16 v0, p13

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    move/from16 v0, p14

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 205
    move/from16 v0, p15

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    .line 206
    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->queue(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;FFFFFFFFFZ)V

    goto :goto_8
.end method

.method public static strip(Ljava/lang/String;FFFFFFFFFZ)V
    .registers 22

    .prologue
    .line 378
    sub-float v0, p3, p1

    sub-float v1, p4, p2

    .line 379
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v4, v2

    .line 380
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v4, v2

    if-gez v2, :cond_16

    .line 383
    :goto_15
    return-void

    .line 381
    :cond_16
    float-to-double v2, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v5, v0, v1

    .line 382
    add-float v0, p1, p3

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    add-float v0, p2, p4

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v0, v2

    move-object v0, p0

    move/from16 v3, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_15
.end method

.method private static take(Ljava/lang/String;F)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 281
    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p1, v1

    if-lez v1, :cond_c

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    if-gtz v1, :cond_d

    .line 290
    :cond_c
    :goto_c
    return-object v0

    .line 282
    :cond_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFx;->tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    .line 283
    if-nez v1, :cond_17

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    .line 284
    :cond_17
    if-eqz v1, :cond_c

    .line 285
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 286
    const-string v0, "fx_glow"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 287
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    aget-object v0, v0, v2

    .line 288
    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    add-int/lit8 v2, v2, 0x1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v3, v3

    rem-int/2addr v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->ringPos:I

    .line 289
    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_c
.end method

.method static tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;
    .registers 2

    .prologue
    .line 427
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    return-object v0
.end method

.method public static update(J)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 496
    long-to-float v0, p0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v2, v0, v2

    move v0, v1

    .line 497
    :goto_8
    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    if-ge v0, v3, :cond_85

    .line 498
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v4, v3, v0

    long-to-float v5, p0

    add-float/2addr v4, v5

    aput v4, v3, v0

    .line 499
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v3, v3, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    aget v4, v4, v0

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_82

    .line 500
    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    add-int/lit8 v3, v3, -0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 501
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    .line 502
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->br:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->br:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bg:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bg:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bb:[F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bb:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    aget v4, v4, v5

    aput v4, v3, v0

    .line 503
    add-int/lit8 v0, v0, -0x1

    .line 497
    :cond_82
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 506
    :cond_85
    :goto_85
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    if-ge v1, v0, :cond_f0

    .line 507
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v3, v0, v1

    long-to-float v4, p0

    sub-float/2addr v3, v4

    aput v3, v0, v1

    .line 508
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v0, v0, v1

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_a9

    .line 509
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 510
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->copy(II)V

    .line 511
    add-int/lit8 v1, v1, -0x1

    .line 506
    :goto_a6
    add-int/lit8 v1, v1, 0x1

    goto :goto_85

    .line 514
    :cond_a9
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    aget v0, v0, v1

    cmpl-float v0, v0, v6

    if-lez v0, :cond_cb

    .line 515
    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    aget v3, v3, v1

    mul-float/2addr v3, v2

    sub-float/2addr v0, v3

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 516
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v4, v3, v1

    mul-float/2addr v4, v0

    aput v4, v3, v1

    .line 517
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v4, v3, v1

    mul-float/2addr v0, v4

    aput v0, v3, v1

    .line 519
    :cond_cb
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    .line 520
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    .line 521
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    goto :goto_a6

    .line 523
    :cond_f0
    return-void
.end method

.method static visibleArea(FFFFFZ)F
    .registers 16

    .prologue
    .line 329
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_9

    const/4 v0, 0x0

    .line 346
    :goto_8
    return v0

    .line 330
    :cond_9
    if-eqz p5, :cond_43

    :goto_b
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    if-eqz p5, :cond_47

    :goto_11
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 331
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, v0, v1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 332
    mul-float v1, p2, p3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 333
    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-eqz v1, :cond_b4

    .line 335
    add-float v1, v2, v0

    .line 336
    add-float v6, v4, v1

    sget v7, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_4b

    add-float v6, v5, v1

    sget v7, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_4b

    move v0, v3

    goto :goto_8

    .line 330
    :cond_43
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewCx:F

    sub-float/2addr p0, v0

    goto :goto_b

    :cond_47
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewCy:F

    sub-float/2addr p1, v0

    goto :goto_11

    .line 337
    :cond_4b
    sget v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    add-float/2addr v6, v1

    cmpl-float v6, v4, v6

    if-gez v6, :cond_59

    sget v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    add-float/2addr v1, v6

    cmpl-float v1, v5, v1

    if-ltz v1, :cond_5b

    :cond_59
    const/4 v0, 0x0

    goto :goto_8

    .line 338
    :cond_5b
    float-to-double v6, p4

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 339
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    double-to-float v8, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 340
    mul-float v1, v8, v2

    mul-float v7, v6, v0

    add-float/2addr v1, v7

    .line 341
    mul-float/2addr v2, v6

    mul-float/2addr v0, v8

    add-float/2addr v0, v2

    .line 344
    :goto_7a
    add-float v2, v4, v1

    sget v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float v1, v4, v1

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    neg-float v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v1, v2, v1

    .line 345
    add-float v2, v5, v0

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float v0, v5, v0

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    neg-float v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v0, v2, v0

    .line 346
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-lez v2, :cond_aa

    const/4 v2, 0x0

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_ad

    :cond_aa
    const/4 v0, 0x0

    goto/16 :goto_8

    :cond_ad
    mul-float/2addr v0, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto/16 :goto_8

    :cond_b4
    move v1, v2

    goto :goto_7a
.end method
