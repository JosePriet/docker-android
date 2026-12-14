.class public final Lfr/testudo/spacecorsair/mod/ModFx;
.super Ljava/lang/Object;
.source "ModFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModFx$Sprite;
    }
.end annotation


# static fields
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
    const v7, 0x7f7fffff    # Float.MAX_VALUE

    const v6, 0x4e6e6b28    # 1.0E9f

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

    fill-array-data v0, :array_17e

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->buf([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->QUAD:Ljava/nio/FloatBuffer;

    .line 27
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_19a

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
    :goto_4e
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    if-ge v0, v2, :cond_5f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->RING:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v3}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    .line 182
    :cond_5f
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 297
    sput v7, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    sput v7, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    .line 298
    sput v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    sput v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    .line 374
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->la:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 410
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

    const/16 v1, 0x8

    const-string v2, "fx_hex"

    aput-object v2, v0, v1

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

    .line 421
    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    .line 422
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    .line 423
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    .line 424
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    .line 425
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    .line 426
    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    .line 468
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bx:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->by:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bsize:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->brot:[F

    .line 469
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

    .line 563
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 26
    :array_17e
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
    :array_19a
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

.method static arrow(Lfr/testudo/spacecorsair/display/Texture;F)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 5

    .prologue
    const/16 v2, 0x800

    .line 395
    float-to-int v1, p1

    .line 396
    if-ltz v1, :cond_7

    if-lt v1, v2, :cond_12

    :cond_7
    new-instance v0, Lfr/testudo/spacecorsair/display/Drawable;

    new-instance v1, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v1, p1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-direct {v0, v1, p0}, Lfr/testudo/spacecorsair/display/Drawable;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;)V

    .line 406
    :cond_11
    :goto_11
    return-object v0

    .line 397
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrowTex:Lfr/testudo/spacecorsair/display/Texture;

    if-eq v0, p0, :cond_20

    .line 398
    :cond_1a
    new-array v0, v2, [Lfr/testudo/spacecorsair/display/Drawable;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    .line 399
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModFx;->arrowTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 401
    :cond_20
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    aget-object v0, v0, v1

    .line 402
    if-nez v0, :cond_11

    .line 403
    new-instance v0, Lfr/testudo/spacecorsair/display/Drawable;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v2, p1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-direct {v0, v2, p0}, Lfr/testudo/spacecorsair/display/Drawable;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;)V

    .line 404
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->arrows:[Lfr/testudo/spacecorsair/display/Drawable;

    aput-object v0, v2, v1

    goto :goto_11
.end method

.method public static boom(FFFFFFF)V
    .registers 13

    .prologue
    .line 477
    const-string v0, "vfx_explosion_sheet"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->tex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-nez v0, :cond_9

    .line 481
    :goto_8
    return-void

    .line 478
    :cond_9
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_4c

    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 479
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

    .line 480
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

    .line 478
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

    .line 342
    if-eqz p4, :cond_8

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    .line 345
    :cond_8
    :goto_8
    return v0

    .line 343
    :cond_9
    add-float v1, p0, p1

    cmpl-float v1, v1, p2

    if-lez v1, :cond_11

    const/4 v0, 0x1

    goto :goto_8

    .line 344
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

    .line 558
    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 559
    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 560
    return-void
.end method

.method private static copy(II)V
    .registers 4

    .prologue
    .line 515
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

    .line 516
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

    .line 517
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

    .line 518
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

    .line 519
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aget-boolean v1, v1, p0

    aput-boolean v1, v0, p1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aget-boolean v1, v1, p0

    aput-boolean v1, v0, p1

    .line 520
    return-void
.end method

.method public static drawParticles(Z)V
    .registers 6

    .prologue
    .line 524
    if-nez p0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pumpAt:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->PUMP:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;F)V

    .line 525
    :cond_f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 526
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 528
    :try_start_14
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFx;->drawParticlesNow(Z)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_1a

    .line 530
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 532
    return-void

    .line 530
    :catchall_1a
    move-exception v1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 531
    throw v1
.end method

.method private static drawParticlesNow(Z)V
    .registers 15

    .prologue
    .line 535
    if-eqz p0, :cond_47

    .line 536
    const/4 v0, 0x0

    move v13, v0

    :goto_4
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    if-ge v13, v0, :cond_47

    .line 537
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v0, v0, v13

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    aget v1, v1, v13

    div-float/2addr v0, v1

    .line 538
    const/16 v1, 0x3f

    const/high16 v2, 0x42800000    # 64.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 539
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

    .line 536
    add-int/lit8 v0, v13, 0x1

    move v13, v0

    goto :goto_4

    .line 542
    :cond_47
    const/4 v0, 0x0

    move v11, v0

    :goto_49
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    if-ge v11, v0, :cond_12b

    .line 543
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aget-boolean v0, v0, v11

    if-eq v0, p0, :cond_57

    .line 542
    :goto_53
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_49

    .line 544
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

    .line 545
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

    .line 546
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    aget v1, v1, v11

    const v2, 0x3e19999a    # 0.15f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_fc

    const v2, 0x3e19999a    # 0.15f

    div-float/2addr v0, v2

    :goto_96
    mul-float v9, v1, v0

    .line 547
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    aget v0, v0, v11

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_105

    .line 548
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

    .line 549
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

    .line 550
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

    .line 544
    :cond_f8
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_77

    .line 546
    :cond_fc
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v0, v2, v0

    const v2, 0x3f59999a    # 0.85f

    div-float/2addr v0, v2

    goto :goto_96

    .line 552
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

    .line 555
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
    .line 461
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p0, v0, v1

    return-void
.end method

.method public static lastSpin(FF)V
    .registers 4

    .prologue
    .line 463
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
    .line 462
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    aput p0, v0, v1

    return-void
.end method

.method public static line(FFFFFFFF)V
    .registers 16

    .prologue
    .line 378
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    if-gtz v0, :cond_5

    .line 383
    :goto_4
    return-void

    .line 379
    :cond_5
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 380
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->la:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p0, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 381
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 382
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
    .line 567
    invoke-virtual {p4, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    invoke-virtual {v0, p0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 568
    return-object p4
.end method

.method public static part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    .registers 22

    .prologue
    .line 435
    const/4 v0, 0x0

    cmpl-float v0, p5, v0

    if-gtz v0, :cond_6

    .line 456
    :goto_5
    return-void

    .line 437
    :cond_6
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    const/16 v1, 0x168

    if-ge v0, v1, :cond_79

    .line 438
    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    add-int/lit8 v0, v2, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 448
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ptex:[Ljava/lang/String;

    aput-object p0, v0, v2

    .line 449
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aput p1, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aput p2, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aput p3, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aput p4, v0, v2

    .line 450
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aput p5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pmax:[F

    aput p5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps0:[F

    aput p6, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->ps1:[F

    aput p7, v0, v2

    .line 451
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pr:[F

    aput p8, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pg:[F

    aput p9, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pb:[F

    aput p10, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pa:[F

    aput p11, v0, v2

    .line 452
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

    .line 453
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    const/4 v1, 0x0

    aput v1, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pstretch:[F

    const/4 v1, 0x0

    aput v1, v0, v2

    .line 454
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->padd:[Z

    aput-boolean p12, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pover:[Z

    aput-boolean p13, v0, v2

    .line 455
    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->last:I

    goto :goto_5

    .line 441
    :cond_79
    const/4 v2, 0x0

    .line 442
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 443
    const/4 v3, 0x0

    :goto_7e
    const/16 v0, 0x168

    if-ge v3, v0, :cond_12

    .line 444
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

    .line 445
    :goto_94
    cmpg-float v4, v0, v1

    if-gez v4, :cond_9f

    move v2, v3

    .line 443
    :goto_99
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_7e

    .line 444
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
    .line 349
    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 350
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->glowNext:Z

    .line 351
    if-eqz p10, :cond_32

    .line 352
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    invoke-static {p1, p2, p3, p4, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->visibleArea(FFFFZ)F

    move-result v2

    .line 353
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->addCap:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->addSoft:F

    sget-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    invoke-static/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModFx;->capVerdict(FFFFZZ)I

    move-result v1

    .line 354
    const/4 v3, 0x1

    if-ne v1, v3, :cond_23

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    .line 363
    :goto_22
    return-void

    .line 355
    :cond_23
    const/4 v3, 0x2

    if-ne v1, v3, :cond_2d

    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    goto :goto_22

    .line 356
    :cond_2d
    sget v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    add-float/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    .line 358
    :cond_32
    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 359
    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 360
    move/from16 v0, p10

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 361
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p1, p2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 362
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

    goto :goto_22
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
    .line 572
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
    .line 367
    sub-float v0, p3, p1

    sub-float v1, p4, p2

    .line 368
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v4, v2

    .line 369
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v4, v2

    if-gez v2, :cond_16

    .line 372
    :goto_15
    return-void

    .line 370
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

    .line 371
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
    .line 416
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    return-object v0
.end method

.method public static update(J)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 485
    long-to-float v0, p0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v2, v0, v2

    move v0, v1

    .line 486
    :goto_8
    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    if-ge v0, v3, :cond_85

    .line 487
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v4, v3, v0

    long-to-float v5, p0

    add-float/2addr v4, v5

    aput v4, v3, v0

    .line 488
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->bage:[F

    aget v3, v3, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->bdur:[F

    aget v4, v4, v0

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_82

    .line 489
    sget v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    add-int/lit8 v3, v3, -0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModFx;->booms:I

    .line 490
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

    .line 491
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

    .line 492
    add-int/lit8 v0, v0, -0x1

    .line 486
    :cond_82
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 495
    :cond_85
    :goto_85
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    if-ge v1, v0, :cond_f0

    .line 496
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v3, v0, v1

    long-to-float v4, p0

    sub-float/2addr v3, v4

    aput v3, v0, v1

    .line 497
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->plife:[F

    aget v0, v0, v1

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_a9

    .line 498
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    .line 499
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->live:I

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->copy(II)V

    .line 500
    add-int/lit8 v1, v1, -0x1

    .line 495
    :goto_a6
    add-int/lit8 v1, v1, 0x1

    goto :goto_85

    .line 503
    :cond_a9
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    aget v0, v0, v1

    cmpl-float v0, v0, v6

    if-lez v0, :cond_cb

    .line 504
    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pdrag:[F

    aget v3, v3, v1

    mul-float/2addr v3, v2

    sub-float/2addr v0, v3

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 505
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v4, v3, v1

    mul-float/2addr v4, v0

    aput v4, v3, v1

    .line 506
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v4, v3, v1

    mul-float/2addr v0, v4

    aput v0, v3, v1

    .line 508
    :cond_cb
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->px:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvx:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    .line 509
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->py:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvy:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    .line 510
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->prot:[F

    aget v3, v0, v1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFx;->pvrot:[F

    aget v4, v4, v1

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v0, v1

    goto :goto_a6

    .line 512
    :cond_f0
    return-void
.end method

.method static visibleArea(FFFFZ)F
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 329
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewArea:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_8

    .line 335
    :cond_7
    :goto_7
    return v1

    .line 330
    :cond_8
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, v0, v2

    .line 331
    if-eqz p4, :cond_5a

    move v2, v1

    :goto_1b
    if-eqz p4, :cond_5e

    move v0, v1

    .line 332
    :goto_1e
    add-float v4, p0, v3

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    add-float/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sub-float v5, p0, v3

    sget v6, Lfr/testudo/spacecorsair/mod/ModFx;->viewHw:F

    sub-float/2addr v2, v6

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v2, v4, v2

    .line 333
    add-float v4, p1, v3

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    add-float/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sub-float v3, p1, v3

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->viewHh:F

    sub-float/2addr v0, v5

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v0, v4, v0

    .line 334
    cmpg-float v3, v2, v1

    if-lez v3, :cond_7

    cmpg-float v3, v0, v1

    if-lez v3, :cond_7

    .line 335
    mul-float/2addr v0, v2

    mul-float v1, p2, p3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_7

    .line 331
    :cond_5a
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewCx:F

    move v2, v0

    goto :goto_1b

    :cond_5e
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->viewCy:F

    goto :goto_1e
.end method
