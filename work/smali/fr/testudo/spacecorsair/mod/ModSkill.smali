.class public final Lfr/testudo/spacecorsair/mod/ModSkill;
.super Ljava/lang/Object;
.source "ModSkill.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;
    }
.end annotation


# static fields
.field static final ACTIVE:I = 0x2

.field static final BARRAGE:I = 0x1

.field static final BARRAGE_MISSILE_X:F = 2.5f

.field static final BARRAGE_PER_TARGET:I = 0x2

.field static final BARRAGE_RANGE:F = 3200.0f

.field static final BARRAGE_TARGETS:I = 0x6

.field static final BIG_PCT_BURST:F = 0.02f

.field static final BIG_PCT_MISSILE:F = 0.006f

.field static final BULWARK:I = 0x2

.field static final BULWARK_MS:I = 0x2710

.field static final BULWARK_RADIUS:F = 1300.0f

.field static final BULWARK_TAKEN:F = 0.6f

.field static final BURST:I = 0x0

.field static final BURST_DPS_SEC:F = 6.0f

.field static final BURST_PUSH:F = 700.0f

.field static final BURST_RADIUS:F = 1400.0f

.field static final BURST_SILENCE_MS:I = 0x5dc

.field static final COL:[[F

.field static final COOL:I = 0x3

.field static final COOL_MS:[I

.field static final CUT_MS:J = 0x47eL

.field static final FIRST_MS:I = 0x1f40

.field static final FLASH_MS:J = 0x104L

.field private static final H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final ICON:[Ljava/lang/String;

.field static final MN:I = 0x18

.field static final NAME:[Ljava/lang/String;

.field static final NONE:I = -0x1

.field static final READY:I = 0x0

.field static final SHAKE_CAST:[F

.field static final SHAKE_TELE:[F

.field static final SKIP_AT:J = 0x370L

.field static final TELE:I = 0x1

.field static final TELE_MS:[I

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static activeMs:I

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static btn:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cb:F

.field private static volatile cg:F

.field private static coolTotal:I

.field private static volatile cr:F

.field private static volatile cutAspect:F

.field private static volatile cutAt:J

.field private static cutLoaded:Z

.field private static volatile cutName:Ljava/lang/String;

.field private static volatile cutOn:Z

.field private static volatile cutSub:Ljava/lang/String;

.field private static volatile cutTex:Lfr/testudo/spacecorsair/display/Texture;

.field private static domeR:F

.field private static domeX:F

.field private static domeY:F

.field private static errAt:J

.field private static exhaustTick:I

.field private static volatile fa:F

.field private static fcastAt:J

.field private static fcastCol:[F

.field private static volatile flashAt:J

.field private static volatile flb:F

.field private static volatile flg:F

.field private static volatile flr:F

.field private static final hp:Lfr/testudo/spacecorsair/engine/Vector2;

.field static volatile lastTick:J

.field private static final mage:[I

.field private static final mdelay:[I

.field private static final mdmg:[F

.field private static final mon:[Z

.field private static final mt:[Lfr/testudo/spacecorsair/business/Element;

.field private static final mvx:[F

.field private static final mvy:[F

.field private static final mx:[F

.field private static final my:[F

.field private static owner:I

.field private static final painted:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static final readyAt:[J

.field static volatile request:Z

.field private static shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

.field static volatile show:Z

.field private static state:I

.field private static final targets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static testAt:J

.field private static testLast:Ljava/lang/String;

.field private static timer:I

.field private static uiAct:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field static volatile uiFrac:F

.field static volatile uiSec:I

.field static volatile uiSkill:I

.field static volatile uiState:I

.field private static wasShift:Z


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v4, 0x18

    const/4 v3, 0x3

    .line 55
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "icon_skill_overload_burst"

    aput-object v1, v0, v7

    const-string v1, "icon_skill_lockon_barrage"

    aput-object v1, v0, v6

    const/4 v1, 0x2

    const-string v2, "icon_skill_bulwark_field"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->ICON:[Ljava/lang/String;

    .line 56
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "Overload Burst"

    aput-object v1, v0, v7

    const-string v1, "Lock-On Barrage"

    aput-object v1, v0, v6

    const/4 v1, 0x2

    const-string v2, "Bulwark Field"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    .line 57
    new-array v0, v3, [[F

    new-array v1, v3, [F

    fill-array-data v1, :array_d8

    aput-object v1, v0, v7

    new-array v1, v3, [F

    fill-array-data v1, :array_e2

    aput-object v1, v0, v6

    const/4 v1, 0x2

    new-array v2, v3, [F

    fill-array-data v2, :array_ec

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    .line 60
    new-array v0, v3, [I

    fill-array-data v0, :array_f6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    .line 61
    new-array v0, v3, [I

    fill-array-data v0, :array_100

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    .line 76
    new-array v0, v3, [F

    fill-array-data v0, :array_10a

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_CAST:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_114

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_TELE:[F

    .line 80
    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/16 v0, 0x1f40

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    const/16 v0, 0x1f40

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    .line 81
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSkill:I

    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->uiState:I

    .line 82
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiFrac:F

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    .line 88
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 108
    new-array v0, v3, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->readyAt:[J

    .line 394
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdmg:[F

    .line 395
    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    .line 396
    new-array v0, v4, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    .line 397
    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    .line 593
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 594
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flr:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flg:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flb:F

    .line 595
    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 696
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 697
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->hp:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 57
    nop

    :array_d8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f0ccccd    # 0.55f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_e2
    .array-data 4
        0x3f800000    # 1.0f
        0x3ea3d70a    # 0.32f
        0x3e800000    # 0.25f
    .end array-data

    :array_ec
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    .line 60
    :array_f6
    .array-data 4
        0x2bc
        0x44c
        0x320
    .end array-data

    .line 61
    :array_100
    .array-data 4
        0x88b8
        0x7530
        0xafc8
    .end array-data

    .line 76
    :array_10a
    .array-data 4
        0x3f400000    # 0.75f
        0x3eb33333    # 0.35f
        0x3ee66666    # 0.45f
    .end array-data

    :array_114
    .array-data 4
        0x3eb33333    # 0.35f
        0x3da3d70a    # 0.08f
        0x3e19999a    # 0.15f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 51
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private static art(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 272
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static attachUi(Landroid/app/Activity;)V
    .registers 6

    .prologue
    .line 797
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".Main"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 834
    :cond_10
    :goto_10
    return-void

    .line 798
    :cond_11
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_29

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_29

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiAct:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_29

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiAct:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_10

    .line 799
    :cond_29
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 800
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;-><init>(Landroid/content/Context;F)V

    .line 801
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setVisibility(I)V

    .line 802
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModSkill$1;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModSkill$1;-><init>()V

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 808
    const/high16 v2, 0x42780000    # 62.0f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 809
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x51

    invoke-direct {v3, v2, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 812
    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 813
    const/high16 v2, 0x43160000    # 150.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 814
    invoke-virtual {p0, v1, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 815
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;

    .line 816
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiAct:Ljava/lang/ref/WeakReference;

    .line 817
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 818
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModSkill$2;

    invoke-direct {v2, p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$2;-><init>(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;Landroid/os/Handler;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7e} :catch_7f

    goto :goto_10

    .line 831
    :catch_7f
    move-exception v0

    goto :goto_10
.end method

.method private static banner(Ljavax/microedition/khronos/opengles/GL10;JFFLfr/testudo/spacecorsair/display/Texture;)V
    .registers 33

    .prologue
    .line 748
    const-wide/16 v2, 0xb4

    cmp-long v2, p1, v2

    if-gez v2, :cond_1e8

    move-wide/from16 v0, p1

    long-to-float v2, v0

    const/high16 v3, 0x43340000    # 180.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    neg-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v2, v4, v2

    mul-float/2addr v2, v3

    mul-float v2, v2, p3

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    move v3, v2

    .line 751
    :goto_1c
    const-wide/16 v4, 0x3b6

    cmp-long v2, p1, v4

    if-lez v2, :cond_20f

    const-wide/16 v4, 0x47e

    sub-long v4, v4, p1

    long-to-float v2, v4

    const/high16 v4, 0x43480000    # 200.0f

    div-float/2addr v2, v4

    move/from16 v26, v2

    .line 752
    :goto_2c
    const/high16 v2, 0x42b40000    # 90.0f

    const v4, 0x3e2e147b    # 0.17f

    mul-float v4, v4, p4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 753
    const v2, 0x3f23d70a    # 0.64f

    mul-float v5, p4, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p3, v2

    add-float v4, v2, v3

    .line 754
    const/high16 v8, -0x3f800000    # -4.0f

    .line 756
    const v2, 0x3fb33333    # 1.4f

    mul-float v6, p3, v2

    const v9, 0x3cf5c28f    # 0.03f

    const v10, 0x3d4ccccd    # 0.05f

    const v11, 0x3db851ec    # 0.09f

    const v2, 0x3f3851ec    # 0.72f

    mul-float v12, v2, v26

    const/4 v13, 0x0

    const v14, 0x3ef0a3d7    # 0.47f

    const v15, 0x3ef0a3d7    # 0.47f

    const v16, 0x3f07ae14    # 0.53f

    const v17, 0x3f07ae14    # 0.53f

    const/16 v18, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p5

    invoke-static/range {v2 .. v18}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V

    .line 757
    neg-float v2, v8

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 758
    sub-float v11, v4, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v7, v3

    add-float v12, v5, v3

    const v3, 0x3fb33333    # 1.4f

    mul-float v13, p3, v3

    const/high16 v14, 0x40800000    # 4.0f

    sget v16, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    sget v17, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    sget v18, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    const v3, 0x3f733333    # 0.95f

    mul-float v19, v3, v26

    const/16 v20, 0x1

    const v21, 0x3ef0a3d7    # 0.47f

    const v22, 0x3ef0a3d7    # 0.47f

    const v23, 0x3f07ae14    # 0.53f

    const v24, 0x3f07ae14    # 0.53f

    const/16 v25, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p5

    move v15, v8

    invoke-static/range {v9 .. v25}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V

    .line 759
    add-float v11, v4, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v7, v2

    sub-float v12, v5, v2

    const v2, 0x3fb33333    # 1.4f

    mul-float v13, p3, v2

    const/high16 v14, 0x40800000    # 4.0f

    sget v16, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    sget v17, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    sget v18, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    const v2, 0x3f733333    # 0.95f

    mul-float v19, v2, v26

    const/16 v20, 0x1

    const v21, 0x3ef0a3d7    # 0.47f

    const v22, 0x3ef0a3d7    # 0.47f

    const v23, 0x3f07ae14    # 0.53f

    const v24, 0x3f07ae14    # 0.53f

    const/16 v25, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p5

    move v15, v8

    invoke-static/range {v9 .. v25}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V

    .line 760
    const-string v2, "fx_glow"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v9

    .line 762
    const v2, 0x3e75c28f    # 0.24f

    mul-float v2, v2, p3

    sub-float v10, v4, v2

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v2, v7

    .line 763
    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float v12, v2, v3

    const v3, 0x3f666666    # 0.9f

    mul-float v13, v2, v3

    const/4 v14, 0x0

    sget v15, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    sget v16, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    sget v17, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    const v3, 0x3f0ccccd    # 0.55f

    mul-float v18, v3, v26

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v22, 0x3f800000    # 1.0f

    const/high16 v23, 0x3f800000    # 1.0f

    const/16 v24, 0x0

    move-object/from16 v8, p0

    move v11, v5

    invoke-static/range {v8 .. v24}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V

    .line 764
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->cutTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 765
    if-eqz v9, :cond_150

    .line 766
    const v3, 0x3e99999a    # 0.3f

    const/high16 v6, 0x40400000    # 3.0f

    sget v8, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 767
    div-float v13, v2, v3

    .line 768
    cmpl-float v6, v13, v2

    if-lez v6, :cond_215

    mul-float v12, v2, v3

    move v13, v2

    .line 769
    :goto_134
    const/high16 v14, -0x3d4c0000    # -90.0f

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    const/high16 v22, 0x3f800000    # 1.0f

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v8, p0

    move v11, v5

    move/from16 v18, v26

    invoke-static/range {v8 .. v24}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V

    .line 772
    :cond_150
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->cutName:Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutSub:Ljava/lang/String;

    .line 773
    const v3, 0x3d75c28f    # 0.06f

    mul-float v3, v3, p3

    sub-float v3, v4, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 774
    if-eqz v9, :cond_1b1

    sget-object v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    if-eqz v3, :cond_1b1

    .line 775
    const/high16 v3, 0x40c00000    # 6.0f

    sub-float v3, v5, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, v26

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v12

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v6

    const v6, 0x3f19999a    # 0.6f

    add-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v13

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v6

    const v6, 0x3f19999a    # 0.6f

    add-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v6

    const v6, 0x3f19999a    # 0.6f

    add-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v15

    const/16 v16, 0x1

    sget-object v17, Lfr/testudo/spacecorsair/textengine/TextSize;->LARGE:Lfr/testudo/spacecorsair/textengine/TextSize;

    move-object/from16 v8, p0

    invoke-static/range {v8 .. v17}, Lfr/testudo/spacecorsair/engine/GameRenderer;->drawText(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IIFFFFZLfr/testudo/spacecorsair/textengine/TextSize;)V

    .line 776
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->restore(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 778
    :cond_1b1
    if-eqz v2, :cond_1e7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1e7

    sget-object v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextNormal:Lfr/testudo/spacecorsair/textengine/GLText;

    if-eqz v3, :cond_1e7

    .line 779
    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v7

    sub-float v3, v5, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f666666    # 0.9f

    mul-float v4, v4, v26

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v12

    const/high16 v13, 0x3f400000    # 0.75f

    const v14, 0x3f51eb85    # 0.82f

    const v15, 0x3f733333    # 0.95f

    const/16 v16, 0x1

    sget-object v17, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMAL:Lfr/testudo/spacecorsair/textengine/TextSize;

    move-object/from16 v8, p0

    move-object v9, v2

    invoke-static/range {v8 .. v17}, Lfr/testudo/spacecorsair/engine/GameRenderer;->drawText(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IIFFFFZLfr/testudo/spacecorsair/textengine/TextSize;)V

    .line 780
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->restore(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 782
    :cond_1e7
    return-void

    .line 749
    :cond_1e8
    const-wide/16 v2, 0x370

    cmp-long v2, p1, v2

    if-gez v2, :cond_1fa

    const-wide/16 v2, 0xb4

    sub-long v2, p1, v2

    long-to-float v2, v2

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v3

    move v3, v2

    goto/16 :goto_1c

    .line 750
    :cond_1fa
    const-wide/16 v2, 0x370

    sub-long v2, p1, v2

    long-to-float v2, v2

    const/high16 v3, 0x43870000    # 270.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v2, v2

    mul-float v2, v2, p3

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    move v3, v2

    goto/16 :goto_1c

    .line 751
    :cond_20f
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v26, v2

    goto/16 :goto_2c

    :cond_215
    move v12, v2

    goto/16 :goto_134
.end method

.method static big(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 266
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 267
    :cond_13
    :goto_13
    return v0

    :cond_14
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_21

    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I

    move-result v1

    const/4 v2, 0x5

    if-ge v1, v2, :cond_13

    :cond_21
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private static burst(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 27

    .prologue
    .line 318
    const/high16 v2, 0x44af0000    # 1400.0f

    const v3, 0x400ccccd    # 2.2f

    mul-float v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v23

    .line 319
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 320
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v5, 0x0

    aget-object v8, v2, v5

    .line 322
    const-string v2, "fx_ring_blast"

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, p1

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v23

    const/high16 v7, 0x44020000    # 520.0f

    const v9, 0x3f733333    # 0.95f

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 323
    const-string v9, "fx_ring_streak"

    const v2, 0x3e99999a    # 0.3f

    mul-float v12, p1, v2

    const v2, 0x400ccccd    # 2.2f

    mul-float v13, v23, v2

    const/high16 v14, 0x43d20000    # 420.0f

    const/4 v2, 0x3

    new-array v15, v2, [F

    fill-array-data v15, :array_23e

    const v16, 0x3f333333    # 0.7f

    move v10, v3

    move v11, v4

    invoke-static/range {v9 .. v16}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 324
    const-string v9, "fx_glow"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x43820000    # 260.0f

    const v2, 0x3f99999a    # 1.2f

    mul-float v16, v23, v2

    const/4 v2, 0x0

    aget v17, v8, v2

    const/4 v2, 0x1

    aget v18, v8, v2

    const/4 v2, 0x2

    aget v19, v8, v2

    const v20, 0x3f0ccccd    # 0.55f

    const/16 v21, 0x1

    const/16 v22, 0x1

    move v10, v3

    move v11, v4

    move/from16 v15, p1

    invoke-static/range {v9 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 325
    const-string v9, "fx_skill_surge"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x43b40000    # 360.0f

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v15, p1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v16, v23, v2

    const/high16 v17, 0x3f800000    # 1.0f

    const v18, 0x3f59999a    # 0.85f

    const v19, 0x3f19999a    # 0.6f

    const v20, 0x3f666666    # 0.9f

    const/16 v21, 0x1

    const/16 v22, 0x1

    move v10, v3

    move v11, v4

    invoke-static/range {v9 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 326
    const/4 v2, 0x0

    :goto_91
    const/16 v5, 0x12

    if-ge v2, v5, :cond_e5

    .line 327
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v10

    double-to-float v5, v6

    const v6, 0x44bb8000    # 1500.0f

    const/high16 v7, 0x45480000    # 3200.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    .line 328
    const-string v9, "fx_spark"

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v7, v10

    mul-float v12, v7, v6

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v5, v10

    mul-float v13, v5, v6

    const/high16 v14, 0x43d20000    # 420.0f

    const/high16 v15, 0x41f00000    # 30.0f

    const/high16 v16, 0x41000000    # 8.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const v18, 0x3f4ccccd    # 0.8f

    const v19, 0x3ee66666    # 0.45f

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x1

    const/16 v22, 0x1

    move v10, v3

    move v11, v4

    invoke-static/range {v9 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 329
    const v5, 0x3d4ccccd    # 0.05f

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 330
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 326
    add-int/lit8 v2, v2, 0x1

    goto :goto_91

    .line 333
    :cond_e5
    const/4 v5, 0x0

    .line 335
    :try_start_e6
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v2, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move-object/from16 v24, v0

    .line 336
    const/4 v2, 0x0

    move v7, v2

    :goto_f2
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v2

    if-ge v7, v2, :cond_183

    .line 337
    move-object/from16 v0, v24

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 338
    instance-of v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v6, :cond_23a

    iget-boolean v6, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v6, :cond_23a

    instance-of v6, v2, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-eqz v6, :cond_112

    move v2, v5

    .line 336
    :goto_10d
    add-int/lit8 v6, v7, 0x1

    move v7, v6

    move v5, v2

    goto :goto_f2

    .line 339
    :cond_112
    check-cast v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 340
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v6, :cond_23a

    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v6, v6, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v6, :cond_23a

    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-nez v6, :cond_23a

    iget-wide v10, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    const-wide/16 v12, 0x0

    cmp-long v6, v10, v12

    if-gtz v6, :cond_130

    move v2, v5

    goto :goto_10d

    .line 341
    :cond_130
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v6

    const/4 v9, -0x1

    if-eq v6, v9, :cond_13b

    move v2, v5

    goto :goto_10d

    .line 342
    :cond_13b
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    cmpl-float v6, v6, v23

    if-lez v6, :cond_14b

    move v2, v5

    goto :goto_10d

    .line 343
    :cond_14b
    const-wide/16 v10, 0x0

    iput-wide v10, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    .line 344
    const/4 v6, 0x0

    iput v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->damage:F

    .line 345
    const/4 v6, 0x1

    iput-boolean v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->ignoreImactDecalOnTarget:Z

    .line 346
    add-int/lit8 v6, v5, 0x1

    const/16 v9, 0x1e

    if-ge v5, v9, :cond_180

    const-string v9, "fx_core"

    iget-object v5, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x43480000    # 200.0f

    const/high16 v15, 0x41a00000    # 20.0f

    const/high16 v16, 0x428c0000    # 70.0f

    const/4 v2, 0x0

    aget v17, v8, v2

    const/4 v2, 0x1

    aget v18, v8, v2

    const/4 v2, 0x2

    aget v19, v8, v2

    const v20, 0x3f666666    # 0.9f

    const/16 v21, 0x1

    const/16 v22, 0x1

    invoke-static/range {v9 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_180
    .catch Ljava/lang/Throwable; {:try_start_e6 .. :try_end_180} :catch_182

    :cond_180
    move v2, v6

    goto :goto_10d

    .line 348
    :catch_182
    move-exception v2

    .line 352
    :cond_183
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->hostiles(Ljava/util/ArrayList;)V

    .line 353
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v7, v2, v5

    .line 354
    const/4 v2, 0x0

    move v6, v2

    :goto_192
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v6, v2, :cond_231

    .line 355
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 356
    iget-boolean v5, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v5, :cond_1aa

    .line 354
    :cond_1a6
    :goto_1a6
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_192

    .line 357
    :cond_1aa
    iget-object v5, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v9

    .line 358
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v5

    add-float v5, v5, v23

    cmpl-float v5, v9, v5

    if-gtz v5, :cond_1a6

    .line 359
    const v5, 0x3ca3d70a    # 0.02f

    move-object/from16 v0, p0

    invoke-static {v0, v2, v7, v5}, Lfr/testudo/spacecorsair/mod/ModSkill;->hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 360
    instance-of v5, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v5, :cond_20b

    move-object v5, v2

    .line 361
    check-cast v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 362
    iget-wide v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->nextShootAlowed:J

    const-wide/16 v12, 0x5dc

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iput-wide v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->nextShootAlowed:J

    .line 363
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v10

    if-nez v10, :cond_20b

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v10

    const/4 v11, 0x1

    if-gt v10, v11, :cond_20b

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v10, v9, v10

    if-lez v10, :cond_20b

    .line 364
    iget-object v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v12, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v12, v3

    div-float/2addr v12, v9

    const/high16 v13, 0x442f0000    # 700.0f

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    iput v11, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 365
    iget-object v5, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v11, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v11, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v11, v4

    div-float v9, v11, v9

    const/high16 v11, 0x442f0000    # 700.0f

    mul-float/2addr v9, v11

    add-float/2addr v9, v10

    iput v9, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 368
    :cond_20b
    const-string v9, "fx_core"

    iget-object v5, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x43820000    # 260.0f

    const/high16 v15, 0x42700000    # 60.0f

    const/high16 v16, 0x43480000    # 200.0f

    const/4 v2, 0x0

    aget v17, v8, v2

    const/4 v2, 0x1

    aget v18, v8, v2

    const/4 v2, 0x2

    aget v19, v8, v2

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x1

    const/16 v22, 0x1

    invoke-static/range {v9 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_1a6

    .line 370
    :cond_231
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop()V

    .line 371
    const-wide/16 v2, 0x28a

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMo(J)V

    .line 372
    return-void

    :cond_23a
    move v2, v5

    goto/16 :goto_10d

    .line 323
    nop

    :array_23e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method private static cast(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V
    .registers 11

    .prologue
    const/4 v4, 0x1

    const v3, 0x3e99999a    # 0.3f

    .line 219
    if-nez p1, :cond_6a

    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, p1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 221
    :goto_13
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cast "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModParts;->skill()V

    .line 223
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v8

    .line 225
    :try_start_36
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_CAST:[F

    aget v0, v0, p1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    .line 226
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v1, v1, p1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;[F)V

    .line 227
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v1, v0, p1

    if-nez p1, :cond_77

    const v0, 0x3ee66666    # 0.45f

    :goto_55
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->flash([FF)V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_58} :catch_10b

    .line 232
    :goto_58
    if-nez p1, :cond_79

    .line 233
    :try_start_5a
    invoke-static {p0, v8}, Lfr/testudo/spacecorsair/mod/ModSkill;->burst(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 234
    const-string v0, "doom_nova"

    const v1, 0x3f666666    # 0.9f

    const/high16 v2, 0x3fa00000    # 1.25f

    const-wide/16 v4, 0x1f4

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_69} :catch_ae

    .line 248
    :goto_69
    return-void

    .line 220
    :cond_6a
    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne p1, v4, :cond_74

    const/16 v0, 0x708

    :goto_71
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    goto :goto_13

    :cond_74
    const/16 v0, 0x2710

    goto :goto_71

    :cond_77
    move v0, v3

    .line 227
    goto :goto_55

    .line 235
    :cond_79
    if-ne p1, v4, :cond_c8

    .line 236
    :try_start_7b
    const-string v0, "fx_ring_double"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v8

    const v4, 0x4019999a    # 2.4f

    mul-float/2addr v4, v8

    const/high16 v5, 0x44020000    # 520.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v6, v6, p1

    invoke-static {p0, v6}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F

    move-result-object v6

    const v7, 0x3f4ccccd    # 0.8f

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 237
    invoke-static {p0, v8}, Lfr/testudo/spacecorsair/mod/ModSkill;->launch(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 238
    const-string v0, "doom_charge"

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3fe66666    # 1.8f

    const-wide/16 v4, 0x12c

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I
    :try_end_ad
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_ad} :catch_ae

    goto :goto_69

    .line 245
    :catch_ae
    move-exception v0

    .line 246
    const-string v1, "skill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cast error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_69

    .line 240
    :cond_c8
    :try_start_c8
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    .line 241
    const v0, 0x44a28000    # 1300.0f

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr v1, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    .line 242
    const-string v0, "repair"

    const v1, 0x3f666666    # 0.9f

    const v2, 0x3f19999a    # 0.6f

    const-wide/16 v4, 0x258

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 243
    const-string v0, "fx_ring_double"

    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    mul-float/2addr v3, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    const v5, 0x400ccccd    # 2.2f

    mul-float/2addr v4, v5

    const/high16 v5, 0x44160000    # 600.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v6, v6, p1

    const v7, 0x3f4ccccd    # 0.8f

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V
    :try_end_109
    .catch Ljava/lang/Throwable; {:try_start_c8 .. :try_end_109} :catch_ae

    goto/16 :goto_69

    .line 228
    :catch_10b
    move-exception v0

    goto/16 :goto_58
.end method

.method static chargeRing(Lfr/testudo/spacecorsair/business/player/PlayerShip;FF[FJ)V
    .registers 20

    .prologue
    .line 662
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p1

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f333333    # 0.7f

    mul-float v4, v4, p2

    sub-float/2addr v3, v4

    mul-float v5, v2, v3

    .line 663
    const-string v2, "fx_ring_double"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_41

    const-string v2, "fx_ring_double"

    .line 664
    :goto_17
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-wide/from16 v0, p4

    long-to-float v6, v0

    const/high16 v7, 0x40c00000    # 6.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const/4 v6, 0x0

    aget v8, p3, v6

    const/4 v6, 0x1

    aget v9, p3, v6

    const/4 v6, 0x2

    aget v10, p3, v6

    const v6, 0x3e99999a    # 0.3f

    const v11, 0x3ee66666    # 0.45f

    mul-float v11, v11, p2

    add-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 665
    return-void

    .line 663
    :cond_41
    const-string v2, "fx_ring"

    goto :goto_17
.end method

.method static clear()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 582
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    move v0, v1

    .line 583
    :goto_7
    const/16 v2, 0x18

    if-ge v0, v2, :cond_17

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aput-boolean v1, v2, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    const/4 v3, 0x0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 584
    :cond_17
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_21

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_36

    :cond_21
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    if-ltz v0, :cond_39

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    aget v0, v0, v2

    div-int/lit8 v0, v0, 0x3

    :goto_30
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 585
    :cond_36
    sput v1, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 586
    return-void

    .line 584
    :cond_39
    const/16 v0, 0x1f40

    goto :goto_30
.end method

.method static cutIn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;[F)V
    .registers 13

    .prologue
    const/4 v9, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 616
    :try_start_4
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIns()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_16

    if-eqz p0, :cond_16

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v2, :cond_17

    .line 635
    :cond_16
    :goto_16
    return-void

    .line 617
    :cond_17
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v7

    .line 618
    if-eqz v7, :cond_96

    iget v2, v7, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 619
    :goto_21
    const/4 v3, 0x4

    if-eq v2, v3, :cond_2a

    const/4 v3, 0x6

    if-eq v2, v3, :cond_2a

    const/4 v3, 0x5

    if-ne v2, v3, :cond_16

    .line 620
    :cond_2a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v8

    .line 621
    if-nez v8, :cond_9d

    move-object v3, v4

    .line 622
    :goto_31
    instance-of v2, v3, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    if-eqz v2, :cond_ad

    move-object v0, v3

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    move-object v2, v0

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;->resident:Z

    if-nez v2, :cond_ad

    move-object v2, v4

    .line 623
    :goto_3e
    if-nez v8, :cond_a0

    move v6, v5

    .line 624
    :goto_41
    if-eqz v8, :cond_a6

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v3, :cond_a6

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v3, v3, v9

    if-lez v3, :cond_a6

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v3, v5

    :goto_58
    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 625
    cmpg-float v3, v6, v9

    if-gtz v3, :cond_62

    const/high16 v3, 0x3f800000    # 1.0f

    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 626
    :cond_62
    if-eqz v2, :cond_a8

    iget v3, v2, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v3, :cond_a8

    :goto_68
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 627
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutName:Ljava/lang/String;

    .line 628
    if-eqz v7, :cond_aa

    iget-object v2, v7, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->name:Ljava/lang/String;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_78
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutSub:Ljava/lang/String;

    .line 629
    invoke-static {p0, p2}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F

    move-result-object v2

    .line 630
    const/4 v3, 0x0

    aget v3, v2, v3

    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    const/4 v3, 0x1

    aget v3, v2, v3

    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    const/4 v3, 0x2

    aget v2, v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    .line 631
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    goto :goto_16

    .line 632
    :catch_94
    move-exception v2

    goto :goto_16

    .line 618
    :cond_96
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v2

    goto :goto_21

    .line 621
    :cond_9d
    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_31

    .line 623
    :cond_a0
    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v3

    move v6, v3

    goto :goto_41

    :cond_a6
    move v3, v5

    .line 624
    goto :goto_58

    :cond_a8
    move-object v2, v4

    .line 626
    goto :goto_68

    .line 628
    :cond_aa
    const-string v2, ""
    :try_end_ac
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_ac} :catch_94

    goto :goto_78

    :cond_ad
    move-object v2, v3

    goto :goto_3e
.end method

.method static cutIns()Z
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 599
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    if-nez v0, :cond_15

    .line 600
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 601
    if-eqz v0, :cond_15

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    const-string v1, "visualCutIn"

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 603
    :cond_15
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    return v0
.end method

.method static damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 18

    .prologue
    .line 478
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-lez v1, :cond_15

    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15

    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15

    if-eqz p0, :cond_15

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_16

    .line 486
    :cond_15
    :goto_15
    return p1

    .line 479
    :cond_16
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v1, :cond_15

    .line 480
    if-eqz p2, :cond_2c

    move-object/from16 v0, p2

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v1, :cond_2c

    move-object/from16 v0, p2

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_15

    .line 481
    :cond_2c
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    sub-float/2addr v2, v3

    .line 482
    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_15

    .line 483
    if-eqz p2, :cond_86

    .line 484
    const-string v1, "fx_skill_shield_hit"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->art(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8c

    const-string v1, "fx_skill_shield_hit"

    :goto_52
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x435c0000    # 220.0f

    const/high16 v7, 0x42a00000    # 80.0f

    const/high16 v8, 0x43480000    # 200.0f

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v10, 0x2

    aget-object v9, v9, v10

    const/4 v10, 0x0

    aget v9, v9, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v11, 0x2

    aget-object v10, v10, v11

    const/4 v11, 0x1

    aget v10, v10, v11

    sget-object v11, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v12, 0x2

    aget-object v11, v11, v12

    const/4 v12, 0x2

    aget v11, v11, v12

    const v12, 0x3f4ccccd    # 0.8f

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 486
    :cond_86
    const v1, 0x3f19999a    # 0.6f

    mul-float p1, p1, v1

    goto :goto_15

    .line 484
    :cond_8c
    const-string v1, "vfx_shield_hit"

    goto :goto_52
.end method

.method private static dec(F)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v6, 0x1

    const/high16 v5, 0x41200000    # 10.0f

    const/4 v4, 0x0

    .line 944
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_16

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 948
    :cond_15
    :goto_15
    return-object v0

    .line 945
    :cond_16
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 946
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 947
    :cond_38
    mul-float v1, p0, v5

    mul-float v2, p0, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5d

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.2f"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 948
    :cond_5d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v1

    if-eqz v1, :cond_15

    const/16 v1, 0x2e

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_15
.end method

.method static drawHud(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 26

    .prologue
    .line 715
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    sget-wide v20, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    .line 716
    const-wide/16 v2, 0x0

    cmp-long v2, v4, v2

    if-nez v2, :cond_11

    const-wide/16 v2, 0x0

    cmp-long v2, v20, v2

    if-nez v2, :cond_11

    .line 743
    :goto_10
    return-void

    .line 718
    :cond_11
    :try_start_11
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_21

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->config:Lfr/testudo/spacecorsair/game/Config;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Config;->hideHud:Z
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_1f} :catch_c2
    .catchall {:try_start_11 .. :try_end_1f} :catchall_e4

    if-eqz v2, :cond_2d

    .line 741
    :cond_21
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_25
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_2a} :catch_2b

    goto :goto_10

    :catch_2b
    move-exception v2

    goto :goto_10

    .line 719
    :cond_2d
    :try_start_2d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 720
    sget v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthX:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    move/from16 v19, v0

    sget v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthY:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    move/from16 v24, v0

    .line 721
    const-string v2, "fx_core"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    .line 722
    const/16 v2, 0xbe2

    move-object/from16 v0, p0

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 724
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_64

    .line 725
    sub-long v4, v22, v4

    .line 726
    const-wide/16 v6, 0x104

    cmp-long v2, v4, v6

    if-gez v2, :cond_60

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-gez v2, :cond_88

    :cond_60
    const-wide/16 v4, 0x0

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    .line 732
    :cond_64
    :goto_64
    const-wide/16 v4, 0x0

    cmp-long v2, v20, v4

    if-eqz v2, :cond_7c

    .line 733
    sub-long v6, v22, v20

    .line 734
    const-wide/16 v4, 0x47e

    cmp-long v2, v6, v4

    if-gez v2, :cond_78

    const-wide/16 v4, 0x0

    cmp-long v2, v6, v4

    if-gez v2, :cond_d9

    :cond_78
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_7c} :catch_c2
    .catchall {:try_start_2d .. :try_end_7c} :catchall_e4

    .line 741
    :cond_7c
    :goto_7c
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_80
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_85} :catch_86

    goto :goto_10

    :catch_86
    move-exception v2

    goto :goto_10

    .line 728
    :cond_88
    :try_start_88
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->fa:F

    const/high16 v6, 0x3f800000    # 1.0f

    long-to-float v4, v4

    const/high16 v5, 0x43820000    # 260.0f

    div-float/2addr v4, v5

    sub-float v4, v6, v4

    mul-float v12, v2, v4

    .line 729
    const/high16 v2, 0x40000000    # 2.0f

    div-float v4, v19, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v5, v24, v2

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v6, v19, v2

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v7, v24, v2

    const/4 v8, 0x0

    sget v9, Lfr/testudo/spacecorsair/mod/ModSkill;->flr:F

    sget v10, Lfr/testudo/spacecorsair/mod/ModSkill;->flg:F

    sget v11, Lfr/testudo/spacecorsair/mod/ModSkill;->flb:F

    const/4 v13, 0x1

    const v14, 0x3ef0a3d7    # 0.47f

    const v15, 0x3ef0a3d7    # 0.47f

    const v16, 0x3f07ae14    # 0.53f

    const v17, 0x3f07ae14    # 0.53f

    const/16 v18, 0x1

    move-object/from16 v2, p0

    invoke-static/range {v2 .. v18}, Lfr/testudo/spacecorsair/mod/ModSkill;->quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V
    :try_end_c1
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_c1} :catch_c2
    .catchall {:try_start_88 .. :try_end_c1} :catchall_e4

    goto :goto_64

    .line 737
    :catch_c2
    move-exception v2

    .line 738
    const-wide/16 v2, 0x0

    :try_start_c5
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    .line 739
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J
    :try_end_cb
    .catchall {:try_start_c5 .. :try_end_cb} :catchall_e4

    .line 741
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_cf
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_d4
    .catch Ljava/lang/Throwable; {:try_start_cf .. :try_end_d4} :catch_d6

    goto/16 :goto_10

    :catch_d6
    move-exception v2

    goto/16 :goto_10

    :cond_d9
    move-object/from16 v5, p0

    move/from16 v8, v19

    move/from16 v9, v24

    move-object v10, v3

    .line 735
    :try_start_e0
    invoke-static/range {v5 .. v10}, Lfr/testudo/spacecorsair/mod/ModSkill;->banner(Ljavax/microedition/khronos/opengles/GL10;JFFLfr/testudo/spacecorsair/display/Texture;)V
    :try_end_e3
    .catch Ljava/lang/Throwable; {:try_start_e0 .. :try_end_e3} :catch_c2
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_e4

    goto :goto_7c

    .line 741
    :catchall_e4
    move-exception v2

    const/16 v3, 0x302

    const/16 v4, 0x303

    :try_start_e9
    move-object/from16 v0, p0

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_ee
    .catch Ljava/lang/Throwable; {:try_start_e9 .. :try_end_ee} :catch_ef

    .line 742
    :goto_ee
    throw v2

    .line 741
    :catch_ef
    move-exception v3

    goto :goto_ee
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 2

    .prologue
    .line 492
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->drawOver0(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 496
    :goto_3
    return-void

    .line 493
    :catch_4
    move-exception v0

    goto :goto_3
.end method

.method private static drawOver0(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 24

    .prologue
    .line 499
    :try_start_0
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCast(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_568

    .line 500
    :goto_3
    sget v16, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    .line 501
    const/4 v2, -0x1

    move/from16 v0, v16

    if-eq v0, v2, :cond_c

    if-nez p0, :cond_d

    .line 578
    :cond_c
    :goto_c
    return-void

    .line 502
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 503
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v13

    .line 504
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v17, v2, v16

    .line 505
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_164

    .line 506
    const/high16 v2, 0x3f800000    # 1.0f

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-float v3, v3

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v4, v4, v16

    int-to-float v4, v4

    div-float/2addr v3, v4

    sub-float v15, v2, v3

    .line 507
    if-nez v16, :cond_18d

    .line 508
    const/high16 v2, 0x44af0000    # 1400.0f

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 510
    const-string v2, "fx_ring_double"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_189

    const-string v2, "fx_ring_double"

    .line 511
    :goto_41
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v14

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, v15

    sub-float/2addr v6, v7

    mul-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v14

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f333333    # 0.7f

    mul-float/2addr v8, v15

    sub-float/2addr v7, v8

    mul-float/2addr v6, v7

    move-wide/from16 v0, v18

    long-to-float v7, v0

    const/high16 v8, 0x40c00000    # 6.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const/4 v8, 0x0

    aget v8, v17, v8

    const/4 v9, 0x1

    aget v9, v17, v9

    const/4 v10, 0x2

    aget v10, v17, v10

    const v11, 0x3eb33333    # 0.35f

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v12, v15

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 512
    const-string v2, "fx_core"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3ecccccd    # 0.4f

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v15

    add-float/2addr v5, v6

    mul-float/2addr v5, v13

    const v6, 0x3ecccccd    # 0.4f

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v15

    add-float/2addr v6, v7

    mul-float/2addr v6, v13

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f666666    # 0.9f

    const v10, 0x3f333333    # 0.7f

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v12, v15

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 514
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v14

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v15

    sub-float/2addr v3, v4

    mul-float v5, v2, v3

    .line 515
    const-string v2, "fx_skill_charge"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-wide/from16 v0, v18

    long-to-float v6, v0

    const/high16 v7, 0x41000000    # 8.0f

    div-float/2addr v6, v7

    neg-float v6, v6

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const/4 v6, 0x0

    aget v8, v17, v6

    const/4 v6, 0x1

    aget v9, v17, v6

    const/4 v6, 0x2

    aget v10, v17, v6

    const v6, 0x3eb33333    # 0.35f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v15

    add-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 516
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fe6666666666666L    # 0.7

    cmpg-double v2, v2, v4

    if-gez v2, :cond_164

    .line 517
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    mul-float v4, v14, v3

    .line 518
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    mul-float/2addr v2, v4

    add-float v4, v5, v2

    .line 519
    const-string v2, "fx_spark"

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v5, v3

    const v6, 0x400ccccd    # 2.2f

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v6, v4

    const v7, 0x400ccccd    # 2.2f

    mul-float/2addr v6, v7

    const/high16 v7, 0x43d20000    # 420.0f

    const/high16 v8, 0x41900000    # 18.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const/4 v10, 0x0

    aget v10, v17, v10

    const/4 v11, 0x1

    aget v11, v17, v11

    const/4 v12, 0x2

    aget v12, v17, v12

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 520
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 546
    :cond_164
    :goto_164
    const/4 v2, 0x1

    move/from16 v0, v16

    if-ne v0, v2, :cond_436

    .line 548
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3a4

    .line 549
    const/4 v2, 0x0

    move v14, v2

    :goto_170
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v14, v2, :cond_3a4

    .line 550
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lfr/testudo/spacecorsair/business/Element;

    .line 551
    iget-boolean v2, v13, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_34c

    .line 549
    :goto_185
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_170

    .line 510
    :cond_189
    const-string v2, "fx_ring"

    goto/16 :goto_41

    .line 522
    :cond_18d
    const/4 v2, 0x1

    move/from16 v0, v16

    if-ne v0, v2, :cond_2c9

    .line 523
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F

    move-result-object v5

    move-object/from16 v2, p0

    move v3, v13

    move v4, v15

    move-wide/from16 v6, v18

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModSkill;->chargeRing(Lfr/testudo/spacecorsair/business/player/PlayerShip;FF[FJ)V

    .line 525
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v20

    .line 526
    const/4 v2, 0x0

    move v14, v2

    :goto_1ab
    move/from16 v0, v20

    if-ge v14, v0, :cond_164

    .line 527
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lfr/testudo/spacecorsair/business/Element;

    .line 528
    iget-boolean v2, v13, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_1c0

    .line 526
    :cond_1bc
    :goto_1bc
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_1ab

    .line 529
    :cond_1c0
    add-int/lit8 v2, v14, 0x1

    int-to-float v2, v2

    add-int/lit8 v3, v20, 0x1

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 530
    cmpg-float v3, v15, v2

    if-ltz v3, :cond_1bc

    .line 531
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v15, v2

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v21

    .line 532
    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v13}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    const v4, 0x40333333    # 2.8f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3fcccccd    # 1.6f

    const v4, 0x3f19999a    # 0.6f

    mul-float v4, v4, v21

    sub-float/2addr v3, v4

    mul-float v5, v2, v3

    .line 533
    const-string v2, "fx_ring"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-wide/from16 v0, v18

    long-to-float v6, v0

    const/high16 v7, 0x40800000    # 4.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const/4 v6, 0x0

    aget v8, v17, v6

    const/4 v6, 0x1

    aget v9, v17, v6

    const/4 v6, 0x2

    aget v10, v17, v6

    const v6, 0x3f666666    # 0.9f

    mul-float v11, v6, v21

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 534
    const-string v2, "fx_skill_lockon"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_279

    const-string v2, "fx_skill_lockon"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f666666    # 0.9f

    mul-float v22, v5, v6

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f666666    # 0.9f

    const v10, 0x3f59999a    # 0.85f

    const v5, 0x3f666666    # 0.9f

    mul-float v11, v5, v21

    const/4 v12, 0x1

    move/from16 v5, v22

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 536
    :goto_245
    const-string v2, "fx_skill_telegraph_strip"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a2

    const-string v2, "fx_skill_telegraph_strip"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x428c0000    # 70.0f

    const/4 v8, 0x0

    aget v8, v17, v8

    const/4 v9, 0x1

    aget v9, v17, v9

    const/4 v10, 0x2

    aget v10, v17, v10

    const v11, 0x3f19999a    # 0.6f

    mul-float v11, v11, v21

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_1bc

    .line 535
    :cond_279
    const-string v2, "fx_plus"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f333333    # 0.7f

    mul-float v22, v5, v6

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v6, v5

    const/high16 v7, 0x42340000    # 45.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f666666    # 0.9f

    const v10, 0x3f59999a    # 0.85f

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v11, v5, v21

    const/4 v12, 0x1

    move/from16 v5, v22

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_245

    .line 537
    :cond_2a2
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v6, 0x0

    aget v6, v17, v6

    const/4 v7, 0x1

    aget v7, v17, v7

    const/4 v8, 0x2

    aget v8, v17, v8

    const v9, 0x3eb33333    # 0.35f

    mul-float v9, v9, v21

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    goto/16 :goto_1bc

    .line 540
    :cond_2c9
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F

    move-result-object v5

    move-object/from16 v2, p0

    move v3, v13

    move v4, v15

    move-wide/from16 v6, v18

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModSkill;->chargeRing(Lfr/testudo/spacecorsair/business/player/PlayerShip;FF[FJ)V

    .line 541
    const v2, 0x44a28000    # 1300.0f

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 542
    const-string v2, "fx_skill_shield_dome"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_349

    const-string v2, "fx_skill_shield_dome"

    :goto_2ef
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v13

    mul-float/2addr v5, v15

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v13

    mul-float/2addr v6, v15

    move-wide/from16 v0, v18

    long-to-float v7, v0

    const/high16 v8, 0x41f00000    # 30.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const/4 v8, 0x0

    aget v8, v17, v8

    const/4 v9, 0x1

    aget v9, v17, v9

    const/4 v10, 0x2

    aget v10, v17, v10

    const/high16 v11, 0x3e800000    # 0.25f

    const v12, 0x3e99999a    # 0.3f

    mul-float/2addr v12, v15

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 543
    const-string v2, "fx_ring"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v13

    mul-float/2addr v5, v15

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v13

    mul-float/2addr v6, v15

    const/4 v7, 0x0

    const/4 v8, 0x0

    aget v8, v17, v8

    const/4 v9, 0x1

    aget v9, v17, v9

    const/4 v10, 0x2

    aget v10, v17, v10

    const v11, 0x3f19999a    # 0.6f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_164

    .line 542
    :cond_349
    const-string v2, "fx_hex"

    goto :goto_2ef

    .line 552
    :cond_34c
    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v13}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    const v4, 0x40333333    # 2.8f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 553
    const-string v2, "fx_ring"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-wide/from16 v0, v18

    long-to-float v6, v0

    const/high16 v7, 0x40800000    # 4.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const/4 v6, 0x0

    aget v8, v17, v6

    const/4 v6, 0x1

    aget v9, v17, v6

    const/4 v6, 0x2

    aget v10, v17, v6

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 554
    const-string v2, "fx_skill_lockon"

    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f666666    # 0.9f

    mul-float v13, v5, v6

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f666666    # 0.9f

    const v10, 0x3f59999a    # 0.85f

    const v11, 0x3f0ccccd    # 0.55f

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_185

    .line 557
    :cond_3a4
    const/4 v2, 0x0

    move v13, v2

    :goto_3a6
    const/16 v2, 0x18

    if-ge v13, v2, :cond_436

    .line 558
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v13

    if-eqz v2, :cond_3b6

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v2, v2, v13

    if-lez v2, :cond_3ba

    .line 557
    :cond_3b6
    :goto_3b6
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_3a6

    .line 559
    :cond_3ba
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v2, v2, v13

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v3, v3, v13

    mul-float/2addr v2, v3

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v3, v3, v13

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v4, v4, v13

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v6, v2

    .line 560
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v6, v2

    if-lez v2, :cond_418

    const-string v2, "fx_tail_missile_strip"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_418

    .line 561
    const-string v2, "fx_tail_missile_strip"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v3, v13

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v4, v4, v13

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v5, v5, v13

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v7, v7, v13

    div-float/2addr v7, v6

    const/high16 v8, 0x432a0000    # 170.0f

    mul-float/2addr v7, v8

    sub-float/2addr v5, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v7, v7, v13

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v8, v8, v13

    div-float v6, v8, v6

    const/high16 v8, 0x432a0000    # 170.0f

    mul-float/2addr v6, v8

    sub-float v6, v7, v6

    const/high16 v7, 0x42480000    # 50.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3ecccccd    # 0.4f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 563
    :cond_418
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v3, v13

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v4, v4, v13

    const/high16 v5, 0x42380000    # 46.0f

    const/high16 v6, 0x42380000    # 46.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const v10, 0x3f19999a    # 0.6f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_3b6

    .line 566
    :cond_436
    const/4 v2, 0x2

    move/from16 v0, v16

    if-ne v0, v2, :cond_c

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_c

    .line 567
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    int-to-float v2, v2

    const v3, 0x461c4000    # 10000.0f

    div-float v20, v2, v3

    .line 568
    const/high16 v2, 0x3f800000    # 1.0f

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    int-to-float v3, v3

    const/high16 v4, 0x44160000    # 600.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    rsub-int v4, v4, 0x2710

    int-to-float v4, v4

    const/high16 v5, 0x437a0000    # 250.0f

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v21, v2, v3

    .line 569
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v18

    long-to-double v4, v0

    const-wide v6, 0x4070400000000000L    # 260.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v15, v2, v3

    .line 570
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v5, v2, v3

    .line 571
    const-string v2, "vfx_shield_bubble"

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    const/4 v7, 0x0

    const/4 v6, 0x0

    aget v8, v17, v6

    const/4 v6, 0x1

    aget v9, v17, v6

    const/4 v6, 0x2

    aget v10, v17, v6

    const v6, 0x3e8f5c29    # 0.28f

    const v11, 0x3da3d70a    # 0.08f

    mul-float/2addr v11, v15

    add-float/2addr v6, v11

    mul-float v11, v6, v21

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 572
    const-string v2, "fx_skill_shield_dome"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_530

    const-string v2, "fx_skill_shield_dome"

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    move-wide/from16 v0, v18

    long-to-float v6, v0

    const/high16 v7, 0x42b40000    # 90.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const/4 v6, 0x0

    aget v8, v17, v6

    const/4 v6, 0x1

    aget v9, v17, v6

    const/4 v6, 0x2

    aget v10, v17, v6

    const v6, 0x3e99999a    # 0.3f

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v11, v15

    add-float/2addr v6, v11

    mul-float v11, v6, v21

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 574
    :goto_4ce
    const-string v2, "fx_ring_double"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_564

    const-string v6, "fx_ring_double"

    .line 575
    :goto_4d8
    sget v7, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    const v2, 0x3f828f5c    # 1.02f

    mul-float v9, v5, v2

    const v2, 0x3f828f5c    # 1.02f

    mul-float v10, v5, v2

    move-wide/from16 v0, v18

    long-to-float v2, v0

    const/high16 v3, 0x428c0000    # 70.0f

    div-float/2addr v2, v3

    neg-float v2, v2

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float v11, v2, v3

    const/4 v2, 0x0

    aget v12, v17, v2

    const/4 v2, 0x1

    aget v13, v17, v2

    const/4 v2, 0x2

    aget v14, v17, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v15, v2, v21

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 576
    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v20, v2

    if-gez v2, :cond_c

    const-wide/16 v2, 0x78

    div-long v2, v18, v2

    const-wide/16 v6, 0x2

    rem-long/2addr v2, v6

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-nez v2, :cond_c

    const-string v2, "fx_ring"

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v6, 0x3e99999a    # 0.3f

    mul-float v11, v6, v21

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_c

    .line 573
    :cond_530
    const-string v6, "fx_hex"

    sget v7, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    const v2, 0x3f7ae148    # 0.98f

    mul-float v9, v5, v2

    const v2, 0x3f7ae148    # 0.98f

    mul-float v10, v5, v2

    move-wide/from16 v0, v18

    long-to-float v2, v0

    const/high16 v3, 0x42b40000    # 90.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float v11, v2, v3

    const/4 v2, 0x0

    aget v12, v17, v2

    const/4 v2, 0x1

    aget v13, v17, v2

    const/4 v2, 0x2

    aget v14, v17, v2

    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    mul-float v15, v2, v21

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_4ce

    .line 574
    :cond_564
    const-string v6, "fx_ring"

    goto/16 :goto_4d8

    .line 499
    :catch_568
    move-exception v2

    goto/16 :goto_3
.end method

.method static factionCast(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 10

    .prologue
    .line 674
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->shifted(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v8

    .line 675
    if-eqz v8, :cond_5b

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->wasShift:Z

    if-nez v0, :cond_5b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_5b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-eqz v0, :cond_5b

    .line 676
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastAt:J

    .line 677
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    .line 678
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->flash([FF)V

    .line 679
    const-string v0, "DIMENSION SHIFT"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;[F)V

    .line 680
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v4

    .line 681
    const-string v0, "fx_ring_double"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v4, v5

    const/high16 v5, 0x44020000    # 520.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    const v7, 0x3f4ccccd    # 0.8f

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 683
    :cond_5b
    sput-boolean v8, Lfr/testudo/spacecorsair/mod/ModSkill;->wasShift:Z

    .line 684
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastAt:J

    sub-long v2, v0, v2

    .line 685
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    if-eqz v0, :cond_90

    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-ltz v0, :cond_90

    const-wide/16 v0, 0x15e

    cmp-long v0, v2, v0

    if-gez v0, :cond_90

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v1

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f000000    # 0.5f

    long-to-float v2, v2

    const/high16 v3, 0x442f0000    # 700.0f

    div-float/2addr v2, v3

    add-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->fcastCol:[F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModSkill;->chargeRing(Lfr/testudo/spacecorsair/business/player/PlayerShip;FF[FJ)V

    .line 686
    :cond_90
    return-void
.end method

.method static factionCol(Lfr/testudo/spacecorsair/business/player/PlayerShip;[F)[F
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 652
    if-nez p0, :cond_29

    const/4 v1, 0x0

    .line 653
    :goto_4
    if-eqz v1, :cond_28

    :try_start_6
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v3, v2

    :goto_9
    if-ge v0, v3, :cond_28

    aget-object v4, v2, v0

    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    const/4 v0, 0x3

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    aput v2, v0, v1

    const/4 v1, 0x1

    iget v2, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    aput v2, v0, v1

    const/4 v1, 0x2

    iget v2, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    aput v2, v0, v1

    move-object p1, v0

    .line 657
    :cond_28
    :goto_28
    return-object p1

    .line 652
    :cond_29
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Ljava/lang/String;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_2c} :catch_31

    move-result-object v1

    goto :goto_4

    .line 653
    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 654
    :catch_31
    move-exception v0

    goto :goto_28
.end method

.method static flash([FF)V
    .registers 4

    .prologue
    const/4 v1, 0x2

    .line 690
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-nez v0, :cond_8

    .line 694
    :goto_7
    return-void

    .line 691
    :cond_8
    const/4 v0, 0x0

    aget v0, p0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flr:F

    const/4 v0, 0x1

    aget v0, p0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flg:F

    aget v0, p0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flb:F

    .line 692
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-ne v0, v1, :cond_25

    :goto_1c
    sput p1, Lfr/testudo/spacecorsair/mod/ModSkill;->fa:F

    .line 693
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    goto :goto_7

    .line 692
    :cond_25
    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v0

    goto :goto_1c
.end method

.method private static hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 6

    .prologue
    .line 303
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-nez v0, :cond_b

    new-instance v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    .line 304
    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput-object p0, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 305
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->level:I

    iput v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->level:I

    .line 306
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 307
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->destroyedOnImpact:Z

    .line 308
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->ignoreImactDecalOnTarget:Z

    .line 309
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->mass:F

    .line 310
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;->DEFAULT:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 311
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->resolveAlteration()V

    .line 312
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSkill;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget v1, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v1, p3

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    :cond_47
    iput p2, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->damage:F

    .line 313
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {p1, v0}, Lfr/testudo/spacecorsair/business/Element;->applyProjectileHit(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 314
    return-void
.end method

.method private static hostiles(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 252
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 254
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v2, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 255
    const/4 v0, 0x0

    move v1, v0

    :goto_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_33

    .line 256
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 257
    if-eqz v0, :cond_23

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_23

    instance-of v3, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v3, :cond_27

    .line 255
    :cond_23
    :goto_23
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d

    .line 258
    :cond_27
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_23

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_31} :catch_32

    goto :goto_23

    .line 260
    :catch_32
    move-exception v0

    .line 263
    :cond_33
    return-void
.end method

.method static laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 289
    .line 290
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v0, :cond_26

    .line 291
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v4, v3

    const/4 v2, 0x0

    move v0, v1

    :goto_a
    if-ge v2, v4, :cond_27

    aget-object v5, v3, v2

    .line 292
    if-nez v5, :cond_13

    .line 291
    :goto_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 293
    :cond_13
    iget v6, v5, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootDamage:I

    int-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    mul-float/2addr v6, v7

    const/16 v7, 0x32

    iget v5, v5, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->timeBewteenShootInMilli:I

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float v5, v6, v5

    add-float/2addr v0, v5

    goto :goto_10

    :cond_26
    move v0, v1

    .line 296
    :cond_27
    cmpl-float v1, v0, v1

    if-lez v1, :cond_2c

    :goto_2b
    return v0

    :cond_2c
    const/high16 v0, 0x42480000    # 50.0f

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->bulletDamage:F

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_2b
.end method

.method private static lastMissile()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    move v1, v0

    .line 471
    :goto_2
    const/16 v2, 0x18

    if-ge v1, v2, :cond_10

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_d

    .line 472
    :goto_c
    return v0

    .line 471
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 472
    :cond_10
    const/4 v0, 0x1

    goto :goto_c
.end method

.method private static launch(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 13

    .prologue
    .line 400
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    if-eqz v0, :cond_39

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->damage:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_39

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->damage:F

    .line 401
    :goto_11
    const/high16 v1, 0x40200000    # 2.5f

    mul-float v5, v0, v1

    .line 402
    const/4 v2, 0x0

    .line 403
    const/4 v0, 0x0

    move v4, v0

    :goto_18
    const/4 v0, 0x2

    if-ge v4, v0, :cond_c7

    .line 404
    const/4 v0, 0x0

    move v1, v0

    :goto_1d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_c2

    const/16 v0, 0x18

    if-ge v2, v0, :cond_c2

    .line 405
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 406
    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v3, :cond_41

    .line 404
    :goto_35
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1d

    .line 400
    :cond_39
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    goto :goto_11

    .line 407
    :cond_41
    rem-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_bd

    const/4 v3, 0x1

    :goto_46
    int-to-float v3, v3

    mul-float/2addr v3, p1

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v6

    .line 408
    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3dcccccd    # 0.1f

    const v9, 0x3d4ccccd    # 0.05f

    rem-int/lit8 v10, v2, 0x3

    int-to-float v10, v10

    mul-float/2addr v9, v10

    sub-float/2addr v8, v9

    mul-float/2addr v8, p1

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v3, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 409
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v7, 0x0

    cmpl-float v3, v3, v7

    if-lez v3, :cond_bf

    const/high16 v3, 0x3f800000    # 1.0f

    :goto_6a
    const v7, -0x41333333    # -0.4f

    invoke-virtual {v6, v3, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    iget v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 410
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v6, v3, v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v6, v3, v2

    .line 411
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v7, 0x44610000    # 900.0f

    mul-float/2addr v6, v7

    aput v6, v3, v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x44610000    # 900.0f

    mul-float/2addr v6, v7

    aput v6, v3, v2

    .line 412
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aput-object v0, v3, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdmg:[F

    aput v5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 413
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    mul-int/lit8 v3, v2, 0x46

    aput v3, v0, v2

    .line 414
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x1

    aput-boolean v3, v0, v2

    .line 415
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_35

    .line 407
    :cond_bd
    const/4 v3, -0x1

    goto :goto_46

    .line 409
    :cond_bf
    const/high16 v3, -0x40800000    # -1.0f

    goto :goto_6a

    .line 403
    :cond_c2
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto/16 :goto_18

    .line 418
    :cond_c7
    if-nez v2, :cond_d9

    const-string v0, "NO TARGETS"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {p0, v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 419
    :cond_d9
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "barrage missiles "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    return-void
.end method

.method private static paint(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    .line 376
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->hostiles(Ljava/util/ArrayList;)V

    .line 377
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    move v6, v5

    .line 378
    :goto_c
    const/4 v0, 0x6

    if-ge v6, v0, :cond_45

    .line 379
    const/4 v3, 0x0

    .line 380
    const/high16 v1, 0x45480000    # 3200.0f

    move v4, v5

    .line 381
    :goto_13
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_43

    .line 382
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 383
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_6d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    move-object v0, v3

    .line 381
    :goto_30
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v3, v0

    goto :goto_13

    .line 384
    :cond_35
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 385
    cmpg-float v7, v2, v1

    if-gez v7, :cond_6d

    move v1, v2

    goto :goto_30

    .line 387
    :cond_43
    if-nez v3, :cond_64

    .line 390
    :cond_45
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "painted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    return-void

    .line 388
    :cond_64
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 378
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_c

    :cond_6d
    move-object v0, v3

    goto :goto_30
.end method

.method private static publish(I)V
    .registers 7

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 196
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModSkill;->uiState:I

    .line 197
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v1, v5, :cond_22

    const/4 v1, 0x0

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-float v2, v2

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float v2, v0, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :cond_22
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiFrac:F

    .line 198
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v0, v5, :cond_35

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    add-int/lit16 v0, v0, 0x3e7

    div-int/lit16 v0, v0, 0x3e8

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_32
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSec:I

    .line 199
    return-void

    .line 198
    :cond_35
    const/4 v0, 0x0

    goto :goto_32
.end method

.method private static quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V
    .registers 29

    .prologue
    .line 701
    if-eqz p1, :cond_9

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p10, v1

    if-gtz v1, :cond_a

    .line 711
    :cond_9
    :goto_9
    return-void

    .line 702
    :cond_a
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iput-object p1, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 703
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p4

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p5

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 704
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p11

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 705
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p12

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p13

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p14

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p15

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 706
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 707
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p16

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 708
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v2, 0x0

    iput-object v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->edgeA:[F

    .line 709
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->hp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 710
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->hp:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v5, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p10

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object v2, p0

    move/from16 v4, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-virtual/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->draw(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/engine/Vector2;FZFFFFZZ)V

    goto :goto_9
.end method

.method private static radiusOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/high16 v0, 0x42200000    # 40.0f

    .line 277
    :try_start_2
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    .line 278
    if-nez v1, :cond_9

    .line 280
    :goto_8
    return v0

    .line 278
    :cond_9
    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_15

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    goto :goto_8

    .line 279
    :catch_15
    move-exception v1

    goto :goto_8
.end method

.method private static restore(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3

    .prologue
    .line 785
    const v0, 0x8074

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 786
    const/16 v0, 0xbe2

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 787
    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-interface {p0, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 788
    return-void
.end method

.method private static sec(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 940
    rem-int/lit16 v0, p0, 0x3e8

    if-nez v0, :cond_b

    div-int/lit16 v0, p0, 0x3e8

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    int-to-float v0, p0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->dec(F)Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method

.method static setCutIns(Z)V
    .registers 3

    .prologue
    .line 607
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 608
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    .line 609
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 610
    if-eqz v0, :cond_18

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualCutIn"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 611
    :cond_18
    return-void
.end method

.method static size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 2

    .prologue
    .line 285
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_7

    const/high16 v0, 0x43c80000    # 400.0f

    :goto_6
    return v0

    :cond_7
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v0, v0

    goto :goto_6
.end method

.method static skillOf(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 4

    .prologue
    const/4 v0, -0x1

    .line 94
    if-eqz p0, :cond_7

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v1, :cond_8

    .line 100
    :cond_7
    :goto_7
    return v0

    .line 95
    :cond_8
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    .line 96
    if-eqz v1, :cond_17

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 97
    :goto_12
    const/4 v2, 0x4

    if-ne v1, v2, :cond_1e

    const/4 v0, 0x0

    goto :goto_7

    .line 96
    :cond_17
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v1

    goto :goto_12

    .line 98
    :cond_1e
    const/4 v2, 0x5

    if-ne v1, v2, :cond_23

    const/4 v0, 0x1

    goto :goto_7

    .line 99
    :cond_23
    const/4 v2, 0x6

    if-ne v1, v2, :cond_7

    const/4 v0, 0x2

    goto :goto_7
.end method

.method static skillOfClass(I)I
    .registers 2

    .prologue
    .line 104
    const/4 v0, 0x4

    if-ne p0, v0, :cond_5

    const/4 v0, 0x0

    :goto_4
    return v0

    :cond_5
    const/4 v0, 0x5

    if-ne p0, v0, :cond_a

    const/4 v0, 0x1

    goto :goto_4

    :cond_a
    const/4 v0, 0x6

    if-ne p0, v0, :cond_f

    const/4 v0, 0x2

    goto :goto_4

    :cond_f
    const/4 v0, -0x1

    goto :goto_4
.end method

.method static skipCut()Z
    .registers 10

    .prologue
    const-wide/16 v8, 0x370

    const-wide/16 v6, 0x0

    const/4 v0, 0x0

    .line 639
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    .line 640
    cmp-long v1, v2, v6

    if-nez v1, :cond_c

    .line 644
    :cond_b
    :goto_b
    return v0

    .line 641
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long v2, v4, v2

    .line 642
    cmp-long v1, v2, v6

    if-ltz v1, :cond_b

    cmp-long v1, v2, v8

    if-gez v1, :cond_b

    .line 643
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    .line 644
    const/4 v0, 0x1

    goto :goto_b
.end method

.method private static testSwitch()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x0

    .line 203
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 204
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->testAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    .line 215
    :cond_10
    :goto_10
    return-void

    .line 205
    :cond_11
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->testAt:J

    .line 206
    const-string v0, "corsair_nodialog"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 207
    const-string v0, "corsair_skill_ready"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v0, v7, :cond_29

    sput v6, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 208
    :cond_29
    const-string v0, "corsair_skill"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_10

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->testLast:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 210
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->testLast:Ljava/lang/String;

    .line 211
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v1, v7, :cond_41

    sput v6, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 212
    :cond_41
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 213
    const-string v1, "skill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "test press "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10
.end method

.method static text(I)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x2

    .line 924
    if-nez p0, :cond_4c

    .line 925
    const-string v0, "<b>Overload Burst</b> (skill button): a {0} s charge, then a ring blast {1} wide around the ship: it destroys enemy shots and missiles inside it, deals {2} s of your laser damage to every enemy in it (titans, flagships, capitals and bosses take at most {3}% of their hull), silences their guns for {4} s and throws light ships back. Cooldown: {5} s."

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v2, v2, p0

    .line 926
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->sec(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    const/high16 v2, 0x452f0000    # 2800.0f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->dec(F)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->dec(F)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    const/16 v2, 0x5dc

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->sec(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    const/4 v2, 0x5

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v3, v3, p0

    div-int/lit16 v3, v3, 0x3e8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 925
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 936
    :goto_4b
    return-object v0

    .line 928
    :cond_4c
    if-ne p0, v4, :cond_9a

    .line 929
    const-string v0, "<b>Lock-On Barrage</b> (skill button): paints up to {0} enemies within {1} over {2} s, then fires {3} homing missiles at each. Each missile deals {4}x your missile damage (titans, flagships, capitals and bosses take at most {5}% of their hull per missile). Cooldown: {6} s."

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x6

    .line 930
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    const/high16 v2, 0x45480000    # 3200.0f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v2, v2, p0

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->sec(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->dec(F)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    const/4 v2, 0x5

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModSkill;->dec(F)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x6

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v3, v3, p0

    div-int/lit16 v3, v3, 0x3e8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 929
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4b

    .line 932
    :cond_9a
    if-ne p0, v3, :cond_df

    .line 933
    const-string v0, "<b>Bulwark Field</b> (skill button): after a {0} s deploy, places a shield dome {1} wide for {2} s. While your ship stays inside it, enemy hits deal {3}% less damage. Cooldown: {4} s."

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v2, v2, p0

    .line 934
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->sec(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    const v2, 0x45228000    # 2600.0f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    const v2, 0x421fffff    # 39.999996f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v2, v2, p0

    div-int/lit16 v2, v2, 0x3e8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 933
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4b

    .line 936
    :cond_df
    const-string v0, ""

    goto/16 :goto_4b
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    .line 114
    :try_start_0
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModSkill;->tick0(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 120
    :cond_3
    :goto_3
    return-void

    .line 115
    :catch_4
    move-exception v0

    .line 116
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 117
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->errAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1388

    cmp-long v1, v4, v6

    if-lez v1, :cond_2d

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->errAt:J

    const-string v1, "skill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tick error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_2d
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    const/4 v1, 0x0

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget v0, v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    goto :goto_3
.end method

.method private static tick0(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 14

    .prologue
    .line 123
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->skillOf(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v2

    .line 124
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    .line 125
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    if-eq v2, v0, :cond_48

    .line 126
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 127
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    if-ltz v0, :cond_25

    .line 128
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_79

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 129
    :goto_1d
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->readyAt:[J

    sget v6, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    int-to-long v8, v0

    add-long/2addr v8, v4

    aput-wide v8, v1, v6

    .line 131
    :cond_25
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->clear()V

    .line 132
    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    .line 133
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 134
    if-ltz v2, :cond_88

    const-wide/16 v0, 0x1f40

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->readyAt:[J

    aget-wide v6, v6, v2

    sub-long v4, v6, v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    :goto_3c
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 135
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    const/16 v1, 0x1f40

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 137
    :cond_48
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_8b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v0

    if-eqz v0, :cond_8b

    const/4 v0, 0x1

    .line 138
    :goto_53
    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSkill:I

    .line 139
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->lastTick:J

    .line 140
    const/4 v1, -0x1

    if-eq v2, v1, :cond_8d

    if-nez v3, :cond_8d

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v1, :cond_8d

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_8d

    if-nez v0, :cond_8d

    const/4 v1, 0x1

    :goto_6b
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModSkill;->show:Z

    .line 141
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModSkill;->tickMissiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 142
    const/4 v1, -0x1

    if-eq v2, v1, :cond_75

    if-eqz v0, :cond_8f

    :cond_75
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 193
    :goto_78
    return-void

    .line 128
    :cond_79
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-nez v0, :cond_7f

    const/4 v0, 0x0

    goto :goto_1d

    :cond_7f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    aget v0, v0, v1

    div-int/lit8 v0, v0, 0x3

    goto :goto_1d

    .line 134
    :cond_88
    const/16 v0, 0x1f40

    goto :goto_3c

    .line 137
    :cond_8b
    const/4 v0, 0x0

    goto :goto_53

    .line 140
    :cond_8d
    const/4 v1, 0x0

    goto :goto_6b

    .line 143
    :cond_8f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->testSwitch()V

    .line 144
    if-nez v3, :cond_98

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-eqz v0, :cond_b3

    .line 145
    :cond_98
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_ac

    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, v2

    div-int/lit8 v0, v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 146
    :cond_ac
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 147
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->publish(I)V

    goto :goto_78

    .line 150
    :cond_b3
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    packed-switch v0, :pswitch_data_1b8

    .line 192
    :cond_b8
    :goto_b8
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->publish(I)V

    goto :goto_78

    .line 152
    :pswitch_bc
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 153
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    if-gtz v0, :cond_d7

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const-string v0, "repair"

    const v1, 0x3ecccccd    # 0.4f

    const v3, 0x3f4ccccd    # 0.8f

    const-wide/16 v4, 0x3e8

    invoke-static {v0, v1, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 154
    :cond_d7
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    goto :goto_b8

    .line 157
    :pswitch_db
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    if-eqz v0, :cond_b8

    .line 158
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 159
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_b8

    .line 160
    const/4 v0, 0x1

    if-ne v2, v0, :cond_105

    .line 161
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->paint(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 162
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_105

    .line 163
    const-string v0, "NO TARGETS"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {p0, v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    goto :goto_b8

    .line 167
    :cond_105
    const/4 v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 168
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v0, v0, v2

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 169
    const/4 v0, 0x1

    if-eq v2, v0, :cond_116

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 170
    :cond_116
    const-string v0, "doom_charge"

    const v1, 0x3f333333    # 0.7f

    const v3, 0x3fa66666    # 1.3f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 171
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v1, v1, v2

    const/4 v3, 0x0

    aget v1, v1, v3

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v3, v3, v2

    const/4 v4, 0x1

    aget v3, v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v4, v4, v2

    const/4 v5, 0x2

    aget v4, v4, v5

    invoke-static {p0, v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 172
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "telegraph "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b8

    .line 176
    :pswitch_165
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 177
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_TELE:[F

    aget v0, v0, v2

    long-to-float v1, p1

    mul-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    .line 178
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    if-gtz v0, :cond_b8

    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->cast(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V

    goto/16 :goto_b8

    .line 181
    :pswitch_181
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 182
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    if-gtz v0, :cond_b8

    .line 183
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 184
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, v2

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 185
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 186
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cooldown "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b8

    .line 150
    nop

    :pswitch_data_1b8
    .packed-switch 0x0
        :pswitch_db
        :pswitch_165
        :pswitch_181
        :pswitch_bc
    .end packed-switch
.end method

.method private static tickMissiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 22

    .prologue
    .line 425
    move-wide/from16 v0, p1

    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v17, v2, v3

    .line 426
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->exhaustTick:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->exhaustTick:I

    .line 427
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_10
    const/16 v2, 0x18

    move/from16 v0, v16

    if-ge v0, v2, :cond_1b7

    .line 428
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v16

    if-nez v2, :cond_21

    .line 427
    :cond_1c
    :goto_1c
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_10

    .line 429
    :cond_21
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v2, v2, v16

    if-lez v2, :cond_32

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v3, v2, v16

    int-to-long v4, v3

    sub-long v4, v4, p1

    long-to-int v3, v4

    aput v3, v2, v16

    goto :goto_1c

    .line 430
    :cond_32
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v3, v2, v16

    int-to-long v4, v3

    add-long v4, v4, p1

    long-to-int v3, v4

    aput v3, v2, v16

    .line 431
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aget-object v5, v2, v16

    .line 432
    if-eqz v5, :cond_46

    iget-boolean v2, v5, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_88

    .line 433
    :cond_46
    const/4 v5, 0x0

    .line 434
    const/high16 v3, 0x45480000    # 3200.0f

    .line 435
    const/4 v2, 0x0

    move v6, v2

    :goto_4b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v6, v2, :cond_84

    .line 436
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 437
    iget-boolean v4, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v4, :cond_65

    move-object v2, v5

    .line 435
    :goto_60
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    move-object v5, v2

    goto :goto_4b

    .line 438
    :cond_65
    iget-object v4, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v7, v7, v16

    sub-float/2addr v4, v7

    float-to-double v8, v4

    iget-object v4, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v7, v7, v16

    sub-float/2addr v4, v7

    float-to-double v10, v4

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v4, v8

    .line 439
    cmpg-float v7, v4, v3

    if-gez v7, :cond_1bb

    move v3, v4

    goto :goto_60

    .line 441
    :cond_84
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aput-object v5, v2, v16

    .line 443
    :cond_88
    const v2, 0x45548000    # 3400.0f

    const/high16 v3, 0x44610000    # 900.0f

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v4, v4, v16

    int-to-float v4, v4

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 444
    if-eqz v5, :cond_166

    .line 445
    iget-object v3, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v4, v4, v16

    sub-float/2addr v3, v4

    iget-object v4, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v6, v6, v16

    sub-float/2addr v4, v6

    .line 446
    mul-float v6, v3, v3

    mul-float v7, v4, v4

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 447
    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x40400000    # 3.0f

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v9, v9, v16

    int-to-float v9, v9

    const/high16 v10, 0x437a0000    # 250.0f

    div-float/2addr v9, v10

    add-float/2addr v8, v9

    mul-float v8, v8, v17

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 448
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v8, v6, v8

    if-lez v8, :cond_f0

    .line 449
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v9, v8, v16

    div-float/2addr v3, v6

    mul-float/2addr v3, v2

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v10, v10, v16

    sub-float/2addr v3, v10

    mul-float/2addr v3, v7

    add-float/2addr v3, v9

    aput v3, v8, v16

    .line 450
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v8, v3, v16

    div-float/2addr v4, v6

    mul-float/2addr v2, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v4, v4, v16

    sub-float/2addr v2, v4

    mul-float/2addr v2, v7

    add-float/2addr v2, v8

    aput v2, v3, v16

    .line 452
    :cond_f0
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/high16 v3, 0x42200000    # 40.0f

    add-float/2addr v2, v3

    cmpg-float v2, v6, v2

    if-gez v2, :cond_166

    if-eqz p0, :cond_166

    .line 453
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v16

    .line 454
    :try_start_102
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdmg:[F

    aget v2, v2, v16

    const v3, 0x3bc49ba6    # 0.006f

    move-object/from16 v0, p0

    invoke-static {v0, v5, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSkill;->hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V
    :try_end_10e
    .catch Ljava/lang/Throwable; {:try_start_102 .. :try_end_10e} :catch_1b8

    .line 455
    :goto_10e
    const-string v2, "fx_boom_small_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_163

    const-string v2, "fx_boom_small_sheet"

    .line 456
    :goto_118
    const/16 v3, 0x8

    const/16 v4, 0x40

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v5, v5, v16

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v6, v6, v16

    const/high16 v7, 0x43820000    # 260.0f

    const-wide/16 v8, 0x258

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3f333333    # 0.7f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 457
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v3, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v4, v4, v16

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43480000    # 200.0f

    const/high16 v8, 0x42700000    # 60.0f

    const/high16 v9, 0x43820000    # 260.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f19999a    # 0.6f

    const v12, 0x3e99999a    # 0.3f

    const v13, 0x3f4ccccd    # 0.8f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 458
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->lastMissile()Z

    move-result v2

    if-eqz v2, :cond_1c

    const-wide/16 v2, 0x1c2

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMo(J)V

    goto/16 :goto_1c

    .line 455
    :cond_163
    const-string v2, "vfx_explosion_sheet"

    goto :goto_118

    .line 462
    :cond_166
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v2, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v4, v4, v16

    mul-float v4, v4, v17

    add-float/2addr v3, v4

    aput v3, v2, v16

    .line 463
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v3, v2, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v4, v4, v16

    mul-float v4, v4, v17

    add-float/2addr v3, v4

    aput v3, v2, v16

    .line 464
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v2, v2, v16

    const/16 v3, 0xfa0

    if-le v2, v3, :cond_18d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v16

    .line 466
    :cond_18d
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->exhaustTick:I

    add-int v2, v2, v16

    rem-int/lit8 v2, v2, 0x3

    if-nez v2, :cond_1c

    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v3, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v4, v4, v16

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43be0000    # 380.0f

    const/high16 v8, 0x41d00000    # 26.0f

    const/high16 v9, 0x42700000    # 60.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const/high16 v12, 0x3e800000    # 0.25f

    const/high16 v13, 0x3f000000    # 0.5f

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_1c

    .line 468
    :cond_1b7
    return-void

    .line 454
    :catch_1b8
    move-exception v2

    goto/16 :goto_10e

    :cond_1bb
    move-object v2, v5

    goto/16 :goto_60
.end method
