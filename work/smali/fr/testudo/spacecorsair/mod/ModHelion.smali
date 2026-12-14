.class public final Lfr/testudo/spacecorsair/mod/ModHelion;
.super Ljava/lang/Object;
.source "ModHelion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModHelion$P;,
        Lfr/testudo/spacecorsair/mod/ModHelion$N;,
        Lfr/testudo/spacecorsair/mod/ModHelion$S;
    }
.end annotation


# static fields
.field static final AFTER_SPEED:F = 0.7f

.field static final ARM_MS:J = 0x5dcL

.field static final ARRIVE:F = 220.0f

.field static final B:F = 1.0f

.field static final BIG:I = 0x2

.field static final BIG_DR:F = 0.1f

.field static final CLOAK_MS:J = 0x1f40L

.field static final COMBAT_MS:J = 0x1388L

.field static final DMG:[F

.field static final FLICKER_GAP_MS:J = 0x9c4L

.field static final FLICKER_MS:J = 0x190L

.field static final FLIGHT:[F

.field static final G:F = 0.5f

.field static final HALF:F = 0.5f

.field static final ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

.field private static final NOKEYS:[Lfr/testudo/spacecorsair/business/Element;

.field static final NONE:I = 0x0

.field private static final NPC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModHelion$N;",
            ">;"
        }
    .end annotation
.end field

.field static final OWN_A:F = 0.35f

.field static final PARTNER_A:F = 0.5f

.field static final R:F = 0.75f

.field static final REACQUIRE:F = 2600.0f

.field static final REFILL_MS:J = 0xbb8L

.field private static final SEARCH:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/ennemis/Ennemis;",
            "Lfr/testudo/spacecorsair/mod/ModHelion$S;",
            ">;"
        }
    .end annotation
.end field

.field static final SEARCH_MS:J = 0xfa0L

.field static final SHOWN_MS:J = 0x1770L

.field static final SMALL:I = 0x1

.field static final SPEED:[F

.field static final SPOT:F = 500.0f

.field static final TRAIL_MS:J = 0x3e8L

.field private static volatile anyVeil:Z

.field private static cachedAt:J

.field private static cachedKind:I

.field private static cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

.field private static errLogs:I

.field private static fA:Ljava/lang/reflect/Field;

.field private static fIdx:Ljava/lang/reflect/Field;

.field private static fSize:Ljava/lang/reflect/Field;

.field private static fadeErr:I

.field private static final goal:Lfr/testudo/spacecorsair/engine/Vector2;

.field static volatile guestAt:J

.field static volatile guestHidden:Z

.field static volatile guestKind:I

.field private static huntedAt:J

.field private static huntedWas:Z

.field private static lanSendAt:J

.field private static lanSentHidden:Z

.field private static lanSentKind:I

.field private static logNext:J

.field private static logs:I

.field private static final npcCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[J>;"
        }
    .end annotation
.end field

.field private static npcSweepMs:J

.field private static npcVeiled:Z

.field private static selfFrom:I

.field private static selfTo:I

.field private static final ta:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tb:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final testNpc:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static testSeen:Ljava/lang/String;

.field private static tvAt:J

.field private static tvCache:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v1, 0x5

    const/4 v2, -0x1

    .line 50
    new-array v0, v1, [F

    fill-array-data v0, :array_70

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SPEED:[F

    .line 51
    new-array v0, v1, [F

    fill-array-data v0, :array_7e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->FLIGHT:[F

    .line 52
    new-array v0, v1, [F

    fill-array-data v0, :array_8c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->DMG:[F

    .line 143
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModHelion$P;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    .line 203
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    .line 204
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcCache:Ljava/util/Map;

    .line 205
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->testNpc:Ljava/util/Map;

    .line 400
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    .line 401
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 485
    const/4 v0, 0x0

    new-array v0, v0, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NOKEYS:[Lfr/testudo/spacecorsair/business/Element;

    .line 552
    const-wide/high16 v0, -0x2000000000000000L    # -2.6815615859885194E154

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedAt:J

    .line 661
    sput v2, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSentKind:I

    .line 687
    sput v2, Lfr/testudo/spacecorsair/mod/ModHelion;->selfFrom:I

    sput v2, Lfr/testudo/spacecorsair/mod/ModHelion;->selfTo:I

    .line 841
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ta:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->tb:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 50
    nop

    :array_70
    .array-data 4
        0x3d4ccccd    # 0.05f
        0x3dcccccd    # 0.1f
        0x3e19999a    # 0.15f
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
    .end array-data

    .line 51
    :array_7e
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e19999a    # 0.15f
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
        0x3e99999a    # 0.3f
    .end array-data

    .line 52
    :array_8c
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3e75c28f    # 0.24f
        0x3e8f5c29    # 0.28f
        0x3ea3d70a    # 0.32f
        0x3eb33333    # 0.35f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static absorb(FF[F)F
    .registers 6

    .prologue
    .line 101
    const/4 v0, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 102
    const/4 v1, 0x0

    sub-float v2, p1, v0

    aput v2, p2, v1

    .line 103
    sub-float v0, p0, v0

    return v0
.end method

.method private static afterImages(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 19

    .prologue
    .line 827
    if-eqz p1, :cond_14

    move-object/from16 v0, p1

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v1, :cond_14

    move-object/from16 v0, p1

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_14

    move-object/from16 v0, p0

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    if-nez v1, :cond_15

    .line 832
    :cond_14
    return-void

    .line 828
    :cond_15
    const/4 v1, 0x0

    move/from16 v16, v1

    :goto_18
    move-object/from16 v0, p0

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    move/from16 v0, v16

    if-ge v0, v1, :cond_14

    .line 829
    const v1, 0x3ecccccd    # 0.4f

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, v16

    int-to-float v3, v0

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    mul-float v10, v1, v2

    .line 830
    move-object/from16 v0, p1

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    aget v2, v2, v16

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ay:[F

    aget v3, v3, v16

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v5, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ar:[F

    aget v6, v6, v16

    const/high16 v7, 0x3f400000    # 0.75f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static/range {v1 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 828
    add-int/lit8 v1, v16, 0x1

    move/from16 v16, v1

    goto :goto_18
.end method

.method private static afterSample(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;FJ)V
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 815
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->aAcc:J

    add-long/2addr v2, p3

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->aAcc:J

    .line 816
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->aAcc:J

    const-wide/16 v4, 0x46

    cmp-long v0, v2, v4

    if-gez v0, :cond_f

    .line 823
    :cond_e
    :goto_e
    return-void

    .line 817
    :cond_f
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->aAcc:J

    .line 818
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_36

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_36

    const v0, 0x3f333333    # 0.7f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    mul-float/2addr v0, v2

    cmpl-float v0, p2, v0

    if-lez v0, :cond_36

    const/4 v0, 0x1

    .line 819
    :goto_29
    if-nez v0, :cond_38

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    if-lez v0, :cond_e

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    goto :goto_e

    :cond_36
    move v0, v1

    .line 818
    goto :goto_29

    .line 820
    :cond_38
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_3d
    if-lez v0, :cond_60

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    aput v3, v2, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ay:[F

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ay:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    aput v3, v2, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ar:[F

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ar:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    aput v3, v2, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_3d

    .line 821
    :cond_60
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v2, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ay:[F

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v2, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ar:[F

    iget v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aput v2, v0, v1

    .line 822
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    array-length v1, v1

    if-ge v0, v1, :cond_e

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    goto :goto_e
.end method

.method static armMs()J
    .registers 5

    .prologue
    .line 59
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "helion.arm_s"

    const/high16 v2, 0x3fc00000    # 1.5f

    const/4 v3, 0x0

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static armed(JJJ)Z
    .registers 8

    .prologue
    .line 84
    sub-long v0, p0, p2

    cmp-long v0, v0, p4

    if-ltz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static bigDr()F
    .registers 4

    .prologue
    .line 65
    const-string v0, "helion.big_dr"

    const v1, 0x3dcccccd    # 0.1f

    const/4 v2, 0x0

    const v3, 0x3f666666    # 0.9f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method public static blocks(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 267
    if-eqz p1, :cond_d

    :try_start_3
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_e

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 270
    :cond_d
    :goto_d
    return v0

    .line 268
    :cond_e
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_11} :catch_13

    move-result v0

    goto :goto_d

    .line 269
    :catch_13
    move-exception v1

    goto :goto_d
.end method

.method public static blocksCivil(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 277
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 278
    if-eqz v1, :cond_e

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    .line 280
    :cond_e
    :goto_e
    return v0

    .line 279
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method private static brk(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 576
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    .line 577
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->lastBreak:J

    .line 578
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-nez v1, :cond_b

    .line 583
    :goto_a
    return-void

    .line 579
    :cond_b
    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    .line 580
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->ripple(Lfr/testudo/spacecorsair/mod/ModHelion$P;Z)V

    .line 581
    const-string v0, "shield_down"

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3fa66666    # 1.3f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veil broken by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    goto :goto_a
.end method

.method static clampSt(I)I
    .registers 3

    .prologue
    .line 72
    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static clear()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 869
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->testNpc:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 870
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModHelion;->npcVeiled:Z

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModHelion;->anyVeil:Z

    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfTo:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfFrom:I

    .line 871
    return-void
.end method

.method static cloakMs()J
    .registers 5

    .prologue
    .line 62
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "helion.cloak_s"

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static cycle([I[JZJJJ)I
    .registers 16

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 89
    if-nez p2, :cond_b

    aput v0, p0, v0

    aput-wide v4, p1, v0

    .line 96
    :goto_a
    return v0

    .line 90
    :cond_b
    aget v2, p0, v0

    if-nez v2, :cond_15

    aput v1, p0, v0

    aput-wide p5, p1, v0

    move v0, v1

    goto :goto_a

    .line 91
    :cond_15
    aget-wide v2, p1, v0

    sub-long/2addr v2, p3

    aput-wide v2, p1, v0

    .line 92
    :goto_1a
    aget-wide v2, p1, v0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_35

    .line 93
    aget v2, p0, v0

    if-ne v2, v1, :cond_2d

    const/4 v2, 0x2

    aput v2, p0, v0

    aget-wide v2, p1, v0

    add-long/2addr v2, p7

    aput-wide v2, p1, v0

    goto :goto_1a

    .line 94
    :cond_2d
    aput v1, p0, v0

    aget-wide v2, p1, v0

    add-long/2addr v2, p5

    aput-wide v2, p1, v0

    goto :goto_1a

    .line 96
    :cond_35
    aget v0, p0, v0

    goto :goto_a
.end method

.method static dmgBonus(I)F
    .registers 5

    .prologue
    .line 70
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->clampSt(I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helion.dmg_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->DMG:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static drawMe(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V
    .registers 8

    .prologue
    .line 746
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    .line 747
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v1, :cond_e

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_e

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-eqz v1, :cond_14

    :cond_e
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfTo:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfFrom:I

    .line 758
    :cond_13
    :goto_13
    return-void

    .line 748
    :cond_14
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v1, :cond_2b

    .line 749
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->ownA()F

    move-result v1

    invoke-static {p1, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->fade(IF)V

    .line 750
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 751
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->afterImages(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 752
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    invoke-static {p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->shimmer(Lfr/testudo/spacecorsair/business/Element;J)V

    .line 754
    :cond_2b
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->rippleAt:J

    sub-long/2addr v2, v4

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->rippleOut:Z

    invoke-static {p0, v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->rippleAt(Lfr/testudo/spacecorsair/business/Element;JZ)V

    .line 755
    sput p1, Lfr/testudo/spacecorsair/mod/ModHelion;->selfFrom:I

    .line 756
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->mark()I

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModHelion;->selfTo:I

    .line 757
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v1, :cond_13

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->pvp()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-static {v0, p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->pvpTrail(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto :goto_13
.end method

.method static drawn(Lfr/testudo/spacecorsair/business/Element;I)V
    .registers 8

    .prologue
    .line 729
    if-gez p1, :cond_3

    .line 743
    :cond_2
    :goto_2
    return-void

    .line 731
    :cond_3
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_2

    .line 732
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_17

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->drawMe(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V

    goto :goto_2

    .line 740
    :catch_15
    move-exception v0

    goto :goto_2

    .line 733
    :cond_17
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 734
    if-eqz v0, :cond_2

    .line 735
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v1, :cond_31

    .line 736
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->ownA()F

    move-result v1

    invoke-static {p1, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->fade(IF)V

    .line 737
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    invoke-static {p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->shimmer(Lfr/testudo/spacecorsair/business/Element;J)V

    .line 739
    :cond_31
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleAt:J

    sub-long/2addr v2, v4

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleOut:Z

    invoke-static {p0, v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->rippleAt(Lfr/testudo/spacecorsair/business/Element;JZ)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3b} :catch_15

    goto :goto_2
.end method

.method private static fade(IF)V
    .registers 8

    .prologue
    .line 767
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->fA:Ljava/lang/reflect/Field;

    if-nez v0, :cond_2e

    .line 768
    const-class v0, Lfr/testudo/spacecorsair/display/RenderElement;

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 769
    const-class v1, Lfr/testudo/spacecorsair/engine/RenderQueue;

    const-string v2, "waitingQueueIndex"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 770
    const-class v2, Lfr/testudo/spacecorsair/engine/RenderQueue;

    const-string v3, "queueSize"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 771
    sput-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->fIdx:Ljava/lang/reflect/Field;

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->fSize:Ljava/lang/reflect/Field;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->fA:Ljava/lang/reflect/Field;

    .line 773
    :cond_2e
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    .line 774
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->fSize:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    .line 775
    iget-object v2, v0, Lfr/testudo/spacecorsair/engine/RenderQueue;->objectQueue:[[Lfr/testudo/spacecorsair/display/RenderElement;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->fIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    aget-object v0, v2, v0

    .line 776
    :goto_42
    if-ge p0, v1, :cond_7d

    array-length v2, v0

    if-ge p0, v2, :cond_7d

    aget-object v2, v0, p0

    if-eqz v2, :cond_5b

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->fA:Ljava/lang/reflect/Field;

    aget-object v3, v0, p0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModHelion;->fA:Ljava/lang/reflect/Field;

    aget-object v5, v0, p0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    mul-float/2addr v4, p1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5b} :catch_5e

    :cond_5b
    add-int/lit8 p0, p0, 0x1

    goto :goto_42

    .line 777
    :catch_5e
    move-exception v0

    .line 778
    sget v1, Lfr/testudo/spacecorsair/mod/ModHelion;->fadeErr:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModHelion;->fadeErr:I

    if-nez v1, :cond_7d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fade error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    .line 780
    :cond_7d
    return-void
.end method

.method private static fast(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z
    .registers 4

    .prologue
    .line 588
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 589
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2f

    const/high16 v1, 0x3f000000    # 0.5f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2f

    const/4 v0, 0x1

    :goto_2e
    return v0

    :cond_2f
    const/4 v0, 0x0

    goto :goto_2e
.end method

.method static fired(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 369
    if-nez p0, :cond_3

    .line 385
    :cond_2
    :goto_2
    return-void

    .line 370
    :cond_3
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 371
    const/4 v0, 0x0

    move v1, v0

    :goto_9
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 372
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 373
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v3, :cond_1b

    .line 371
    :cond_17
    :goto_17
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_9

    .line 374
    :cond_1b
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 375
    if-eqz v0, :cond_17

    .line 376
    if-ne v0, v2, :cond_49

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v3, :cond_49

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v4, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_40

    const-string v0, "fire"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->brk(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    goto :goto_17

    .line 382
    :catch_3e
    move-exception v0

    goto :goto_2

    .line 376
    :cond_40
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v4, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->lastBreak:J

    goto :goto_17

    .line 377
    :cond_49
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_17

    .line 378
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 379
    if-eqz v0, :cond_17

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->lastFire:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->combatAt:J
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_63} :catch_3e

    goto :goto_17
.end method

.method static flightPct(I)F
    .registers 5

    .prologue
    .line 69
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->clampSt(I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helion.flight_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->FLIGHT:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static heardFrom(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;)V
    .registers 6

    .prologue
    .line 419
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;

    .line 420
    if-nez v0, :cond_f

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->lose(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;Z)V

    .line 422
    :goto_e
    return-void

    .line 421
    :cond_f
    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->x:F

    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->y:F

    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->arrived:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->searchMs()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->waitLeft:J

    goto :goto_e
.end method

.method static hidden(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 248
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    if-nez p0, :cond_d

    .line 252
    :cond_c
    :goto_c
    return v2

    .line 249
    :cond_d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 250
    if-eqz v0, :cond_c

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v3, :cond_c

    .line 251
    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-nez v0, :cond_21

    move v2, v1

    goto :goto_c

    .line 252
    :cond_21
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->npcSpotted(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_2a

    move v0, v1

    :goto_28
    move v2, v0

    goto :goto_c

    :cond_2a
    move v0, v2

    goto :goto_28
.end method

.method static hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 231
    if-eqz p1, :cond_c

    if-eqz p0, :cond_c

    :try_start_6
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 243
    :cond_c
    :goto_c
    return v0

    .line 232
    :cond_d
    instance-of v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_37

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p1, v2, :cond_37

    .line 233
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->meHidden()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 234
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eq v2, v1, :cond_35

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->spot()F

    move-result v3

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->spotted(FF)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_35
    move v0, v1

    goto :goto_c

    .line 236
    :cond_37
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 237
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModHelion;->guestHidden:Z

    if-eqz v2, :cond_c

    sget v2, Lfr/testudo/spacecorsair/mod/ModHelion;->guestKind:I

    if-eqz v2, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModHelion;->guestAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gtz v2, :cond_c

    .line 238
    sget v2, Lfr/testudo/spacecorsair/mod/ModHelion;->guestKind:I

    if-eq v2, v1, :cond_68

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->spot()F

    move-result v3

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->spotted(FF)Z
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_65} :catch_6a

    move-result v2

    if-nez v2, :cond_c

    :cond_68
    move v0, v1

    goto :goto_c

    .line 240
    :catch_6a
    move-exception v1

    goto :goto_c
.end method

.method static hitIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 12

    .prologue
    const/high16 v8, 0x3f800000    # 1.0f

    .line 342
    if-eqz p2, :cond_b

    if-eqz p0, :cond_b

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_c

    .line 362
    :cond_b
    :goto_b
    return p1

    .line 343
    :cond_c
    :try_start_c
    iget-object v2, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 344
    sget-object v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 346
    if-eqz v2, :cond_78

    if-ne v2, v4, :cond_78

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v3, :cond_78

    .line 347
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v6, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v6, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    .line 348
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_a7

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v2, :cond_a7

    .line 349
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModHelion;->dmgBonus(I)F

    move-result v2

    add-float/2addr v2, v8

    mul-float v3, p1, v2

    .line 350
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_4d

    invoke-static {p0, v4}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_4d

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v2, v0

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModHelion;->heardFrom(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;)V

    .line 356
    :cond_4d
    :goto_4d
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a5

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_a5

    .line 357
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 358
    if-eqz v2, :cond_a5

    iget-wide v4, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iput-wide v4, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->combatAt:J

    iget-boolean v4, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-eqz v4, :cond_a5

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v2, :cond_a5

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->bigDr()F

    move-result v2

    sub-float v2, v8, v2

    mul-float/2addr v2, v3

    :goto_76
    move p1, v2

    .line 360
    goto :goto_b

    .line 352
    :cond_78
    if-eqz v2, :cond_a7

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a7

    .line 353
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 354
    if-eqz v2, :cond_a7

    iget-wide v4, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iput-wide v4, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->combatAt:J

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-eqz v3, :cond_a7

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v3, :cond_a7

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$N;->stage:I

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModHelion;->dmgBonus(I)F
    :try_end_9d
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_9d} :catch_a2

    move-result v2

    add-float/2addr v2, v8

    mul-float v3, p1, v2

    goto :goto_4d

    .line 361
    :catch_a2
    move-exception v2

    goto/16 :goto_b

    :cond_a5
    move v2, v3

    goto :goto_76

    :cond_a7
    move v3, p1

    goto :goto_4d
.end method

.method private static hunted(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z
    .registers 7

    .prologue
    .line 556
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    .line 557
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_17

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedAt:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_17

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedWas:Z

    .line 559
    :goto_16
    return v0

    .line 558
    :cond_17
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedAt:J

    .line 559
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedScan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModHelion;->huntedWas:Z

    goto :goto_16
.end method

.method private static huntedScan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 563
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 564
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    monitor-enter v1

    :try_start_d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->target:Lfr/testudo/spacecorsair/business/Element;

    if-ne v0, p0, :cond_17

    monitor-exit v1

    move v3, v4

    .line 571
    :cond_29
    :goto_29
    return v3

    .line 564
    :cond_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_d .. :try_end_2b} :catchall_60

    .line 566
    :cond_2b
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v5, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v3

    .line 567
    :goto_34
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_29

    .line 568
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 569
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_63

    move-object v1, v0

    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, p0, :cond_63

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_63

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    const v1, 0x45228000    # 2600.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_63

    move v3, v4

    goto :goto_29

    .line 564
    :catchall_60
    move-exception v0

    :try_start_61
    monitor-exit v1
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw v0

    .line 567
    :cond_63
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_34
.end method

.method private static lan()V
    .registers 8

    .prologue
    .line 666
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v0

    if-nez v0, :cond_b

    .line 673
    :cond_a
    :goto_a
    return-void

    .line 667
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 668
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->meHidden()Z

    move-result v2

    .line 669
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    sget v4, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSentKind:I

    if-ne v3, v4, :cond_29

    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSentHidden:Z

    if-ne v2, v3, :cond_29

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSendAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x7d0

    cmp-long v3, v4, v6

    if-ltz v3, :cond_a

    .line 670
    :cond_29
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSendAt:J

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSentKind:I

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModHelion;->lanSentHidden:Z

    .line 671
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLan;->sendHelion(IZ)V

    goto :goto_a
.end method

.method static lanIn(IZ)V
    .registers 4

    .prologue
    .line 677
    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    :cond_6
    :goto_6
    sput p0, Lfr/testudo/spacecorsair/mod/ModHelion;->guestKind:I

    .line 678
    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModHelion;->guestHidden:Z

    .line 679
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->guestAt:J

    .line 680
    return-void

    .line 677
    :cond_11
    const/4 p0, 0x0

    goto :goto_6
.end method

.method private static log(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 936
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_22

    const-string v0, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helion "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    :cond_22
    return-void
.end method

.method private static logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 10

    .prologue
    const/4 v5, 0x0

    const/high16 v8, 0x42c80000    # 100.0f

    const/4 v2, 0x0

    .line 906
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 907
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModHelion;->logNext:J

    cmp-long v3, v0, v6

    if-gez v3, :cond_f

    .line 931
    :cond_e
    :goto_e
    return-void

    .line 908
    :cond_f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->tv()Ljava/lang/String;

    move-result-object v3

    .line 909
    if-eqz v3, :cond_e

    const-string v4, "log"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 910
    const-wide/16 v6, 0x3e8

    add-long/2addr v0, v6

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logNext:J

    .line 911
    if-nez p0, :cond_4d

    move v4, v5

    .line 913
    :goto_25
    if-eqz p0, :cond_68

    .line 914
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v1, v2

    move v3, v2

    .line 915
    :goto_31
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_69

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    instance-of v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v7, :cond_49

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    if-ne v0, p0, :cond_49

    add-int/lit8 v3, v3, 0x1

    :cond_49
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_31

    .line 911
    :cond_4d
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    move v4, v0

    goto :goto_25

    :cond_68
    move v3, v2

    .line 917
    :cond_69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "helion me kind="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hidden="

    .line 918
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->meHidden()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    .line 919
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    mul-float v1, v4, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    mul-float/2addr v1, v8

    .line 920
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hunting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " searching="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hull="

    .line 921
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_186

    move v0, v2

    :goto_116
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_18d

    move v0, v2

    :goto_123
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 922
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    monitor-enter v5

    .line 923
    :try_start_12a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_134
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 924
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 925
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 926
    const-string v3, " | npc "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v3, v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-eqz v3, :cond_194

    const-string v3, "big"

    :goto_158
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " veiled="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " hidden="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hidden(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " d="

    .line 927
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_197

    move v0, v2

    :goto_17f
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_134

    .line 929
    :catchall_183
    move-exception v0

    monitor-exit v5
    :try_end_185
    .catchall {:try_start_12a .. :try_end_185} :catchall_183

    throw v0

    .line 921
    :cond_186
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_116

    :cond_18d
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_123

    .line 926
    :cond_194
    :try_start_194
    const-string v3, "small"

    goto :goto_158

    .line 927
    :cond_197
    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_17f

    .line 929
    :cond_1a4
    monitor-exit v5
    :try_end_1a5
    .catchall {:try_start_194 .. :try_end_1a5} :catchall_183

    .line 930
    const-string v0, "CorsairMod"

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_e
.end method

.method private static lose(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;Z)V
    .registers 7

    .prologue
    .line 405
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;

    .line 406
    if-nez v0, :cond_62

    .line 407
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModHelion$S;-><init>()V

    .line 408
    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->x:F

    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->y:F

    .line 409
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->searchMs()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->waitLeft:J

    .line 410
    iput-object p1, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 411
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_62

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lost "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    .line 414
    :cond_62
    if-eqz p2, :cond_6b

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    if-ne v0, p1, :cond_6b

    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 415
    :cond_6b
    return-void
.end method

.method private static loseCivil(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)V
    .registers 3

    .prologue
    .line 426
    const/4 v0, 0x0

    :try_start_1
    iput-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 427
    sget-object v0, Lfr/testudo/spacecorsair/business/world/civil/CivilState;->ACTIVITY:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    iput-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    .line 428
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->onChaseStop()V

    .line 429
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "civil lost "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2e} :catch_2f

    .line 433
    :cond_2e
    :goto_2e
    return-void

    .line 430
    :catch_2f
    move-exception v0

    goto :goto_2e
.end method

.method static mark(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 3

    .prologue
    const/4 v1, -0x1

    .line 720
    if-nez p0, :cond_4

    .line 724
    :cond_3
    :goto_3
    return v1

    .line 721
    :cond_4
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v0, :cond_1a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->mark()I

    move-result v0

    :goto_18
    move v1, v0

    goto :goto_3

    :cond_1a
    move v0, v1

    goto :goto_18

    .line 722
    :cond_1c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 723
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 724
    if-eqz v0, :cond_3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->mark()I

    move-result v1

    goto :goto_3
.end method

.method static meHidden()Z
    .registers 1

    .prologue
    .line 185
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static npcKind(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 13

    .prologue
    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 209
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_1b

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_1b

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_1b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_1b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_1d

    :cond_1b
    move v2, v5

    .line 224
    :goto_1c
    return v2

    .line 210
    :cond_1d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 211
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->npcCache:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    .line 212
    if-eqz v2, :cond_39

    aget-wide v8, v2, v4

    sub-long v8, v6, v8

    const-wide/16 v10, 0xbb8

    cmp-long v8, v8, v10

    if-gez v8, :cond_39

    aget-wide v2, v2, v5

    long-to-int v2, v2

    goto :goto_1c

    .line 215
    :cond_39
    :try_start_39
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->testNpc:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 216
    if-eqz v2, :cond_59

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_46} :catch_7f

    move-result v2

    if-eqz v2, :cond_57

    move v2, v3

    .line 223
    :goto_4a
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModHelion;->npcCache:Ljava/util/Map;

    new-array v3, v3, [J

    int-to-long v10, v2

    aput-wide v10, v3, v5

    aput-wide v6, v3, v4

    invoke-interface {v8, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    :cond_57
    move v2, v4

    .line 216
    goto :goto_4a

    .line 217
    :cond_59
    :try_start_59
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_82

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_82

    const-string v2, "helion"

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_82

    .line 218
    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v2, v0

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_78} :catch_7f

    move-result v2

    if-gt v2, v4, :cond_7d

    move v2, v4

    goto :goto_4a

    :cond_7d
    move v2, v3

    goto :goto_4a

    .line 220
    :catch_7f
    move-exception v2

    move v2, v5

    .line 221
    goto :goto_4a

    :cond_82
    move v2, v5

    goto :goto_4a
.end method

.method private static npcSpotted(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 256
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->spot()F

    move-result v1

    .line 257
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 258
    if-eqz v2, :cond_1e

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v3, :cond_1e

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->spotted(FF)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 260
    :cond_1d
    :goto_1d
    return v0

    .line 259
    :cond_1e
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 260
    if-eqz v2, :cond_34

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_34

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->spotted(FF)Z

    move-result v1

    if-nez v1, :cond_1d

    :cond_34
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method private static npcs(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 18

    .prologue
    .line 596
    const/4 v1, 0x0

    .line 597
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v13, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 598
    const/4 v0, 0x0

    move v10, v0

    move v11, v1

    :goto_c
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_12f

    .line 599
    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 600
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_17c

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_17c

    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2d

    move v1, v11

    .line 598
    :goto_28
    add-int/lit8 v0, v10, 0x1

    move v10, v0

    move v11, v1

    goto :goto_c

    .line 601
    :cond_2d
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->npcKind(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    .line 602
    if-nez v2, :cond_42

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17c

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v11

    goto :goto_28

    .line 603
    :cond_42
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 604
    if-nez v1, :cond_17f

    .line 605
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModHelion$N;-><init>()V

    .line 606
    iget-wide v4, v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->armMs()J

    move-result-wide v6

    sub-long/2addr v4, v6

    iput-wide v4, v1, Lfr/testudo/spacecorsair/mod/ModHelion$N;->lastFire:J

    .line 607
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v12, v1

    .line 609
    :goto_60
    const/4 v1, 0x2

    if-ne v2, v1, :cond_f5

    const/4 v1, 0x1

    :goto_64
    iput-boolean v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    .line 610
    iget-wide v2, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    add-long v2, v2, p1

    iput-wide v2, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    .line 611
    iget v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->stage:I

    if-nez v1, :cond_7a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->clampSt(I)I

    move-result v1

    iput v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->stage:I

    .line 612
    :cond_7a
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 613
    if-eqz v0, :cond_f8

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_f8

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_8e

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_f8

    :cond_8e
    const/4 v0, 0x1

    .line 614
    :goto_8f
    iget-boolean v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-nez v1, :cond_fc

    .line 615
    if-eqz v0, :cond_fa

    iget-wide v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iget-wide v2, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->lastFire:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->armMs()J

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModHelion;->armed(JJJ)Z

    move-result v0

    if-eqz v0, :cond_fa

    const/4 v0, 0x1

    :goto_a4
    iput-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    .line 620
    :goto_a6
    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    iget-boolean v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->wasVeiled:Z

    if-eq v0, v1, :cond_ed

    .line 621
    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    iput-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->wasVeiled:Z

    .line 622
    iget-wide v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iput-wide v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleAt:J

    .line 623
    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-nez v0, :cond_127

    const/4 v0, 0x1

    :goto_b9
    iput-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleOut:Z

    .line 624
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_ed

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "npc "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-eqz v0, :cond_129

    const-string v0, "big"

    :goto_d2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v0, :cond_12c

    const-string v0, "veiled"

    :goto_e2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    .line 626
    :cond_ed
    iget-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v0, :cond_17c

    const/4 v11, 0x1

    move v1, v11

    goto/16 :goto_28

    .line 609
    :cond_f5
    const/4 v1, 0x0

    goto/16 :goto_64

    .line 613
    :cond_f8
    const/4 v0, 0x0

    goto :goto_8f

    .line 615
    :cond_fa
    const/4 v0, 0x0

    goto :goto_a4

    .line 617
    :cond_fc
    if-nez v0, :cond_109

    iget-wide v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iget-wide v2, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->combatAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gtz v0, :cond_123

    :cond_109
    const/4 v3, 0x1

    .line 618
    :goto_10a
    iget-object v1, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->ph:[I

    iget-object v2, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->left:[J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->cloakMs()J

    move-result-wide v6

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->shownMs()J

    move-result-wide v8

    move-wide/from16 v4, p1

    invoke-static/range {v1 .. v9}, Lfr/testudo/spacecorsair/mod/ModHelion;->cycle([I[JZJJJ)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_125

    const/4 v0, 0x1

    :goto_120
    iput-boolean v0, v12, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    goto :goto_a6

    .line 617
    :cond_123
    const/4 v3, 0x0

    goto :goto_10a

    .line 618
    :cond_125
    const/4 v0, 0x0

    goto :goto_120

    .line 623
    :cond_127
    const/4 v0, 0x0

    goto :goto_b9

    .line 624
    :cond_129
    const-string v0, "small"

    goto :goto_d2

    :cond_12c
    const-string v0, "visible"

    goto :goto_e2

    .line 628
    :cond_12f
    sput-boolean v11, Lfr/testudo/spacecorsair/mod/ModHelion;->npcVeiled:Z

    .line 629
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcSweepMs:J

    add-long v0, v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcSweepMs:J

    .line 630
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17b

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcSweepMs:J

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_17b

    .line 631
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->npcSweepMs:J

    .line 633
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    monitor-enter v1

    :try_start_14e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->NOKEYS:[Lfr/testudo/spacecorsair/business/Element;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfr/testudo/spacecorsair/business/Element;

    monitor-exit v1
    :try_end_15d
    .catchall {:try_start_14e .. :try_end_15d} :catchall_178

    .line 634
    array-length v2, v0

    const/4 v1, 0x0

    :goto_15f
    if-ge v1, v2, :cond_17b

    aget-object v3, v0, v1

    if-eqz v3, :cond_170

    iget-boolean v4, v3, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_170

    iget v4, v3, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_175

    :cond_170
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_175
    add-int/lit8 v1, v1, 0x1

    goto :goto_15f

    .line 633
    :catchall_178
    move-exception v0

    :try_start_179
    monitor-exit v1
    :try_end_17a
    .catchall {:try_start_179 .. :try_end_17a} :catchall_178

    throw v0

    .line 636
    :cond_17b
    return-void

    :cond_17c
    move v1, v11

    goto/16 :goto_28

    :cond_17f
    move-object v12, v1

    goto/16 :goto_60
.end method

.method static ownA()F
    .registers 4

    .prologue
    .line 66
    const-string v0, "helion.own_alpha"

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3d4ccccd    # 0.05f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static partnerA()F
    .registers 4

    .prologue
    .line 67
    const-string v0, "helion.partner_alpha"

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static partnerFactor(IZZFFFF)F
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 113
    if-eqz p0, :cond_7

    if-nez p1, :cond_8

    .line 116
    :cond_7
    :goto_7
    return v0

    .line 114
    :cond_8
    if-nez p2, :cond_11

    cmpl-float v1, p4, v1

    if-lez v1, :cond_7

    div-float v0, p5, p4

    goto :goto_7

    .line 115
    :cond_11
    const/4 v2, 0x2

    if-ne p0, v2, :cond_20

    invoke-static {p3, p6}, Lfr/testudo/spacecorsair/mod/ModHelion;->spotted(FF)Z

    move-result v2

    if-eqz v2, :cond_20

    cmpl-float v1, p4, v1

    if-lez v1, :cond_7

    div-float/2addr v0, p4

    goto :goto_7

    :cond_20
    move v0, v1

    .line 116
    goto :goto_7
.end method

.method public static passes(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 286
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModHelion;->anyVeil:Z

    if-nez v1, :cond_6

    .line 293
    :cond_5
    :goto_5
    return v0

    .line 288
    :cond_6
    :try_start_6
    instance-of v1, p1, Lfr/testudo/spacecorsair/business/world/Asteroid;

    if-eqz v1, :cond_f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->veiledShip(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    goto :goto_5

    .line 289
    :cond_f
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/world/Asteroid;

    if-eqz v1, :cond_5

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->veiledShip(Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_16} :catch_18

    move-result v0

    goto :goto_5

    .line 290
    :catch_18
    move-exception v1

    goto :goto_5
.end method

.method static peerAlpha(I)F
    .registers 9

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    .line 691
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfFrom:I

    if-lt p0, v0, :cond_16

    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->selfTo:I

    if-ge p0, v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-nez v0, :cond_18

    :cond_16
    move v0, v7

    .line 700
    :goto_17
    return v0

    .line 693
    :cond_18
    :try_start_18
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_22

    move v0, v7

    goto :goto_17

    .line 694
    :cond_22
    const v3, 0x4e6e6b28    # 1.0E9f

    .line 695
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->peerPos()[F

    move-result-object v0

    .line 696
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 697
    if-eqz v0, :cond_4b

    if-eqz v1, :cond_4b

    const/4 v2, 0x0

    aget v2, v0, v2

    iget-object v3, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v2, v3

    const/4 v3, 0x1

    aget v0, v0, v3

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v0, v1

    mul-float v1, v2, v2

    mul-float/2addr v0, v0

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v3, v0

    .line 698
    :cond_4b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v1, 0x1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->pvp()Z

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->ownA()F

    move-result v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->partnerA()F

    move-result v5

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->spot()F

    move-result v6

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModHelion;->partnerFactor(IZZFFFF)F
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_63} :catch_65

    move-result v0

    goto :goto_17

    .line 699
    :catch_65
    move-exception v0

    move v0, v7

    .line 700
    goto :goto_17
.end method

.method private static player(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    .line 503
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    .line 504
    iget-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    add-long/2addr v0, p1

    iput-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    .line 505
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->playerKind(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    .line 506
    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eq v0, v1, :cond_24

    iput v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v1, 0x0

    iput-boolean v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    iget-object v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    const/4 v1, 0x0

    iput v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    const/4 v1, 0x0

    iput v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->an:I

    .line 507
    :cond_24
    if-eqz v0, :cond_3f

    if-eqz p0, :cond_3f

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_3f

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_3f

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v1, :cond_3f

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v1, :cond_51

    .line 508
    :cond_3f
    iget-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_46

    const/4 v0, 0x0

    iput-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    .line 509
    :cond_46
    iget-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->lastBreak:J

    .line 510
    iget-object v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 549
    :cond_50
    :goto_50
    return-void

    .line 513
    :cond_51
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->playerStage()I

    move-result v1

    iput v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    .line 514
    :try_start_57
    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->uiState:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_68

    iget-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    const/4 v1, 0x1

    if-ne v0, v1, :cond_68

    const-string v1, "skill"

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->brk(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_68} :catch_201

    .line 515
    :cond_68
    :goto_68
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->beamActive:Z

    if-eqz v1, :cond_78

    iget-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    const/4 v1, 0x1

    if-ne v0, v1, :cond_78

    const-string v1, "beam"

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->brk(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    .line 516
    :cond_78
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v11, v2

    .line 517
    iget-object v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topFor:Ljava/lang/Object;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eq v1, v2, :cond_9e

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iput-object v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topFor:Ljava/lang/Object;

    const/4 v1, 0x0

    iput v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    .line 518
    :cond_9e
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-nez v1, :cond_aa

    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    cmpl-float v1, v11, v1

    if-lez v1, :cond_aa

    iput v11, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->topSeen:F

    .line 519
    :cond_aa
    const/4 v1, 0x1

    if-ne v0, v1, :cond_16a

    .line 520
    iget-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iget-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->lastBreak:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->armMs()J

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModHelion;->armed(JJJ)Z

    move-result v0

    .line 521
    if-eqz v0, :cond_eb

    iget-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-nez v0, :cond_eb

    .line 522
    const/4 v0, 0x1

    iput-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    .line 523
    const/4 v0, 0x0

    invoke-static {v10, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->ripple(Lfr/testudo/spacecorsair/mod/ModHelion$P;Z)V

    .line 524
    const-string v0, "shield_up"

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3fcccccd    # 1.6f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 525
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veil armed stage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    .line 527
    :cond_eb
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-nez v0, :cond_15e

    const/4 v0, 0x0

    :goto_f0
    iput v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    .line 528
    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_101

    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_105

    :cond_101
    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    iput v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    .line 529
    :cond_105
    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_11e

    iget-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iget-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsHitAt:J

    sub-long/2addr v0, v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->refillMs()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_11e

    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsMax:F

    iput v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    .line 530
    :cond_11e
    iget-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_143

    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_143

    .line 531
    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->speedBonus(I)F

    move-result v0

    long-to-float v1, p1

    mul-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    .line 532
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v2, v0

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 546
    :cond_143
    :goto_143
    invoke-static {v10, p0, v11, p1, p2}, Lfr/testudo/spacecorsair/mod/ModHelion;->afterSample(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;FJ)V

    .line 547
    invoke-static {v10, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModHelion;->trailSample(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 548
    iget-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_50

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->beamTarget:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->beamTarget:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hidden(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_50

    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->beamTarget:Lfr/testudo/spacecorsair/business/Element;

    goto/16 :goto_50

    .line 527
    :cond_15e
    iget v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->flightPct(I)F

    move-result v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v0, v1

    goto :goto_f0

    .line 535
    :cond_16a
    iget-wide v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iget-wide v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-lez v0, :cond_17b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hunted(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_1f0

    :cond_17b
    const/4 v3, 0x1

    .line 536
    :goto_17c
    iget-object v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    const/4 v1, 0x0

    aget v12, v0, v1

    .line 537
    iget-object v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    iget-object v2, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->left:[J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->cloakMs()J

    move-result-wide v6

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->shownMs()J

    move-result-wide v8

    move-wide v4, p1

    invoke-static/range {v1 .. v9}, Lfr/testudo/spacecorsair/mod/ModHelion;->cycle([I[JZJJJ)I

    move-result v3

    .line 538
    const/4 v0, 0x1

    if-ne v3, v0, :cond_1f2

    const/4 v0, 0x1

    .line 539
    :goto_196
    iget-boolean v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eq v0, v1, :cond_143

    .line 540
    iput-boolean v0, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    .line 541
    if-nez v0, :cond_1f4

    const/4 v1, 0x1

    :goto_19f
    invoke-static {v10, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->ripple(Lfr/testudo/spacecorsair/mod/ModHelion$P;Z)V

    .line 542
    if-eqz v0, :cond_1f6

    const-string v1, "shield_up"

    move-object v2, v1

    :goto_1a7
    const v4, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1fa

    const v1, 0x3fcccccd    # 1.6f

    :goto_1af
    const-wide/16 v6, 0x190

    invoke-static {v2, v4, v1, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 543
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cloak "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_1fe

    const-string v0, "on"

    :goto_1c3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    goto/16 :goto_143

    .line 535
    :cond_1f0
    const/4 v3, 0x0

    goto :goto_17c

    .line 538
    :cond_1f2
    const/4 v0, 0x0

    goto :goto_196

    .line 541
    :cond_1f4
    const/4 v1, 0x0

    goto :goto_19f

    .line 542
    :cond_1f6
    const-string v1, "shield_down"

    move-object v2, v1

    goto :goto_1a7

    :cond_1fa
    const v1, 0x3fa66666    # 1.3f

    goto :goto_1af

    .line 543
    :cond_1fe
    const-string v0, "off"

    goto :goto_1c3

    .line 514
    :catch_201
    move-exception v1

    goto/16 :goto_68
.end method

.method public static playerDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 10

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 317
    cmpg-float v0, p1, v4

    if-lez v0, :cond_e

    if-eqz p0, :cond_e

    :try_start_8
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-nez v0, :cond_f

    .line 334
    :cond_e
    :goto_e
    return p1

    .line 318
    :cond_f
    if-eqz p2, :cond_1f

    if-eq p2, p0, :cond_1f

    instance-of v0, p2, Lfr/testudo/spacecorsair/business/world/Mine;

    if-nez v0, :cond_1f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    .line 319
    :cond_1f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-ne v0, v5, :cond_70

    .line 320
    instance-of v0, p2, Lfr/testudo/spacecorsair/business/world/Mine;

    if-eqz v0, :cond_31

    const-string v0, "mine"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->brk(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    goto :goto_e

    .line 333
    :catch_2f
    move-exception v0

    goto :goto_e

    .line 321
    :cond_31
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_61

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->fast(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_61

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_61

    .line 322
    const/4 v0, 0x1

    new-array v1, v0, [F

    .line 323
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    invoke-static {p1, v0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->absorb(FF[F)F

    move-result v0

    .line 324
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    const/4 v3, 0x0

    aget v1, v1, v3

    iput v1, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    .line 325
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsHitAt:J

    move p1, v0

    .line 326
    goto :goto_e

    .line 328
    :cond_61
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsHitAt:J

    goto :goto_e

    .line 331
    :cond_70
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_e

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->bigDr()F
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_7b} :catch_2f

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr p1, v0

    goto :goto_e
.end method

.method static playerKind(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 11

    .prologue
    const/4 v1, 0x2

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 157
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 158
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v3, :cond_18

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0xc8

    cmp-long v3, v6, v8

    if-gez v3, :cond_18

    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I

    .line 169
    :goto_17
    return v0

    .line 159
    :cond_18
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedAt:J

    const/4 v3, 0x0

    sput v3, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I

    .line 160
    if-eqz p0, :cond_29

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v3, :cond_29

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v3, :cond_2b

    :cond_29
    move v0, v2

    goto :goto_17

    .line 161
    :cond_2b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->tv()Ljava/lang/String;

    move-result-object v3

    .line 162
    if-eqz v3, :cond_40

    const-string v4, "small"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_40

    const/4 v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I

    goto :goto_17

    .line 168
    :catch_3d
    move-exception v0

    move v0, v2

    .line 169
    goto :goto_17

    .line 163
    :cond_40
    if-eqz v3, :cond_4f

    const-string v4, "big"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4f

    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I

    move v0, v1

    goto :goto_17

    .line 164
    :cond_4f
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v3

    .line 165
    if-eqz v3, :cond_63

    const-string v4, "helion"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    :cond_63
    move v0, v2

    goto :goto_17

    .line 166
    :cond_65
    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    if-gt v3, v0, :cond_6e

    :goto_69
    sput v0, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I

    .line 167
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->cachedKind:I
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6d} :catch_3d

    goto :goto_17

    :cond_6e
    move v0, v1

    .line 166
    goto :goto_69
.end method

.method private static playerStage()I
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 175
    :try_start_1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->tv()Ljava/lang/String;

    move-result-object v2

    .line 176
    if-eqz v2, :cond_28

    move v0, v1

    :goto_8
    const/4 v3, 0x5

    if-gt v0, v3, :cond_28

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 179
    :goto_24
    return v0

    .line 176
    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 177
    :cond_28
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->clampSt(I)I
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_37} :catch_39

    move-result v0

    goto :goto_24

    .line 178
    :catch_39
    move-exception v0

    move v0, v1

    .line 179
    goto :goto_24
.end method

.method static pvp()Z
    .registers 1

    .prologue
    .line 683
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvp:Z

    if-nez v0, :cond_8

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvpRoom:Z

    if-eqz v0, :cond_a

    :cond_8
    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static pvpTrail(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 20

    .prologue
    .line 845
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->sizeOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v14

    .line 846
    const-string v2, "fx_helion_afterburner_strip"

    const-string v3, "fx_beam"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 847
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_b2

    .line 848
    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->thrustAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x96

    cmp-long v3, v4, v6

    if-gez v3, :cond_52

    const/4 v3, 0x1

    .line 849
    :goto_23
    if-eqz v3, :cond_3c

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->flickAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x9c4

    cmp-long v3, v4, v6

    if-ltz v3, :cond_3c

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->flickAt:J

    .line 850
    :cond_3c
    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->flickAt:J

    sub-long/2addr v4, v6

    .line 851
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-ltz v3, :cond_51

    const-wide/16 v6, 0x190

    cmp-long v3, v4, v6

    if-lez v3, :cond_54

    .line 866
    :cond_51
    :goto_51
    return-void

    .line 848
    :cond_52
    const/4 v3, 0x0

    goto :goto_23

    .line 852
    :cond_54
    const v3, 0x3f666666    # 0.9f

    const/high16 v6, 0x3f800000    # 1.0f

    long-to-float v4, v4

    const/high16 v5, 0x43c80000    # 400.0f

    div-float/2addr v4, v5

    sub-float v4, v6, v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f400000    # 0.75f

    const/high16 v5, 0x3e800000    # 0.25f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float v11, v3, v4

    .line 853
    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v5, 0x0

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v14

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModHelion;->ta:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 854
    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v5, 0x0

    const v6, 0x3f866666    # 1.05f

    mul-float/2addr v6, v14

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModHelion;->tb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 855
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->ta:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModHelion;->ta:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModHelion;->tb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModHelion;->tb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v14

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3f733333    # 0.95f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_51

    .line 858
    :cond_b2
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    array-length v15, v3

    .line 859
    const/4 v3, 0x1

    move v13, v3

    :goto_b9
    if-ge v13, v15, :cond_51

    .line 860
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    sub-int/2addr v3, v13

    rem-int/2addr v3, v15

    add-int/2addr v3, v15

    rem-int v4, v3, v15

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    sub-int/2addr v3, v13

    add-int/lit8 v3, v3, -0x1

    rem-int/2addr v3, v15

    add-int/2addr v3, v15

    rem-int v6, v3, v15

    .line 861
    move-object/from16 v0, p0

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tt:[J

    aget-wide v10, v3, v4

    sub-long/2addr v8, v10

    .line 862
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tt:[J

    aget-wide v10, v3, v6

    const-wide/16 v16, 0x0

    cmp-long v3, v10, v16

    if-eqz v3, :cond_51

    const-wide/16 v10, 0x3e8

    cmp-long v3, v8, v10

    if-gtz v3, :cond_51

    move-object/from16 v0, p0

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tt:[J

    aget-wide v16, v3, v6

    sub-long v10, v10, v16

    const-wide/16 v16, 0x3e8

    cmp-long v3, v10, v16

    if-gtz v3, :cond_51

    .line 863
    const v3, 0x3f333333    # 0.7f

    const/high16 v5, 0x3f800000    # 1.0f

    long-to-float v7, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v7, v8

    sub-float/2addr v5, v7

    mul-float v11, v3, v5

    .line 864
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    aget v3, v3, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ty:[F

    aget v4, v5, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ty:[F

    aget v6, v7, v6

    const v7, 0x3e3851ec    # 0.18f

    mul-float/2addr v7, v14

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3f733333    # 0.95f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 859
    add-int/lit8 v3, v13, 0x1

    move v13, v3

    goto :goto_b9
.end method

.method static refillMs()J
    .registers 5

    .prologue
    .line 61
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "helion.refill_s"

    const/high16 v2, 0x40400000    # 3.0f

    const/4 v3, 0x0

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static ripple(Lfr/testudo/spacecorsair/mod/ModHelion$P;Z)V
    .registers 4

    .prologue
    .line 585
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->rippleAt:J

    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->rippleOut:Z

    return-void
.end method

.method private static rippleAt(Lfr/testudo/spacecorsair/business/Element;JZ)V
    .registers 15

    .prologue
    const/4 v5, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 806
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_f

    const-wide/16 v0, 0x1f4

    cmp-long v0, p1, v0

    if-lez v0, :cond_10

    .line 812
    :cond_f
    :goto_f
    return-void

    .line 807
    :cond_10
    long-to-float v0, p1

    const/high16 v1, 0x43fa0000    # 500.0f

    div-float v1, v0, v1

    .line 808
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->sizeOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v6

    .line 809
    if-eqz p3, :cond_4d

    const v0, 0x3f4ccccd    # 0.8f

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    move v4, v0

    .line 810
    :goto_24
    if-eqz p3, :cond_57

    const v0, 0x3f59999a    # 0.85f

    sub-float v1, v8, v1

    mul-float/2addr v0, v1

    move v9, v0

    .line 811
    :goto_2d
    const-string v0, "fx_helion_ripple_ring"

    const-string v1, "fx_shock"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v3, v6, v4

    mul-float/2addr v4, v6

    const/high16 v6, 0x3f400000    # 0.75f

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_f

    .line 809
    :cond_4d
    const v0, 0x3ff33333    # 1.9f

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    move v4, v0

    goto :goto_24

    .line 810
    :cond_57
    const/high16 v0, 0x3e800000    # 0.25f

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v1

    sub-float v1, v8, v1

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    move v9, v0

    goto :goto_2d
.end method

.method static search(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;J)Z
    .registers 14

    .prologue
    const v9, 0x3f70a3d7    # 0.94f

    const/16 v8, 0x12c

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 437
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    move v0, v1

    .line 475
    :goto_11
    return v0

    .line 438
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;

    .line 439
    if-nez v0, :cond_1e

    move v0, v1

    goto :goto_11

    .line 441
    :cond_1e
    :try_start_1e
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v4, :cond_28

    iget v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    cmpg-float v4, v4, v3

    if-gtz v4, :cond_2f

    :cond_28
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    goto :goto_11

    .line 442
    :cond_2f
    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 443
    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v5, :cond_3c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    goto :goto_11

    .line 444
    :cond_3c
    if-eqz v4, :cond_83

    iget-boolean v5, v4, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v5, :cond_83

    invoke-static {p0, v4}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-nez v5, :cond_83

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, v4, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v5

    const v6, 0x45228000    # 2600.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_83

    .line 445
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    .line 447
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    if-ge v0, v8, :cond_81

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reacquired "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    :cond_81
    move v0, v1

    .line 448
    goto :goto_11

    .line 450
    :cond_83
    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->x:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->y:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v5, v6

    .line 451
    mul-float v6, v4, v4

    mul-float v7, v5, v5

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 452
    iget-boolean v7, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->arrived:Z

    if-nez v7, :cond_f9

    const/high16 v7, 0x435c0000    # 220.0f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_f9

    .line 453
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModHelion;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->x:F

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->y:F

    invoke-virtual {v6, v7, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 454
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p0, v0, p1, p2, v6}, Lfr/testudo/spacecorsair/mod/ModCcef;->steer(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/engine/Vector2;JF)V

    .line 455
    float-to-double v6, v5

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v0, v4

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v0, v4

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->norm(F)F

    move-result v0

    .line 456
    iget v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->spin:F

    sub-float/2addr v0, v4

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->norm(F)F

    move-result v4

    .line 457
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x40800000    # 4.0f

    cmpg-float v0, v0, v5

    if-gez v0, :cond_ec

    move v0, v3

    :goto_da
    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->spinSpeed:F

    .line 458
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x42c80000    # 100.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_f7

    move v0, v2

    :goto_e7
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->isPousee:Z

    move v0, v2

    .line 459
    goto/16 :goto_11

    .line 457
    :cond_ec
    cmpl-float v0, v4, v3

    if-lez v0, :cond_f3

    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxTurnFactor:F

    goto :goto_da

    :cond_f3
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxTurnFactor:F

    neg-float v0, v0

    goto :goto_da

    :cond_f7
    move v0, v1

    .line 458
    goto :goto_e7

    .line 461
    :cond_f9
    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->arrived:Z

    if-nez v3, :cond_122

    const/4 v3, 0x1

    iput-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->arrived:Z

    sget v3, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    if-ge v3, v8, :cond_122

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "searching "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    .line 462
    :cond_122
    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->waitLeft:J

    const-wide/16 v6, 0x0

    invoke-static {v6, v7, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    sub-long/2addr v4, v6

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->waitLeft:J

    .line 463
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v4, v9

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v5, v9

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 464
    iget v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxTurnFactor:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    iput v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->spinSpeed:F

    .line 465
    const/4 v3, 0x0

    iput-boolean v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->isPousee:Z

    .line 466
    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$S;->waitLeft:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_181

    .line 467
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    const/4 v0, 0x0

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->spinSpeed:F

    .line 469
    sget v0, Lfr/testudo/spacecorsair/mod/ModHelion;->logs:I

    if-ge v0, v8, :cond_17e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gave up "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (patrol)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V
    :try_end_17e
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_17e} :catch_184

    :cond_17e
    move v0, v1

    .line 470
    goto/16 :goto_11

    :cond_181
    move v0, v2

    .line 472
    goto/16 :goto_11

    .line 473
    :catch_184
    move-exception v0

    .line 474
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    .line 475
    goto/16 :goto_11
.end method

.method static searchMs()J
    .registers 5

    .prologue
    .line 60
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "helion.search_s"

    const/high16 v2, 0x40800000    # 4.0f

    const/4 v3, 0x0

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static searching(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 481
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->SEARCH:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method private static shimmer(Lfr/testudo/spacecorsair/business/Element;J)V
    .registers 20

    .prologue
    .line 797
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->sizeOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const v3, 0x3f8f5c29    # 1.12f

    mul-float v13, v2, v3

    .line 798
    const-string v2, "fx_helion_shimmer_edge"

    const-string v3, "fx_shock"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 799
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3d0f5c29    # 0.035f

    move-wide/from16 v0, p1

    long-to-double v6, v0

    const-wide v8, 0x4056800000000000L    # 90.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v4, v5

    add-float v14, v3, v4

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3d0f5c29    # 0.035f

    move-wide/from16 v0, p1

    long-to-double v6, v0

    const-wide v8, 0x405d400000000000L    # 117.0

    div-double/2addr v6, v8

    const-wide v8, 0x3ff4cccccccccccdL    # 1.3

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v4, v5

    add-float v15, v3, v4

    .line 800
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v5, v13, v14

    mul-float v6, v13, v15

    move-wide/from16 v0, p1

    long-to-float v7, v0

    const/high16 v8, 0x42700000    # 60.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const/high16 v8, 0x3f400000    # 0.75f

    const/high16 v9, 0x3f000000    # 0.5f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3ed70a3d    # 0.42f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 801
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v5, v13, v15

    const v6, 0x3f75c28f    # 0.96f

    mul-float/2addr v5, v6

    mul-float v6, v13, v14

    const v7, 0x3f75c28f    # 0.96f

    mul-float/2addr v6, v7

    move-wide/from16 v0, p1

    long-to-float v7, v0

    const/high16 v8, 0x42aa0000    # 85.0f

    div-float/2addr v7, v8

    neg-float v7, v7

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const v8, 0x3f666666    # 0.9f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3e4ccccd    # 0.2f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 802
    return-void
.end method

.method static shownMs()J
    .registers 5

    .prologue
    .line 63
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "helion.visible_s"

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static sizeOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 3

    .prologue
    .line 790
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 791
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v0

    .line 792
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_e

    :goto_d
    return v0

    :cond_e
    const/high16 v0, 0x42f00000    # 120.0f

    goto :goto_d
.end method

.method static skillText(Z)Ljava/lang/String;
    .registers 2

    .prologue
    .line 76
    if-eqz p0, :cond_9

    .line 77
    const-string v0, "<b>Helion cloak</b> (passive, timed): in combat 8 s cloaked, 6 s visible. Cloaked you can fire with +20 / 24 / 28 / 32 / 35% damage (by refit stage) and take 10% less damage; anyone within 500 units spots you and you can still be shot. Visible out of combat."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    :goto_8
    return-object v0

    .line 78
    :cond_9
    const-string v0, "<b>Helion veil</b> (passive): 1.5 s after your last shot, missile or skill you vanish. Enemies lose you, asteroids pass through, and you fly 5 / 10 / 15 / 20 / 25% faster with a flight shield of 10 / 15 / 20 / 25 / 30% of your shield above half speed (by refit stage). Firing or a mine breaks it. Only the CCEF sees through it."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method static skip(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 707
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    if-eqz p0, :cond_f

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_11

    :cond_f
    move v0, v1

    .line 714
    :goto_10
    return v0

    .line 709
    :cond_11
    :try_start_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hidden(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_19

    move v0, v1

    goto :goto_10

    .line 710
    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 711
    if-eqz v0, :cond_2d

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->clock:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleAt:J

    sub-long/2addr v2, v4

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleOut:Z

    invoke-static {p0, v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->rippleAt(Lfr/testudo/spacecorsair/business/Element;JZ)V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_2d} :catch_2f

    .line 712
    :cond_2d
    const/4 v0, 0x1

    goto :goto_10

    .line 713
    :catch_2f
    move-exception v0

    move v0, v1

    .line 714
    goto :goto_10
.end method

.method static speedBonus(I)F
    .registers 5

    .prologue
    .line 68
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->clampSt(I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helion.speed_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->SPEED:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static spot()F
    .registers 4

    .prologue
    .line 64
    const-string v0, "helion.spot"

    const/high16 v1, 0x43fa0000    # 500.0f

    const/4 v2, 0x0

    const v3, 0x459c4000    # 5000.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static spotted(FF)Z
    .registers 3

    .prologue
    .line 108
    cmpg-float v0, p0, p1

    if-gtz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static sweep(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 11

    .prologue
    const/4 v3, 0x1

    const/4 v0, 0x0

    .line 640
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 641
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->meHidden()Z

    move-result v1

    if-eqz v1, :cond_2a

    if-eqz p0, :cond_2a

    move v4, v3

    .line 642
    :goto_d
    if-eqz v5, :cond_2c

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModHelion;->guestHidden:Z

    if-eqz v1, :cond_2c

    sget v1, Lfr/testudo/spacecorsair/mod/ModHelion;->guestKind:I

    if-eqz v1, :cond_2c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModHelion;->guestAt:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x1388

    cmp-long v1, v6, v8

    if-gtz v1, :cond_2c

    move v1, v3

    .line 643
    :goto_25
    if-nez v4, :cond_2e

    if-nez v1, :cond_2e

    .line 657
    :cond_29
    return-void

    :cond_2a
    move v4, v0

    .line 641
    goto :goto_d

    :cond_2c
    move v1, v0

    .line 642
    goto :goto_25

    .line 644
    :cond_2e
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v1, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v0

    .line 645
    :goto_37
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_29

    .line 646
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 647
    if-eqz v0, :cond_4d

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_4d

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v1, :cond_51

    .line 645
    :cond_4d
    :goto_4d
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_37

    .line 648
    :cond_51
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_6c

    move-object v1, v0

    .line 649
    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 650
    if-eqz v1, :cond_4d

    if-eq v1, p0, :cond_60

    if-ne v1, v5, :cond_4d

    .line 651
    :cond_60
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v7

    if-eqz v7, :cond_4d

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->lose(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;Z)V

    goto :goto_4d

    .line 652
    :cond_6c
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v1, :cond_4d

    if-eqz v4, :cond_4d

    .line 653
    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    .line 654
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, p0, :cond_4d

    invoke-static {v0, p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hiddenFrom(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->loseCivil(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)V

    goto :goto_4d
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 8

    .prologue
    const v2, 0x3e99999a    # 0.3f

    .line 887
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->tv()Ljava/lang/String;

    move-result-object v3

    .line 888
    if-eqz v3, :cond_b

    if-nez p0, :cond_c

    .line 903
    :cond_b
    :goto_b
    return-void

    .line 889
    :cond_c
    const-string v0, "god"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_22

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v0, v2

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 890
    :cond_22
    const-string v0, "npc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 891
    const-string v0, "npcbig"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    .line 892
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v5, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 893
    const/4 v0, 0x0

    move v1, v0

    :goto_3a
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_b4

    .line 894
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 895
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_69

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_69

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v6, 0x0

    cmpg-float v2, v2, v6

    if-lez v2, :cond_69

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->testNpc:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_69

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_69

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 893
    :cond_69
    :goto_69
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3a

    .line 896
    :cond_6d
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const v6, 0x453b8000    # 3000.0f

    cmpl-float v2, v2, v6

    if-gtz v2, :cond_69

    .line 897
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->testNpc:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v2, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 898
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModHelion;->npcCache:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 899
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "test npc "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v4, :cond_b1

    const-string v2, "big "

    :goto_99
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    goto :goto_69

    :cond_b1
    const-string v2, "small "

    goto :goto_99

    .line 902
    :cond_b4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->testSeen:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    sput-object v3, Lfr/testudo/spacecorsair/mod/ModHelion;->testSeen:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "test switch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    goto/16 :goto_b
.end method

.method private static tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 783
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_9

    move-result-object v0

    if-eqz v0, :cond_7

    :goto_6
    return-object p0

    :cond_7
    move-object p0, p1

    goto :goto_6

    :catch_9
    move-exception v0

    move-object p0, p1

    goto :goto_6
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 10

    .prologue
    const-wide/16 v2, 0xfa

    const-wide/16 v4, 0x0

    const/4 v0, 0x1

    .line 489
    cmp-long v1, p1, v4

    if-gez v1, :cond_5d

    .line 490
    :goto_9
    cmp-long v1, v4, v2

    if-lez v1, :cond_5b

    .line 491
    :goto_d
    :try_start_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 492
    invoke-static {p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->player(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 493
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v1

    if-nez v1, :cond_1f

    invoke-static {p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModHelion;->npcs(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->sweep(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 494
    :cond_1f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModHelion;->lan()V

    .line 495
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-ne v1, v0, :cond_2e

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-nez v1, :cond_32

    :cond_2e
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModHelion;->npcVeiled:Z

    if-eqz v1, :cond_38

    :cond_32
    :goto_32
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModHelion;->anyVeil:Z

    .line 496
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_37} :catch_3a

    .line 500
    :cond_37
    :goto_37
    return-void

    .line 495
    :cond_38
    const/4 v0, 0x0

    goto :goto_32

    .line 497
    :catch_3a
    move-exception v0

    .line 498
    sget v1, Lfr/testudo/spacecorsair/mod/ModHelion;->errLogs:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModHelion;->errLogs:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_37

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tick error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModHelion;->log(Ljava/lang/String;)V

    goto :goto_37

    :cond_5b
    move-wide v2, v4

    goto :goto_d

    :cond_5d
    move-wide v4, p1

    goto :goto_9
.end method

.method private static trailSample(Lfr/testudo/spacecorsair/mod/ModHelion$P;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 8

    .prologue
    .line 835
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isPousee:Z

    if-nez v0, :cond_8

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-eqz v0, :cond_c

    :cond_8
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->thrustAt:J

    .line 836
    :cond_c
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-nez v0, :cond_16

    .line 839
    :cond_15
    :goto_15
    return-void

    .line 837
    :cond_16
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v2, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ty:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v2, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tt:[J

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->clock:J

    aput-wide v2, v0, v1

    .line 838
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ti:I

    goto :goto_15
.end method

.method private static tv()Ljava/lang/String;
    .registers 6

    .prologue
    .line 881
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 882
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModHelion;->tvAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_18

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModHelion;->tvAt:J

    const-string v0, "corsair_helion"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->tvCache:Ljava/lang/String;

    .line 883
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->tvCache:Ljava/lang/String;

    return-object v0
.end method

.method static untargetable(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 389
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->hidden(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    return v0
.end method

.method static veiledAny(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 298
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-eqz v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_1a

    move v0, v1

    .line 300
    :goto_19
    return v0

    :cond_1a
    move v0, v2

    .line 298
    goto :goto_19

    .line 299
    :cond_1c
    if-nez p0, :cond_27

    const/4 v0, 0x0

    .line 300
    :goto_1f
    if-eqz v0, :cond_30

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v0, :cond_30

    :goto_25
    move v0, v1

    goto :goto_19

    .line 299
    :cond_27
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    goto :goto_1f

    :cond_30
    move v1, v2

    .line 300
    goto :goto_25
.end method

.method private static veiledShip(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 304
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->kind:I

    if-ne v0, v1, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->ME:Lfr/testudo/spacecorsair/mod/ModHelion$P;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->veiled:Z

    if-eqz v0, :cond_1a

    move v0, v1

    .line 306
    :goto_19
    return v0

    :cond_1a
    move v0, v2

    .line 304
    goto :goto_19

    .line 305
    :cond_1c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModHelion;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;

    .line 306
    if-eqz v0, :cond_30

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->big:Z

    if-nez v3, :cond_30

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->veiled:Z

    if-eqz v0, :cond_30

    :goto_2e
    move v0, v1

    goto :goto_19

    :cond_30
    move v1, v2

    goto :goto_2e
.end method
