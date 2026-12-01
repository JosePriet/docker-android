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

.field private static volatile fa:F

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

    fill-array-data v1, :array_d4

    aput-object v1, v0, v7

    new-array v1, v3, [F

    fill-array-data v1, :array_de

    aput-object v1, v0, v6

    const/4 v1, 0x2

    new-array v2, v3, [F

    fill-array-data v2, :array_e8

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    .line 60
    new-array v0, v3, [I

    fill-array-data v0, :array_f2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    .line 61
    new-array v0, v3, [I

    fill-array-data v0, :array_fc

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    .line 76
    new-array v0, v3, [F

    fill-array-data v0, :array_106

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_CAST:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_110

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

    .line 351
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

    .line 352
    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    .line 353
    new-array v0, v4, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    .line 354
    new-array v0, v4, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    .line 529
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 530
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flr:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flg:F

    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->flb:F

    .line 531
    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 580
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 581
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->hp:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 57
    nop

    :array_d4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f0ccccd    # 0.55f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_de
    .array-data 4
        0x3f800000    # 1.0f
        0x3ea3d70a    # 0.32f
        0x3e800000    # 0.25f
    .end array-data

    :array_e8
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    .line 60
    :array_f2
    .array-data 4
        0x2bc
        0x44c
        0x320
    .end array-data

    .line 61
    :array_fc
    .array-data 4
        0x88b8
        0x7530
        0xafc8
    .end array-data

    .line 76
    :array_106
    .array-data 4
        0x3f400000    # 0.75f
        0x3eb33333    # 0.35f
        0x3ee66666    # 0.45f
    .end array-data

    :array_110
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

.method public static attachUi(Landroid/app/Activity;)V
    .registers 6

    .prologue
    .line 681
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".Main"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 712
    :cond_10
    :goto_10
    return-void

    .line 682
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

    .line 683
    :cond_29
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 684
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;-><init>(Landroid/content/Context;F)V

    .line 685
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setVisibility(I)V

    .line 686
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModSkill$1;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModSkill$1;-><init>()V

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 689
    const/high16 v2, 0x42780000    # 62.0f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 690
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x51

    invoke-direct {v3, v2, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 691
    const/high16 v2, 0x42d80000    # 108.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 692
    invoke-virtual {p0, v1, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;

    .line 694
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiAct:Ljava/lang/ref/WeakReference;

    .line 695
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 696
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModSkill$2;

    invoke-direct {v2, p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$2;-><init>(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;Landroid/os/Handler;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_78} :catch_79

    goto :goto_10

    .line 709
    :catch_79
    move-exception v0

    goto :goto_10
.end method

.method private static banner(Ljavax/microedition/khronos/opengles/GL10;JFFLfr/testudo/spacecorsair/display/Texture;)V
    .registers 33

    .prologue
    .line 632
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

    .line 635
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

    .line 636
    :goto_2c
    const/high16 v2, 0x42b40000    # 90.0f

    const v4, 0x3e2e147b    # 0.17f

    mul-float v4, v4, p4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 637
    const v2, 0x3f23d70a    # 0.64f

    mul-float v5, p4, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p3, v2

    add-float v4, v2, v3

    .line 638
    const/high16 v8, -0x3f800000    # -4.0f

    .line 640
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

    .line 641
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

    .line 642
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

    .line 643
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

    .line 644
    const-string v2, "fx_glow"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v9

    .line 646
    const v2, 0x3e75c28f    # 0.24f

    mul-float v2, v2, p3

    sub-float v10, v4, v2

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v2, v7

    .line 647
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

    .line 648
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->cutTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 649
    if-eqz v9, :cond_150

    .line 650
    const v3, 0x3e99999a    # 0.3f

    const/high16 v6, 0x40400000    # 3.0f

    sget v8, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 651
    div-float v13, v2, v3

    .line 652
    cmpl-float v6, v13, v2

    if-lez v6, :cond_215

    mul-float v12, v2, v3

    move v13, v2

    .line 653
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

    .line 656
    :cond_150
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModSkill;->cutName:Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutSub:Ljava/lang/String;

    .line 657
    const v3, 0x3d75c28f    # 0.06f

    mul-float v3, v3, p3

    sub-float v3, v4, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 658
    if-eqz v9, :cond_1b1

    sget-object v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    if-eqz v3, :cond_1b1

    .line 659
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

    .line 660
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->restore(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 662
    :cond_1b1
    if-eqz v2, :cond_1e7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1e7

    sget-object v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextNormal:Lfr/testudo/spacecorsair/textengine/GLText;

    if-eqz v3, :cond_1e7

    .line 663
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

    .line 664
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->restore(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 666
    :cond_1e7
    return-void

    .line 633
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

    .line 634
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

    .line 635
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

    .line 231
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 232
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
    .line 277
    const/high16 v2, 0x44af0000    # 1400.0f

    const v3, 0x400ccccd    # 2.2f

    mul-float v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v23

    .line 278
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 279
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    const/4 v5, 0x0

    aget-object v8, v2, v5

    .line 281
    const-string v2, "fx_ring_blast"

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, p1

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v23

    const/high16 v7, 0x44020000    # 520.0f

    const v9, 0x3f733333    # 0.95f

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 282
    const-string v9, "fx_ring_streak"

    const v2, 0x3e99999a    # 0.3f

    mul-float v12, p1, v2

    const v2, 0x400ccccd    # 2.2f

    mul-float v13, v23, v2

    const/high16 v14, 0x43d20000    # 420.0f

    const/4 v2, 0x3

    new-array v15, v2, [F

    fill-array-data v15, :array_210

    const v16, 0x3f333333    # 0.7f

    move v10, v3

    move v11, v4

    invoke-static/range {v9 .. v16}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 283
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

    .line 284
    const/4 v2, 0x0

    :goto_6e
    const/16 v5, 0x12

    if-ge v2, v5, :cond_c2

    .line 285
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

    .line 286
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

    .line 287
    const v5, 0x3d4ccccd    # 0.05f

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 288
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 284
    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    .line 291
    :cond_c2
    const/4 v5, 0x0

    .line 293
    :try_start_c3
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v2, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move-object/from16 v24, v0

    .line 294
    const/4 v2, 0x0

    move v7, v2

    :goto_cf
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v2

    if-ge v7, v2, :cond_155

    .line 295
    move-object/from16 v0, v24

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 296
    instance-of v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v6, :cond_20c

    iget-boolean v6, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v6, :cond_20c

    instance-of v6, v2, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-eqz v6, :cond_ef

    move v2, v5

    .line 294
    :goto_ea
    add-int/lit8 v6, v7, 0x1

    move v7, v6

    move v5, v2

    goto :goto_cf

    .line 297
    :cond_ef
    check-cast v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 298
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v6, :cond_20c

    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v6, v6, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v6, :cond_20c

    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-nez v6, :cond_20c

    iget-wide v10, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    const-wide/16 v12, 0x0

    cmp-long v6, v10, v12

    if-gtz v6, :cond_10d

    move v2, v5

    goto :goto_ea

    .line 299
    :cond_10d
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    cmpl-float v6, v6, v23

    if-lez v6, :cond_11d

    move v2, v5

    goto :goto_ea

    .line 300
    :cond_11d
    const-wide/16 v10, 0x0

    iput-wide v10, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    .line 301
    const/4 v6, 0x0

    iput v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->damage:F

    .line 302
    const/4 v6, 0x1

    iput-boolean v6, v2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->ignoreImactDecalOnTarget:Z

    .line 303
    add-int/lit8 v6, v5, 0x1

    const/16 v9, 0x1e

    if-ge v5, v9, :cond_152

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
    :try_end_152
    .catch Ljava/lang/Throwable; {:try_start_c3 .. :try_end_152} :catch_154

    :cond_152
    move v2, v6

    goto :goto_ea

    .line 305
    :catch_154
    move-exception v2

    .line 309
    :cond_155
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->hostiles(Ljava/util/ArrayList;)V

    .line 310
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v7, v2, v5

    .line 311
    const/4 v2, 0x0

    move v6, v2

    :goto_164
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v6, v2, :cond_203

    .line 312
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 313
    iget-boolean v5, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v5, :cond_17c

    .line 311
    :cond_178
    :goto_178
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_164

    .line 314
    :cond_17c
    iget-object v5, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v9

    .line 315
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v5

    add-float v5, v5, v23

    cmpl-float v5, v9, v5

    if-gtz v5, :cond_178

    .line 316
    const v5, 0x3ca3d70a    # 0.02f

    move-object/from16 v0, p0

    invoke-static {v0, v2, v7, v5}, Lfr/testudo/spacecorsair/mod/ModSkill;->hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 317
    instance-of v5, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v5, :cond_1dd

    move-object v5, v2

    .line 318
    check-cast v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 319
    iget-wide v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->nextShootAlowed:J

    const-wide/16 v12, 0x5dc

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iput-wide v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->nextShootAlowed:J

    .line 320
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v10

    if-nez v10, :cond_1dd

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v10

    const/4 v11, 0x1

    if-gt v10, v11, :cond_1dd

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v10, v9, v10

    if-lez v10, :cond_1dd

    .line 321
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

    .line 322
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

    .line 325
    :cond_1dd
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

    goto/16 :goto_178

    .line 327
    :cond_203
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop()V

    .line 328
    const-wide/16 v2, 0x28a

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMo(J)V

    .line 329
    return-void

    :cond_20c
    move v2, v5

    goto/16 :goto_ea

    .line 282
    nop

    :array_210
    .array-data 4
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method private static cast(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V
    .registers 10

    .prologue
    const/4 v5, 0x2

    const v7, 0x3f666666    # 0.9f

    const v6, 0x3f19999a    # 0.6f

    const v3, 0x3e99999a    # 0.3f

    .line 193
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v1

    .line 194
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_CAST:[F

    aget v0, v0, p1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    .line 195
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v2, v2, p1

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;[F)V

    .line 196
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v2, v0, p1

    if-nez p1, :cond_68

    const v0, 0x3ee66666    # 0.45f

    :goto_2d
    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->flash([FF)V

    .line 197
    const-string v0, "skill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cast "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    if-nez p1, :cond_6a

    .line 199
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->burst(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 200
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, p1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 201
    const-string v0, "doom_nova"

    const/high16 v1, 0x3fa00000    # 1.25f

    const-wide/16 v2, 0x1f4

    invoke-static {v0, v7, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 213
    :goto_67
    return-void

    :cond_68
    move v0, v3

    .line 196
    goto :goto_2d

    .line 202
    :cond_6a
    const/4 v0, 0x1

    if-ne p1, v0, :cond_81

    .line 203
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModSkill;->launch(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 204
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/16 v0, 0x708

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 205
    const-string v0, "doom_charge"

    const v1, 0x3fe66666    # 1.8f

    const-wide/16 v2, 0x12c

    invoke-static {v0, v6, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto :goto_67

    .line 207
    :cond_81
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    .line 208
    const v0, 0x44a28000    # 1300.0f

    const v2, 0x3fcccccd    # 1.6f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    .line 209
    sput v5, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/16 v0, 0x2710

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 210
    const-string v0, "repair"

    const-wide/16 v4, 0x258

    invoke-static {v0, v7, v6, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 211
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

    goto :goto_67
.end method

.method static clear()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 518
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    move v0, v1

    .line 519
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

    .line 520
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

    .line 521
    :cond_36
    sput v1, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 522
    return-void

    .line 520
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

    .line 552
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

    .line 570
    :cond_16
    :goto_16
    return-void

    .line 553
    :cond_17
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v7

    .line 554
    if-eqz v7, :cond_92

    iget v2, v7, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 555
    :goto_21
    const/4 v3, 0x4

    if-eq v2, v3, :cond_2a

    const/4 v3, 0x6

    if-eq v2, v3, :cond_2a

    const/4 v3, 0x5

    if-ne v2, v3, :cond_16

    .line 556
    :cond_2a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v8

    .line 557
    if-nez v8, :cond_99

    move-object v3, v4

    .line 558
    :goto_31
    instance-of v2, v3, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    if-eqz v2, :cond_a9

    move-object v0, v3

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    move-object v2, v0

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;->resident:Z

    if-nez v2, :cond_a9

    move-object v2, v4

    .line 559
    :goto_3e
    if-nez v8, :cond_9c

    move v6, v5

    .line 560
    :goto_41
    if-eqz v8, :cond_a2

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v3, :cond_a2

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v3, v3, v9

    if-lez v3, :cond_a2

    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v8, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v3, v5

    :goto_58
    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 561
    cmpg-float v3, v6, v9

    if-gtz v3, :cond_62

    const/high16 v3, 0x3f800000    # 1.0f

    sput v3, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAspect:F

    .line 562
    :cond_62
    if-eqz v2, :cond_a4

    iget v3, v2, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v3, :cond_a4

    :goto_68
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 563
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutName:Ljava/lang/String;

    .line 564
    if-eqz v7, :cond_a6

    iget-object v2, v7, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->name:Ljava/lang/String;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_78
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutSub:Ljava/lang/String;

    .line 565
    const/4 v2, 0x0

    aget v2, p2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cr:F

    const/4 v2, 0x1

    aget v2, p2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cg:F

    const/4 v2, 0x2

    aget v2, p2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cb:F

    .line 566
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    goto :goto_16

    .line 567
    :catch_90
    move-exception v2

    goto :goto_16

    .line 554
    :cond_92
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v2

    goto :goto_21

    .line 557
    :cond_99
    iget-object v3, v8, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_31

    .line 559
    :cond_9c
    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v3

    move v6, v3

    goto :goto_41

    :cond_a2
    move v3, v5

    .line 560
    goto :goto_58

    :cond_a4
    move-object v2, v4

    .line 562
    goto :goto_68

    .line 564
    :cond_a6
    const-string v2, ""
    :try_end_a8
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_a8} :catch_90

    goto :goto_78

    :cond_a9
    move-object v2, v3

    goto :goto_3e
.end method

.method static cutIns()Z
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 535
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    if-nez v0, :cond_15

    .line 536
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 537
    if-eqz v0, :cond_15

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    const-string v1, "visualCutIn"

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 539
    :cond_15
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    return v0
.end method

.method static damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 18

    .prologue
    .line 432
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

    .line 440
    :cond_15
    :goto_15
    return p1

    .line 433
    :cond_16
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v1, :cond_15

    .line 434
    if-eqz p2, :cond_2c

    move-object/from16 v0, p2

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v1, :cond_2c

    move-object/from16 v0, p2

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_15

    .line 435
    :cond_2c
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeX:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeY:F

    sub-float/2addr v2, v3

    .line 436
    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_15

    .line 437
    if-eqz p2, :cond_7e

    .line 438
    const-string v1, "vfx_shield_hit"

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

    .line 440
    :cond_7e
    const v1, 0x3f19999a    # 0.6f

    mul-float p1, p1, v1

    goto :goto_15
.end method

.method private static dec(F)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v6, 0x1

    const/high16 v5, 0x41200000    # 10.0f

    const/4 v4, 0x0

    .line 822
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_16

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 826
    :cond_15
    :goto_15
    return-object v0

    .line 823
    :cond_16
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 824
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 825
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

    .line 826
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
    .line 599
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    sget-wide v20, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J

    .line 600
    const-wide/16 v2, 0x0

    cmp-long v2, v4, v2

    if-nez v2, :cond_11

    const-wide/16 v2, 0x0

    cmp-long v2, v20, v2

    if-nez v2, :cond_11

    .line 627
    :goto_10
    return-void

    .line 602
    :cond_11
    :try_start_11
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_17} :catch_ba
    .catchall {:try_start_11 .. :try_end_17} :catchall_dc

    if-eqz v2, :cond_25

    .line 625
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_1d
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_22} :catch_23

    goto :goto_10

    :catch_23
    move-exception v2

    goto :goto_10

    .line 603
    :cond_25
    :try_start_25
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 604
    sget v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthX:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    move/from16 v19, v0

    sget v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthY:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    move/from16 v24, v0

    .line 605
    const-string v2, "fx_core"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->texture(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    .line 606
    const/16 v2, 0xbe2

    move-object/from16 v0, p0

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 608
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_5c

    .line 609
    sub-long v4, v22, v4

    .line 610
    const-wide/16 v6, 0x104

    cmp-long v2, v4, v6

    if-gez v2, :cond_58

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-gez v2, :cond_80

    :cond_58
    const-wide/16 v4, 0x0

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    .line 616
    :cond_5c
    :goto_5c
    const-wide/16 v4, 0x0

    cmp-long v2, v20, v4

    if-eqz v2, :cond_74

    .line 617
    sub-long v6, v22, v20

    .line 618
    const-wide/16 v4, 0x47e

    cmp-long v2, v6, v4

    if-gez v2, :cond_70

    const-wide/16 v4, 0x0

    cmp-long v2, v6, v4

    if-gez v2, :cond_d1

    :cond_70
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_74} :catch_ba
    .catchall {:try_start_25 .. :try_end_74} :catchall_dc

    .line 625
    :cond_74
    :goto_74
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_78
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_78 .. :try_end_7d} :catch_7e

    goto :goto_10

    :catch_7e
    move-exception v2

    goto :goto_10

    .line 612
    :cond_80
    :try_start_80
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->fa:F

    const/high16 v6, 0x3f800000    # 1.0f

    long-to-float v4, v4

    const/high16 v5, 0x43820000    # 260.0f

    div-float/2addr v4, v5

    sub-float v4, v6, v4

    mul-float v12, v2, v4

    .line 613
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
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_b9} :catch_ba
    .catchall {:try_start_80 .. :try_end_b9} :catchall_dc

    goto :goto_5c

    .line 621
    :catch_ba
    move-exception v2

    .line 622
    const-wide/16 v2, 0x0

    :try_start_bd
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    .line 623
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->cutAt:J
    :try_end_c3
    .catchall {:try_start_bd .. :try_end_c3} :catchall_dc

    .line 625
    const/16 v2, 0x302

    const/16 v3, 0x303

    :try_start_c7
    move-object/from16 v0, p0

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_cc
    .catch Ljava/lang/Throwable; {:try_start_c7 .. :try_end_cc} :catch_ce

    goto/16 :goto_10

    :catch_ce
    move-exception v2

    goto/16 :goto_10

    :cond_d1
    move-object/from16 v5, p0

    move/from16 v8, v19

    move/from16 v9, v24

    move-object v10, v3

    .line 619
    :try_start_d8
    invoke-static/range {v5 .. v10}, Lfr/testudo/spacecorsair/mod/ModSkill;->banner(Ljavax/microedition/khronos/opengles/GL10;JFFLfr/testudo/spacecorsair/display/Texture;)V
    :try_end_db
    .catch Ljava/lang/Throwable; {:try_start_d8 .. :try_end_db} :catch_ba
    .catchall {:try_start_d8 .. :try_end_db} :catchall_dc

    goto :goto_74

    .line 625
    :catchall_dc
    move-exception v2

    const/16 v3, 0x302

    const/16 v4, 0x303

    :try_start_e1
    move-object/from16 v0, p0

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V
    :try_end_e6
    .catch Ljava/lang/Throwable; {:try_start_e1 .. :try_end_e6} :catch_e7

    .line 626
    :goto_e6
    throw v2

    .line 625
    :catch_e7
    move-exception v3

    goto :goto_e6
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 24

    .prologue
    .line 445
    sget v16, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    .line 446
    const/4 v2, -0x1

    move/from16 v0, v16

    if-eq v0, v2, :cond_9

    if-nez p0, :cond_a

    .line 514
    :cond_9
    :goto_9
    return-void

    .line 447
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 448
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v13

    .line 449
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v17, v2, v16

    .line 450
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_128

    .line 451
    const/high16 v2, 0x3f800000    # 1.0f

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-float v3, v3

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v4, v4, v16

    int-to-float v4, v4

    div-float/2addr v3, v4

    sub-float v15, v2, v3

    .line 452
    if-nez v16, :cond_151

    .line 453
    const/high16 v2, 0x44af0000    # 1400.0f

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 455
    const-string v2, "fx_ring_double"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_14d

    const-string v2, "fx_ring_double"

    .line 456
    :goto_3e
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

    .line 457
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

    .line 458
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fe6666666666666L    # 0.7

    cmpg-double v2, v2, v4

    if-gez v2, :cond_128

    .line 459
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

    .line 460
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

    .line 461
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

    .line 462
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 484
    :cond_128
    :goto_128
    const/4 v2, 0x1

    move/from16 v0, v16

    if-ne v0, v2, :cond_345

    .line 486
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2b3

    .line 487
    const/4 v2, 0x0

    move v13, v2

    :goto_134
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v13, v2, :cond_2b3

    .line 488
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lfr/testudo/spacecorsair/business/Element;

    .line 489
    iget-boolean v2, v4, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_27f

    .line 487
    :goto_149
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_134

    .line 455
    :cond_14d
    const-string v2, "fx_ring"

    goto/16 :goto_3e

    .line 464
    :cond_151
    const/4 v2, 0x1

    move/from16 v0, v16

    if-ne v0, v2, :cond_218

    .line 466
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v20

    .line 467
    const/4 v2, 0x0

    move v14, v2

    :goto_15e
    move/from16 v0, v20

    if-ge v14, v0, :cond_128

    .line 468
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lfr/testudo/spacecorsair/business/Element;

    .line 469
    iget-boolean v2, v13, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_173

    .line 467
    :cond_16f
    :goto_16f
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_15e

    .line 470
    :cond_173
    add-int/lit8 v2, v14, 0x1

    int-to-float v2, v2

    add-int/lit8 v3, v20, 0x1

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 471
    cmpg-float v3, v15, v2

    if-ltz v3, :cond_16f

    .line 472
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v15, v2

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v21

    .line 473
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

    .line 474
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

    .line 475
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

    .line 476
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

    goto/16 :goto_16f

    .line 479
    :cond_218
    const v2, 0x44a28000    # 1300.0f

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 480
    const-string v2, "fx_hex"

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

    .line 481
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

    goto/16 :goto_128

    .line 490
    :cond_27f
    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    const v5, 0x40333333    # 2.8f

    mul-float/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 491
    const-string v2, "fx_ring"

    iget-object v3, v4, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v4, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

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

    goto/16 :goto_149

    .line 494
    :cond_2b3
    const/4 v2, 0x0

    move v13, v2

    :goto_2b5
    const/16 v2, 0x18

    if-ge v13, v2, :cond_345

    .line 495
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v13

    if-eqz v2, :cond_2c5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v2, v2, v13

    if-lez v2, :cond_2c9

    .line 494
    :cond_2c5
    :goto_2c5
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_2b5

    .line 496
    :cond_2c9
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

    .line 497
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v6, v2

    if-lez v2, :cond_327

    const-string v2, "fx_tail_missile_strip"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_327

    .line 498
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

    .line 500
    :cond_327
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

    goto :goto_2c5

    .line 503
    :cond_345
    const/4 v2, 0x2

    move/from16 v0, v16

    if-ne v0, v2, :cond_9

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_9

    .line 504
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    int-to-float v2, v2

    const v3, 0x461c4000    # 10000.0f

    div-float v20, v2, v3

    .line 505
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

    .line 506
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

    .line 507
    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->domeR:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v5, v2, v3

    .line 508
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

    .line 509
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

    .line 510
    const-string v2, "fx_ring_double"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_441

    const-string v6, "fx_ring_double"

    .line 511
    :goto_3e9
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

    .line 512
    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v20, v2

    if-gez v2, :cond_9

    const-wide/16 v2, 0x78

    div-long v2, v18, v2

    const-wide/16 v6, 0x2

    rem-long/2addr v2, v6

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-nez v2, :cond_9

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

    goto/16 :goto_9

    .line 510
    :cond_441
    const-string v6, "fx_ring"

    goto :goto_3e9
.end method

.method static flash([FF)V
    .registers 4

    .prologue
    const/4 v1, 0x2

    .line 574
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-nez v0, :cond_8

    .line 578
    :goto_7
    return-void

    .line 575
    :cond_8
    const/4 v0, 0x0

    aget v0, p0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flr:F

    const/4 v0, 0x1

    aget v0, p0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flg:F

    aget v0, p0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flb:F

    .line 576
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-ne v0, v1, :cond_25

    :goto_1c
    sput p1, Lfr/testudo/spacecorsair/mod/ModSkill;->fa:F

    .line 577
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->flashAt:J

    goto :goto_7

    .line 576
    :cond_25
    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v0

    goto :goto_1c
.end method

.method private static hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 6

    .prologue
    .line 263
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-nez v0, :cond_b

    new-instance v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    .line 264
    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput-object p0, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 265
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->level:I

    iput v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->level:I

    .line 266
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->destroyedOnImpact:Z

    .line 267
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->ignoreImactDecalOnTarget:Z

    .line 268
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->mass:F

    .line 269
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;->DEFAULT:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 270
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->resolveAlteration()V

    .line 271
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSkill;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget v1, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v1, p3

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    :cond_3e
    iput p2, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->damage:F

    .line 272
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->shot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {p1, v0}, Lfr/testudo/spacecorsair/business/Element;->applyProjectileHit(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 273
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
    .line 217
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 219
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v2, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 220
    const/4 v0, 0x0

    move v1, v0

    :goto_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_33

    .line 221
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 222
    if-eqz v0, :cond_23

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_23

    instance-of v3, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v3, :cond_27

    .line 220
    :cond_23
    :goto_23
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d

    .line 223
    :cond_27
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_23

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_31} :catch_32

    goto :goto_23

    .line 225
    :catch_32
    move-exception v0

    .line 228
    :cond_33
    return-void
.end method

.method static laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 249
    .line 250
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v0, :cond_26

    .line 251
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v4, v3

    const/4 v2, 0x0

    move v0, v1

    :goto_a
    if-ge v2, v4, :cond_27

    aget-object v5, v3, v2

    .line 252
    if-nez v5, :cond_13

    .line 251
    :goto_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 253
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

    .line 256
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

    .line 425
    :goto_2
    const/16 v2, 0x18

    if-ge v1, v2, :cond_10

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_d

    .line 426
    :goto_c
    return v0

    .line 425
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 426
    :cond_10
    const/4 v0, 0x1

    goto :goto_c
.end method

.method private static launch(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 13

    .prologue
    .line 357
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    if-eqz v0, :cond_39

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->damage:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_39

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->damage:F

    .line 358
    :goto_11
    const/high16 v1, 0x40200000    # 2.5f

    mul-float v5, v0, v1

    .line 359
    const/4 v2, 0x0

    .line 360
    const/4 v0, 0x0

    move v4, v0

    :goto_18
    const/4 v0, 0x2

    if-ge v4, v0, :cond_c7

    .line 361
    const/4 v0, 0x0

    move v1, v0

    :goto_1d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_c2

    const/16 v0, 0x18

    if-ge v2, v0, :cond_c2

    .line 362
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 363
    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v3, :cond_41

    .line 361
    :goto_35
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1d

    .line 357
    :cond_39
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    goto :goto_11

    .line 364
    :cond_41
    rem-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_bd

    const/4 v3, 0x1

    :goto_46
    int-to-float v3, v3

    mul-float/2addr v3, p1

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v6

    .line 365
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

    .line 366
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

    .line 367
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v6, v3, v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModSkill;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v6, v3, v2

    .line 368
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

    .line 369
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aput-object v0, v3, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdmg:[F

    aput v5, v0, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 370
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    mul-int/lit8 v3, v2, 0x46

    aput v3, v0, v2

    .line 371
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x1

    aput-boolean v3, v0, v2

    .line 372
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_35

    .line 364
    :cond_bd
    const/4 v3, -0x1

    goto :goto_46

    .line 366
    :cond_bf
    const/high16 v3, -0x40800000    # -1.0f

    goto :goto_6a

    .line 360
    :cond_c2
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto/16 :goto_18

    .line 375
    :cond_c7
    if-nez v2, :cond_d9

    const-string v0, "NO TARGETS"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {p0, v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 376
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

    .line 377
    return-void
.end method

.method private static paint(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    .line 333
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSkill;->hostiles(Ljava/util/ArrayList;)V

    .line 334
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    move v6, v5

    .line 335
    :goto_c
    const/4 v0, 0x6

    if-ge v6, v0, :cond_45

    .line 336
    const/4 v3, 0x0

    .line 337
    const/high16 v1, 0x45480000    # 3200.0f

    move v4, v5

    .line 338
    :goto_13
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_43

    .line 339
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->targets:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 340
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_6d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    move-object v0, v3

    .line 338
    :goto_30
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v3, v0

    goto :goto_13

    .line 341
    :cond_35
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 342
    cmpg-float v7, v2, v1

    if-gez v7, :cond_6d

    move v1, v2

    goto :goto_30

    .line 344
    :cond_43
    if-nez v3, :cond_64

    .line 347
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

    .line 348
    return-void

    .line 345
    :cond_64
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 335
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

    .line 171
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModSkill;->uiState:I

    .line 172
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

    .line 173
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v0, v5, :cond_35

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    add-int/lit16 v0, v0, 0x3e7

    div-int/lit16 v0, v0, 0x3e8

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_32
    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSec:I

    .line 174
    return-void

    .line 173
    :cond_35
    const/4 v0, 0x0

    goto :goto_32
.end method

.method private static quad(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFFZ)V
    .registers 29

    .prologue
    .line 585
    if-eqz p1, :cond_9

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p10, v1

    if-gtz v1, :cond_a

    .line 595
    :cond_9
    :goto_9
    return-void

    .line 586
    :cond_a
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iput-object p1, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 587
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p4

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p5

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 588
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p11

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 589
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

    .line 590
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->repeatT:Z

    .line 591
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move/from16 v0, p16

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 592
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->H:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v2, 0x0

    iput-object v2, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->edgeA:[F

    .line 593
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->hp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 594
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

    .line 237
    :try_start_2
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    .line 238
    if-nez v1, :cond_9

    .line 240
    :goto_8
    return v0

    .line 238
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

    .line 239
    :catch_15
    move-exception v1

    goto :goto_8
.end method

.method private static restore(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3

    .prologue
    .line 669
    const v0, 0x8074

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 670
    const/16 v0, 0xbe2

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 671
    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-interface {p0, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 672
    return-void
.end method

.method private static sec(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 818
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
    .line 543
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutOn:Z

    .line 544
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->cutLoaded:Z

    .line 545
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 546
    if-eqz v0, :cond_18

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualCutIn"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 547
    :cond_18
    return-void
.end method

.method static size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 2

    .prologue
    .line 245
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

.method private static testSwitch()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x0

    .line 178
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 179
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModSkill;->testAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    .line 190
    :cond_10
    :goto_10
    return-void

    .line 180
    :cond_11
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModSkill;->testAt:J

    .line 181
    const-string v0, "corsair_nodialog"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 182
    const-string v0, "corsair_skill_ready"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v0, v7, :cond_29

    sput v6, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 183
    :cond_29
    const-string v0, "corsair_skill"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    if-eqz v0, :cond_10

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->testLast:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 185
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->testLast:Ljava/lang/String;

    .line 186
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v1, v7, :cond_41

    sput v6, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 187
    :cond_41
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 188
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

    .line 802
    if-nez p0, :cond_4c

    .line 803
    const-string v0, "<b>Overload Burst</b> (skill button): a {0} s charge, then a ring blast {1} wide around the ship: it destroys enemy shots and missiles inside it, deals {2} s of your laser damage to every enemy in it (titans, flagships, capitals and bosses take at most {3}% of their hull), silences their guns for {4} s and throws light ships back. Cooldown: {5} s."

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v2, v2, p0

    .line 804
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

    .line 803
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 814
    :goto_4b
    return-object v0

    .line 806
    :cond_4c
    if-ne p0, v4, :cond_9a

    .line 807
    const-string v0, "<b>Lock-On Barrage</b> (skill button): paints up to {0} enemies within {1} over {2} s, then fires {3} homing missiles at each. Each missile deals {4}x your missile damage (titans, flagships, capitals and bosses take at most {5}% of their hull per missile). Cooldown: {6} s."

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x6

    .line 808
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

    .line 807
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4b

    .line 810
    :cond_9a
    if-ne p0, v3, :cond_df

    .line 811
    const-string v0, "<b>Bulwark Field</b> (skill button): after a {0} s deploy, places a shield dome {1} wide for {2} s. While your ship stays inside it, enemy hits deal {3}% less damage. Cooldown: {4} s."

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v2, v2, p0

    .line 812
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

    .line 811
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4b

    .line 814
    :cond_df
    const-string v0, ""

    goto/16 :goto_4b
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 14

    .prologue
    const/4 v9, -0x1

    const/4 v8, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 109
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->skillOf(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v4

    .line 110
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    .line 111
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    if-eq v4, v0, :cond_21

    .line 112
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->clear()V

    .line 113
    sput v4, Lfr/testudo/spacecorsair/mod/ModSkill;->owner:I

    .line 114
    sput v8, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 115
    const/16 v0, 0x1f40

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 116
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 118
    :cond_21
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_4f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v0

    if-eqz v0, :cond_4f

    move v0, v1

    .line 119
    :goto_2c
    sput v4, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSkill:I

    .line 120
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModSkill;->lastTick:J

    .line 121
    if-eq v4, v9, :cond_51

    if-nez v5, :cond_51

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v3, :cond_51

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v3, :cond_51

    if-nez v0, :cond_51

    move v3, v1

    :goto_43
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModSkill;->show:Z

    .line 122
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModSkill;->tickMissiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 123
    if-eq v4, v9, :cond_4c

    if-eqz v0, :cond_53

    :cond_4c
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 168
    :goto_4e
    return-void

    :cond_4f
    move v0, v2

    .line 118
    goto :goto_2c

    :cond_51
    move v3, v2

    .line 121
    goto :goto_43

    .line 124
    :cond_53
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->testSwitch()V

    .line 125
    if-nez v5, :cond_5c

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-eqz v0, :cond_74

    .line 126
    :cond_5c
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    if-ne v0, v1, :cond_6e

    sput v8, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, v4

    div-int/lit8 v0, v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 127
    :cond_6e
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 128
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModSkill;->publish(I)V

    goto :goto_4e

    .line 131
    :cond_74
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    packed-switch v0, :pswitch_data_154

    .line 167
    :cond_79
    :goto_79
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModSkill;->publish(I)V

    goto :goto_4e

    .line 133
    :pswitch_7d
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 134
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    if-gtz v0, :cond_97

    sput v2, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    const-string v0, "repair"

    const v1, 0x3ecccccd    # 0.4f

    const v3, 0x3f4ccccd    # 0.8f

    const-wide/16 v6, 0x3e8

    invoke-static {v0, v1, v3, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 135
    :cond_97
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    goto :goto_79

    .line 138
    :pswitch_9a
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    if-eqz v0, :cond_79

    .line 139
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    .line 140
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_79

    .line 141
    sput v1, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 142
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->TELE_MS:[I

    aget v0, v0, v4

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 143
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 144
    const-string v0, "doom_charge"

    const v3, 0x3f333333    # 0.7f

    const v5, 0x3fa66666    # 1.3f

    const-wide/16 v6, 0x190

    invoke-static {v0, v3, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 145
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v3, v3, v4

    aget v2, v3, v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v3, v3, v4

    aget v3, v3, v1

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    aget-object v5, v5, v4

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-static {p0, v0, v2, v3, v5}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 146
    const-string v0, "skill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "telegraph "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    if-ne v4, v1, :cond_79

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->paint(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto/16 :goto_79

    .line 151
    :pswitch_103
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 152
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->SHAKE_TELE:[F

    aget v0, v0, v4

    long-to-float v1, p1

    mul-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    .line 153
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    if-gtz v0, :cond_79

    invoke-static {p0, v4}, Lfr/testudo/spacecorsair/mod/ModSkill;->cast(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V

    goto/16 :goto_79

    .line 156
    :pswitch_11f
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    .line 157
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->activeMs:I

    if-gtz v0, :cond_79

    .line 158
    sput v8, Lfr/testudo/spacecorsair/mod/ModSkill;->state:I

    .line 159
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->COOL_MS:[I

    aget v0, v0, v4

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    .line 160
    sget v0, Lfr/testudo/spacecorsair/mod/ModSkill;->timer:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModSkill;->coolTotal:I

    .line 161
    const-string v0, "skill"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cooldown "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->NAME:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_79

    .line 131
    :pswitch_data_154
    .packed-switch 0x0
        :pswitch_9a
        :pswitch_103
        :pswitch_11f
        :pswitch_7d
    .end packed-switch
.end method

.method private static tickMissiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 22

    .prologue
    .line 380
    move-wide/from16 v0, p1

    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v17, v2, v3

    .line 381
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_a
    const/16 v2, 0x18

    move/from16 v0, v16

    if-ge v0, v2, :cond_1a9

    .line 382
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    aget-boolean v2, v2, v16

    if-nez v2, :cond_1b

    .line 381
    :cond_16
    :goto_16
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_a

    .line 383
    :cond_1b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v2, v2, v16

    if-lez v2, :cond_2c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdelay:[I

    aget v3, v2, v16

    int-to-long v4, v3

    sub-long v4, v4, p1

    long-to-int v3, v4

    aput v3, v2, v16

    goto :goto_16

    .line 384
    :cond_2c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v3, v2, v16

    int-to-long v4, v3

    add-long v4, v4, p1

    long-to-int v3, v4

    aput v3, v2, v16

    .line 385
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aget-object v5, v2, v16

    .line 386
    if-eqz v5, :cond_40

    iget-boolean v2, v5, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_82

    .line 387
    :cond_40
    const/4 v5, 0x0

    .line 388
    const/high16 v3, 0x45480000    # 3200.0f

    .line 389
    const/4 v2, 0x0

    move v6, v2

    :goto_45
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v6, v2, :cond_7e

    .line 390
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->painted:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 391
    iget-boolean v4, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v4, :cond_5f

    move-object v2, v5

    .line 389
    :goto_5a
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    move-object v5, v2

    goto :goto_45

    .line 392
    :cond_5f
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

    .line 393
    cmpg-float v7, v4, v3

    if-gez v7, :cond_1ad

    move v3, v4

    goto :goto_5a

    .line 395
    :cond_7e
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mt:[Lfr/testudo/spacecorsair/business/Element;

    aput-object v5, v2, v16

    .line 397
    :cond_82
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

    .line 398
    if-eqz v5, :cond_160

    .line 399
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

    .line 400
    mul-float v6, v3, v3

    mul-float v7, v4, v4

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 401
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

    .line 402
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v8, v6, v8

    if-lez v8, :cond_ea

    .line 403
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

    .line 404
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

    .line 406
    :cond_ea
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModSkill;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/high16 v3, 0x42200000    # 40.0f

    add-float/2addr v2, v3

    cmpg-float v2, v6, v2

    if-gez v2, :cond_160

    if-eqz p0, :cond_160

    .line 407
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v16

    .line 408
    :try_start_fc
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mdmg:[F

    aget v2, v2, v16

    const v3, 0x3bc49ba6    # 0.006f

    move-object/from16 v0, p0

    invoke-static {v0, v5, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSkill;->hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/Element;FF)V
    :try_end_108
    .catch Ljava/lang/Throwable; {:try_start_fc .. :try_end_108} :catch_1aa

    .line 409
    :goto_108
    const-string v2, "fx_boom_small_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_15d

    const-string v2, "fx_boom_small_sheet"

    .line 410
    :goto_112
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

    .line 411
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

    .line 412
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->lastMissile()Z

    move-result v2

    if-eqz v2, :cond_16

    const-wide/16 v2, 0x1c2

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMo(J)V

    goto/16 :goto_16

    .line 409
    :cond_15d
    const-string v2, "vfx_explosion_sheet"

    goto :goto_112

    .line 416
    :cond_160
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mx:[F

    aget v3, v2, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvx:[F

    aget v4, v4, v16

    mul-float v4, v4, v17

    add-float/2addr v3, v4

    aput v3, v2, v16

    .line 417
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->my:[F

    aget v3, v2, v16

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModSkill;->mvy:[F

    aget v4, v4, v16

    mul-float v4, v4, v17

    add-float/2addr v3, v4

    aput v3, v2, v16

    .line 418
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mage:[I

    aget v2, v2, v16

    const/16 v3, 0xfa0

    if-le v2, v3, :cond_187

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->mon:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v16

    .line 420
    :cond_187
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

    goto/16 :goto_16

    .line 422
    :cond_1a9
    return-void

    .line 408
    :catch_1aa
    move-exception v2

    goto/16 :goto_108

    :cond_1ad
    move-object v2, v5

    goto/16 :goto_5a
.end method
