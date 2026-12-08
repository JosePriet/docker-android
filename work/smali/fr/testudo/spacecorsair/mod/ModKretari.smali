.class public final Lfr/testudo/spacecorsair/mod/ModKretari;
.super Ljava/lang/Object;
.source "ModKretari.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModKretari$St;
    }
.end annotation


# static fields
.field static final MAX_STACKS:I = 0x4

.field static final REGEN_PCT:F = 0.008f

.field static final STACK_CUT:F = 0.25f

.field static final STACK_MS:J = 0xbb8L

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static logNext:J

.field static final state:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModKretari$St;",
            ">;"
        }
    .end annotation
.end field

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 48
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModKretari;->state:Ljava/util/Map;

    .line 171
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModKretari;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addStack(Lfr/testudo/spacecorsair/mod/ModKretari$St;JIJ)I
    .registers 17

    .prologue
    const/4 v1, 0x0

    const/4 v3, -0x1

    .line 72
    move v0, v1

    move v2, v3

    move v4, v1

    move v5, v3

    .line 73
    :goto_6
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    array-length v1, v1

    if-ge v0, v1, :cond_2f

    .line 74
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v6, v1, v0

    cmp-long v1, v6, p1

    if-lez v1, :cond_28

    .line 75
    add-int/lit8 v4, v4, 0x1

    .line 76
    if-ltz v2, :cond_23

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v6, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v8, v1, v2

    cmp-long v1, v6, v8

    if-gez v1, :cond_41

    :cond_23
    move v1, v0

    .line 73
    :goto_24
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_6

    .line 77
    :cond_28
    if-gez v5, :cond_41

    if-ge v0, p3, :cond_41

    move v1, v2

    move v5, v0

    goto :goto_24

    .line 79
    :cond_2f
    if-ge v4, p3, :cond_33

    if-gez v5, :cond_3f

    :cond_33
    move v0, v2

    .line 80
    :goto_34
    if-gez v0, :cond_37

    .line 82
    :goto_36
    return v3

    .line 81
    :cond_37
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    add-long v2, p1, p4

    aput-wide v2, v1, v0

    move v3, v0

    .line 82
    goto :goto_36

    :cond_3f
    move v0, v5

    goto :goto_34

    :cond_41
    move v1, v2

    goto :goto_24
.end method

.method static draw(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;FJ)V
    .registers 26

    .prologue
    .line 213
    :try_start_0
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 257
    :cond_6
    :goto_6
    return-void

    .line 214
    :cond_7
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModKretari$St;

    move-result-object v17

    .line 215
    move-object/from16 v0, v17

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    move-object/from16 v0, v17

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModKretari;->stacks(Lfr/testudo/spacecorsair/mod/ModKretari$St;J)I

    move-result v16

    .line 216
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->stackCut()F

    move-result v2

    move/from16 v0, v16

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModKretari;->mult(IF)F

    move-result v15

    .line 217
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_e7

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_e7

    const/4 v2, 0x0

    cmpl-float v2, v15, v2

    if-lez v2, :cond_e7

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->regenPct()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_e7

    const/4 v2, 0x1

    .line 218
    :goto_43
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->spots(Lfr/testudo/spacecorsair/business/Element;)[F

    move-result-object v18

    .line 219
    if-eqz v2, :cond_196

    if-eqz v18, :cond_196

    .line 220
    const-string v2, "kt_vein"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_ea

    const/4 v2, 0x1

    move v14, v2

    .line 221
    :goto_55
    move-object/from16 v0, v18

    array-length v2, v0

    div-int/lit8 v2, v2, 0x2

    const/4 v3, 0x6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v19

    .line 222
    const/4 v2, 0x0

    move v13, v2

    :goto_61
    move/from16 v0, v19

    if-ge v13, v0, :cond_127

    .line 223
    move-wide/from16 v0, p2

    long-to-double v2, v0

    const-wide v4, 0x407a400000000000L    # 420.0

    div-double/2addr v2, v4

    int-to-double v4, v13

    const-wide v6, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 224
    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    add-float v11, v3, v2

    .line 225
    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v3, v11

    add-float v8, v2, v3

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v11

    sub-float v9, v2, v3

    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v11

    add-float v10, v2, v3

    .line 226
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    mul-int/lit8 v4, v13, 0x2

    aget v4, v18, v4

    mul-float v4, v4, p1

    mul-int/lit8 v5, v13, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v5, v18, v5

    mul-float v5, v5, p1

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 227
    if-eqz v14, :cond_ee

    const-string v2, "kt_vein"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3e23d70a    # 0.16f

    mul-float v5, v5, p1

    const v6, 0x3e23d70a    # 0.16f

    mul-float v6, v6, p1

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    mul-int/lit8 v12, v13, 0x35

    int-to-float v12, v12

    add-float/2addr v7, v12

    const/high16 v12, 0x3e800000    # 0.25f

    const v20, 0x3ee66666    # 0.45f

    mul-float v11, v11, v20

    add-float/2addr v11, v12

    mul-float/2addr v11, v15

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 222
    :goto_e2
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto/16 :goto_61

    .line 217
    :cond_e7
    const/4 v2, 0x0

    goto/16 :goto_43

    .line 220
    :cond_ea
    const/4 v2, 0x0

    move v14, v2

    goto/16 :goto_55

    .line 228
    :cond_ee
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3d8f5c29    # 0.07f

    mul-float v5, v5, p1

    const v6, 0x3f4ccccd    # 0.8f

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    const v6, 0x3d8f5c29    # 0.07f

    mul-float v6, v6, p1

    const v7, 0x3f4ccccd    # 0.8f

    const v12, 0x3ecccccd    # 0.4f

    mul-float/2addr v12, v11

    add-float/2addr v7, v12

    mul-float/2addr v6, v7

    const/4 v7, 0x0

    const v12, 0x3e4ccccd    # 0.2f

    const v20, 0x3eb33333    # 0.35f

    mul-float v11, v11, v20

    add-float/2addr v11, v12

    mul-float/2addr v11, v15

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_e2

    .line 254
    :catch_124
    move-exception v2

    goto/16 :goto_6

    .line 230
    :cond_127
    move-object/from16 v0, v17

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    move-object/from16 v0, v17

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->nextBloom:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_196

    .line 231
    move-object/from16 v0, v17

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    const-wide/16 v4, 0x2bc

    add-long/2addr v2, v4

    move-object/from16 v0, v17

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->nextBloom:J

    .line 232
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    move-object/from16 v0, v18

    array-length v4, v0

    div-int/lit8 v4, v4, 0x2

    int-to-double v4, v4

    mul-double/2addr v2, v4

    double-to-int v2, v2

    .line 233
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    mul-int/lit8 v5, v2, 0x2

    aget v5, v18, v5

    mul-float v5, v5, p1

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, v18, v2

    mul-float v2, v2, p1

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 234
    const-string v2, "fx_kretari_heal_bloom"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1bb

    const-string v2, "fx_kretari_heal_bloom"

    .line 235
    :goto_16f
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x44610000    # 900.0f

    const v8, 0x3cf5c28f    # 0.03f

    mul-float v8, v8, p1

    const v9, 0x3de147ae    # 0.11f

    mul-float v9, v9, p1

    const v10, 0x3ee66666    # 0.45f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f0ccccd    # 0.55f

    const v13, 0x3f333333    # 0.7f

    mul-float/2addr v13, v15

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 238
    :cond_196
    if-eqz v16, :cond_6

    .line 239
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->stackMs()J

    move-result-wide v18

    .line 240
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_19f
    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    array-length v2, v2

    move/from16 v0, v16

    if-ge v0, v2, :cond_6

    .line 241
    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v2, v2, v16

    move-object/from16 v0, v17

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    cmp-long v2, v2, v4

    if-gtz v2, :cond_1be

    .line 240
    :cond_1b6
    :goto_1b6
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_19f

    .line 234
    :cond_1bb
    const-string v2, "fx_glow"

    goto :goto_16f

    .line 242
    :cond_1be
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, v17

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v4, v3, v16

    move-object/from16 v0, v17

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    sub-long/2addr v4, v6

    long-to-float v3, v4

    move-wide/from16 v0, v18

    long-to-float v4, v0

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 243
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3ee66666    # 0.45f

    div-float v5, v2, v5

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 244
    const v3, 0x3f59999a    # 0.85f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2b8

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    const v3, 0x3e19999a    # 0.15f

    div-float/2addr v2, v3

    move v6, v2

    .line 245
    :goto_1ee
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    move-object/from16 v0, v17

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->px:[F

    aget v4, v4, v16

    mul-float v4, v4, p1

    move-object/from16 v0, v17

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->py:[F

    aget v5, v5, v16

    mul-float v5, v5, p1

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 246
    const v2, 0x3dcccccd    # 0.1f

    mul-float v5, p1, v2

    .line 247
    const-string v2, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    mul-int/lit8 v8, v16, 0x47

    int-to-float v8, v8

    add-float/2addr v7, v8

    const v8, 0x3df5c28f    # 0.12f

    const v9, 0x3dcccccd    # 0.1f

    const v10, 0x3db851ec    # 0.09f

    const v11, 0x3f666666    # 0.9f

    mul-float/2addr v6, v11

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f19999a    # 0.6f

    mul-float/2addr v12, v13

    sub-float/2addr v11, v12

    mul-float/2addr v11, v6

    const/4 v12, 0x0

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 248
    const/4 v2, 0x0

    cmpl-float v2, v13, v2

    if-lez v2, :cond_1b6

    .line 249
    const-string v2, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    mul-int/lit8 v7, v16, 0x47

    int-to-float v7, v7

    add-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f0ccccd    # 0.55f

    const v10, 0x3e4ccccd    # 0.2f

    const/4 v12, 0x1

    move v6, v5

    move v11, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 250
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3fb33333    # 1.4f

    mul-float v14, v5, v6

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3df5c28f    # 0.12f

    const v5, 0x3f19999a    # 0.6f

    mul-float v11, v5, v13

    const/4 v12, 0x1

    move v5, v14

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 251
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fc3333333333333L    # 0.15

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1b6

    const-string v2, "fx_fire"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModKretari;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43c80000    # 400.0f

    const/high16 v8, 0x41a00000    # 20.0f

    const/high16 v9, 0x428c0000    # 70.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f000000    # 0.5f

    const v12, 0x3e19999a    # 0.15f

    const v14, 0x3f4ccccd    # 0.8f

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_2b6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b6} :catch_124

    goto/16 :goto_1b6

    .line 244
    :cond_2b8
    const/high16 v2, 0x3f800000    # 1.0f

    move v6, v2

    goto/16 :goto_1ee
.end method

.method static factionFire(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 106
    if-ltz p0, :cond_8

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->FACTION_FAMILY:[I

    array-length v1, v1

    if-lt p0, v1, :cond_9

    .line 108
    :cond_8
    :goto_8
    return v0

    .line 107
    :cond_9
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->FACTION_FAMILY:[I

    aget v1, v1, p0

    .line 108
    const/16 v2, 0x8

    if-eq v1, v2, :cond_14

    const/4 v2, 0x2

    if-ne v1, v2, :cond_8

    :cond_14
    const/4 v0, 0x1

    goto :goto_8
.end method

.method static fire(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 114
    if-nez p0, :cond_5

    .line 125
    :goto_4
    return v2

    .line 115
    :cond_5
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-nez v0, :cond_f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_f
    move v2, v1

    goto :goto_4

    .line 116
    :cond_11
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 117
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v3, :cond_28

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v0

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModKretari;->fireKind(ZZII)Z

    move-result v2

    goto :goto_4

    .line 118
    :cond_28
    if-eqz v0, :cond_62

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->isAlly(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_62

    .line 120
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v3

    .line 121
    if-eqz v3, :cond_59

    iget-object v4, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v4, :cond_59

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionData;->KEYS:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 123
    :goto_48
    if-ltz v0, :cond_62

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModKretari;->factionFire(I)Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_60

    move v0, v1

    :goto_57
    move v2, v0

    goto :goto_4

    .line 122
    :cond_59
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v0

    aget v0, v0, v2

    goto :goto_48

    :cond_60
    move v0, v2

    .line 123
    goto :goto_57

    .line 125
    :cond_62
    const/4 v0, -0x1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModKretari;->fireKind(ZZII)Z

    move-result v2

    goto :goto_4
.end method

.method static fireKind(ZZII)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 98
    if-nez p0, :cond_6

    if-eqz p1, :cond_7

    .line 100
    :cond_6
    :goto_6
    return v0

    .line 99
    :cond_7
    if-ltz p2, :cond_f

    if-ltz p3, :cond_f

    if-eqz p2, :cond_6

    move v0, v1

    goto :goto_6

    .line 100
    :cond_f
    const/4 v2, 0x2

    if-eq p3, v2, :cond_15

    const/4 v2, 0x3

    if-ne p3, v2, :cond_16

    :cond_15
    move v1, v0

    :cond_16
    move v0, v1

    goto :goto_6
.end method

.method static isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 52
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    .line 53
    if-eqz v0, :cond_1c

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v1, :cond_1c

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v1, :cond_1c

    const-string v1, "kretari"

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method static maxStacks()I
    .registers 4

    .prologue
    .line 34
    const-string v0, "kretari.max_stacks"

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/16 v3, 0x8

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    return v0
.end method

.method static mult(IF)F
    .registers 5

    .prologue
    .line 87
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float v2, p0

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static onHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;F)V
    .registers 6

    .prologue
    .line 133
    if-eqz p1, :cond_8

    :try_start_2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 142
    :cond_8
    :goto_8
    return-void

    .line 134
    :cond_9
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModKretari;->fire(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2b

    const/4 v0, 0x1

    .line 135
    :goto_15
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModKretari$St;

    move-result-object v1

    .line 136
    if-eqz v0, :cond_2d

    iget v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->fireHits:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->fireHits:I

    .line 138
    :goto_21
    if-eqz v0, :cond_8

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModKretari;->scorch(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;)V

    goto :goto_8

    .line 139
    :catch_29
    move-exception v0

    goto :goto_8

    .line 134
    :cond_2b
    const/4 v0, 0x0

    goto :goto_15

    .line 137
    :cond_2d
    iget v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->otherHits:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->otherHits:I
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_33} :catch_29

    goto :goto_21
.end method

.method static regen(FFFJ)F
    .registers 8

    .prologue
    .line 92
    mul-float v0, p0, p1

    mul-float/2addr v0, p2

    long-to-float v1, p3

    mul-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    return v0
.end method

.method static regenPct()F
    .registers 4

    .prologue
    .line 33
    const-string v0, "kretari.regen_pct"

    const v1, 0x3c03126f    # 0.008f

    const/4 v2, 0x0

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static scorch(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 12

    .prologue
    const v7, 0x44bb8000    # 1500.0f

    const v6, 0x3ea3d70a    # 0.32f

    .line 147
    :try_start_6
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 169
    :cond_c
    :goto_c
    return-void

    .line 148
    :cond_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModKretari$St;

    move-result-object v0

    .line 149
    iget-wide v1, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->maxStacks()I

    move-result v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->stackMs()J

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModKretari;->addStack(Lfr/testudo/spacecorsair/mod/ModKretari$St;JIJ)I

    move-result v3

    .line 150
    if-ltz v3, :cond_c

    .line 152
    if-eqz p1, :cond_6d

    .line 153
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModKretari;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v2, v4

    iget v4, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v4, v5

    invoke-virtual {v1, v2, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-virtual {v1, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 154
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModKretari;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float v2, v1, v7

    .line 155
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModKretari;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float/2addr v1, v7

    .line 156
    mul-float v4, v2, v2

    mul-float v5, v1, v1

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 157
    cmpl-float v5, v4, v6

    if-lez v5, :cond_62

    div-float v5, v6, v4

    mul-float/2addr v2, v5

    div-float v4, v6, v4

    mul-float/2addr v1, v4

    .line 164
    :cond_62
    :goto_62
    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->px:[F

    aput v2, v4, v3

    .line 165
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->py:[F

    aput v1, v0, v3

    goto :goto_c

    .line 166
    :catch_6b
    move-exception v0

    goto :goto_c

    .line 159
    :cond_6d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->spots(Lfr/testudo/spacecorsair/business/Element;)[F

    move-result-object v4

    .line 160
    if-nez v4, :cond_8d

    const/4 v1, 0x0

    .line 161
    :goto_74
    if-nez v4, :cond_98

    const v2, -0x41b33333    # -0.2f

    const v5, 0x3e4ccccd    # 0.2f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    .line 162
    :goto_80
    if-nez v4, :cond_9d

    const v1, -0x41b33333    # -0.2f

    const v4, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v1

    goto :goto_62

    .line 160
    :cond_8d
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    array-length v1, v4

    div-int/lit8 v1, v1, 0x2

    int-to-double v8, v1

    mul-double/2addr v6, v8

    double-to-int v1, v6

    goto :goto_74

    .line 161
    :cond_98
    mul-int/lit8 v2, v1, 0x2

    aget v2, v4, v2

    goto :goto_80

    .line 162
    :cond_9d
    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    aget v1, v4, v1
    :try_end_a3
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_a3} :catch_6b

    goto :goto_62
.end method

.method private static spots(Lfr/testudo/spacecorsair/business/Element;)[F
    .registers 4

    .prologue
    .line 206
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    .line 207
    if-eqz v0, :cond_11

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->data:I

    if-ltz v1, :cond_11

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->data:I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->DMG:[[F

    array-length v2, v2

    if-lt v1, v2, :cond_13

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return-object v0

    :cond_13
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFxData;->DMG:[[F

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->data:I

    aget-object v0, v1, v0

    goto :goto_12
.end method

.method private static st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModKretari$St;
    .registers 3

    .prologue
    .line 57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModKretari;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;

    .line 58
    if-nez v0, :cond_14

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModKretari$St;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModKretari$St;-><init>()V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModKretari;->state:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    :cond_14
    return-object v0
.end method

.method static stackCut()F
    .registers 4

    .prologue
    .line 36
    const-string v0, "kretari.stack_cut"

    const/high16 v1, 0x3e800000    # 0.25f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static stackMs()J
    .registers 5

    .prologue
    .line 35
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "kretari.stack_s"

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static stacks(Lfr/testudo/spacecorsair/mod/ModKretari$St;J)I
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 65
    move v0, v1

    move v2, v1

    .line 66
    :goto_3
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    array-length v1, v1

    if-ge v0, v1, :cond_16

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    aget-wide v4, v1, v0

    cmp-long v1, v4, p1

    if-lez v1, :cond_17

    add-int/lit8 v1, v2, 0x1

    :goto_12
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_3

    .line 67
    :cond_16
    return v2

    :cond_17
    move v1, v2

    goto :goto_12
.end method

.method static tick(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;J)V
    .registers 14

    .prologue
    const/4 v10, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    .line 176
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 203
    :cond_10
    :goto_10
    return-void

    .line 177
    :cond_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModKretari$St;

    move-result-object v1

    .line 178
    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    add-long/2addr v2, p1

    iput-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    .line 179
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v0, :cond_10

    iget v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    cmpg-float v0, v0, v8

    if-lez v0, :cond_10

    iget v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    cmpg-float v0, v0, v8

    if-lez v0, :cond_10

    .line 180
    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModKretari;->stacks(Lfr/testudo/spacecorsair/mod/ModKretari$St;J)I

    move-result v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->stackCut()F

    move-result v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModKretari;->mult(IF)F

    move-result v2

    .line 181
    iget v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_7b

    cmpl-float v0, v2, v8

    if-lez v0, :cond_7b

    .line 182
    iget v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    sub-float/2addr v0, v3

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModKretari;->regenPct()F

    move-result v4

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->regenMult(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v5

    mul-float/2addr v4, v5

    invoke-static {v3, v4, v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModKretari;->regen(FFFJ)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 183
    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    add-float/2addr v3, v0

    iput v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    .line 184
    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->healAcc:F

    add-float/2addr v0, v3

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->healAcc:F

    .line 185
    const/high16 v0, 0x42c80000    # 100.0f

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    mul-float/2addr v0, v3

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    div-float/2addr v0, v3

    iput v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeInPourc:F

    .line 186
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeInPourc:F

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->setValue(F)V

    .line 188
    :cond_7b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 189
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModKretari;->logNext:J

    cmp-long v0, v4, v6

    if-ltz v0, :cond_147

    const-string v0, "corsair_kregen"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    :goto_8b
    if-eqz v0, :cond_10

    .line 191
    const-wide/16 v6, 0x3e8

    add-long/2addr v4, v6

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModKretari;->logNext:J

    .line 192
    sget-object v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v3, v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 193
    if-eqz v3, :cond_ab

    const-string v4, "god"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_ab

    const/4 v4, 0x1

    iput-boolean v4, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;->invincible:Z

    iget v4, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v4, v4, v9

    if-gez v4, :cond_ab

    iput v9, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 194
    :cond_ab
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    .line 195
    if-eqz v3, :cond_cf

    if-eqz v4, :cond_cf

    const-string v5, "near"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_cf

    iget-object v0, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    const/high16 v3, 0x447a0000    # 1000.0f

    invoke-virtual {v0, v8, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 196
    :cond_cf
    const-string v0, "CorsairMod"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "kregen life="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " stacks="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->clock:J

    .line 197
    invoke-static {v1, v4, v5}, Lfr/testudo/spacecorsair/mod/ModKretari;->stacks(Lfr/testudo/spacecorsair/mod/ModKretari$St;J)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mult="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " healed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->healAcc:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " fireHits="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->fireHits:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " otherHits="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->otherHits:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 196
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iput v8, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->healAcc:F

    .line 200
    iput v10, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->fireHits:I

    .line 201
    iput v10, v1, Lfr/testudo/spacecorsair/mod/ModKretari$St;->otherHits:I

    goto/16 :goto_10

    .line 189
    :cond_147
    const/4 v0, 0x0

    goto/16 :goto_8b
.end method
