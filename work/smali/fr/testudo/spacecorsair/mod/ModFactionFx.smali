.class public final Lfr/testudo/spacecorsair/mod/ModFactionFx;
.super Ljava/lang/Object;
.source "ModFactionFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModFactionFx$S;
    }
.end annotation


# static fields
.field static final CCEF:I = 0x9

.field private static final GLOW:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final HELION:I = 0x4

.field static final IRONCLAD:I = 0x5

.field private static final KEYS:[Ljava/lang/String;

.field static final KRETARI:I = 0x3

.field static final NONE:I = 0x0

.field static final POLICE:I = 0x8

.field static final PULL_RANGE:F = 4.0f

.field static final REAVER:I = 0x2

.field static final SPARTAN:I = 0x1

.field private static final ST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModFactionFx$S;",
            ">;"
        }
    .end annotation
.end field

.field static final VARN:I = 0x7

.field static final WARDEN:I = 0x6

.field private static final hv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tv2:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 45
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ""

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "spartan"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "reaver"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "kretari"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "helion"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "ironclad"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "warden"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "varn"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->KEYS:[Ljava/lang/String;

    .line 68
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    .line 69
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 103
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->hv:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 186
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->GLOW:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static band(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Texture;FFFFFFF)V
    .registers 24

    .prologue
    .line 196
    const/4 v0, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p4, v1

    sub-float v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p4, v1

    add-float v1, v1, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 197
    if-eqz p1, :cond_29

    sub-float v0, v14, v12

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_29

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p8, v0

    if-gtz v0, :cond_2a

    .line 200
    :cond_29
    :goto_29
    return-void

    .line 198
    :cond_2a
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v2, 0x0

    add-float v3, v12, v14

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    mul-float v3, v3, p2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 199
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v0, v14, v12

    mul-float v4, p2, v0

    iget v5, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    move/from16 v3, p2

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_29
.end method

.method static chase(JJFF)F
    .registers 10

    .prologue
    .line 204
    rem-long v0, p0, p2

    long-to-float v0, v0

    long-to-float v1, p2

    div-float/2addr v0, v1

    add-float/2addr v0, p5

    const/high16 v1, 0x3f800000    # 1.0f

    rem-float/2addr v0, v1

    .line 205
    cmpl-float v1, v0, p4

    if-lez v1, :cond_10

    const/high16 v0, -0x40800000    # -1.0f

    .line 206
    :goto_f
    return v0

    :cond_10
    const v1, -0x42333333    # -0.1f

    const v2, 0x3f99999a    # 1.2f

    div-float/2addr v0, p4

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_f
.end method

.method static drain(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 7

    .prologue
    .line 132
    if-nez p0, :cond_6

    const/4 v0, 0x0

    .line 133
    :goto_3
    if-nez v0, :cond_f

    .line 140
    :goto_5
    return-void

    .line 132
    :cond_6
    :try_start_6
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    goto :goto_3

    .line 134
    :cond_f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->now()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->drainAt:J

    .line 135
    iput p1, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dx:F

    .line 136
    iput p2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dy:F
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_19} :catch_1a

    goto :goto_5

    .line 137
    :catch_1a
    move-exception v0

    goto :goto_5
.end method

.method private static facet(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;[FIJF)V
    .registers 21

    .prologue
    .line 366
    const-wide/16 v2, 0x0

    cmp-long v2, p4, v2

    if-ltz v2, :cond_c

    const-wide/16 v2, 0x12c

    cmp-long v2, p4, v2

    if-ltz v2, :cond_d

    .line 371
    :cond_c
    :goto_c
    return-void

    .line 367
    :cond_d
    move-wide/from16 v0, p4

    long-to-float v2, v0

    const/high16 v3, 0x43960000    # 300.0f

    div-float/2addr v2, v3

    const v3, 0x3e99999a    # 0.3f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_6b

    const v3, 0x3e99999a    # 0.3f

    div-float/2addr v2, v3

    move v6, v2

    .line 368
    :goto_1f
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v4, p3, 0x2

    aget v4, p2, v4

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    mul-float/2addr v4, v5

    mul-int/lit8 v5, p3, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v5, p2, v5

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v5, v7

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v7

    mul-float/2addr v5, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 369
    const/high16 v2, 0x41900000    # 18.0f

    const v3, 0x3d8f5c29    # 0.07f

    mul-float v3, v3, p6

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 370
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x42340000    # 45.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f666666    # 0.9f

    const v10, 0x3f0ccccd    # 0.55f

    const v11, 0x3f59999a    # 0.85f

    mul-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_c

    .line 367
    :cond_6b
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    const v3, 0x3f333333    # 0.7f

    div-float/2addr v2, v3

    move v6, v2

    goto :goto_1f
.end method

.method private static faction(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;J)I
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 82
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    if-ltz v1, :cond_12

    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facAt:J

    sub-long v2, p2, v2

    const-wide/16 v4, 0xbb8

    cmp-long v1, v2, v4

    if-gez v1, :cond_12

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    .line 94
    :goto_11
    return v0

    .line 85
    :cond_12
    :try_start_12
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_1e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_1b} :catch_48

    move-result v1

    if-eqz v1, :cond_23

    .line 92
    :cond_1e
    :goto_1e
    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    .line 93
    iput-wide p2, p1, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facAt:J

    goto :goto_11

    .line 86
    :cond_23
    :try_start_23
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const/16 v0, 0x9

    goto :goto_1e

    .line 87
    :cond_2c
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_3f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->isPoliceTitan(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    :cond_3c
    const/16 v0, 0x8

    goto :goto_1e

    .line 88
    :cond_3f
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->idOf(Ljava/lang/String;)I
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_46} :catch_48

    move-result v0

    goto :goto_1e

    .line 89
    :catch_48
    move-exception v1

    goto :goto_1e
.end method

.method static fired(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 122
    if-nez p0, :cond_c

    const/4 v0, 0x0

    .line 123
    :goto_3
    if-eqz v0, :cond_b

    :try_start_5
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->now()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->firedAt:J

    .line 127
    :cond_b
    :goto_b
    return-void

    .line 122
    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_3

    .line 124
    :catch_15
    move-exception v0

    goto :goto_b
.end method

.method private static glow(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 189
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 190
    if-nez v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_glow_l"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFactionFx;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    :cond_22
    return-object v0
.end method

.method private static helion(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V
    .registers 26

    .prologue
    .line 338
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModScars;->anchors(Lfr/testudo/spacecorsair/display/Texture;)[F

    move-result-object v6

    .line 339
    if-eqz v6, :cond_7e

    array-length v4, v6

    const/4 v5, 0x4

    if-lt v4, v5, :cond_7e

    .line 340
    array-length v4, v6

    div-int/lit8 v4, v4, 0x2

    .line 341
    move-object/from16 v0, p2

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextFacet:J

    cmp-long v5, p5, v8

    if-ltz v5, :cond_54

    .line 342
    const-wide/16 v8, 0x960

    add-long v8, v8, p5

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide v12, 0x4092c00000000000L    # 1200.0

    mul-double/2addr v10, v12

    double-to-long v10, v10

    add-long/2addr v8, v10

    move-object/from16 v0, p2

    iput-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextFacet:J

    .line 343
    move-wide/from16 v0, p5

    move-object/from16 v2, p2

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetAt:J

    .line 344
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    int-to-double v10, v4

    mul-double/2addr v8, v10

    double-to-int v5, v8

    move-object/from16 v0, p2

    iput v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetA:I

    .line 345
    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetA:I

    add-int/lit8 v5, v5, 0x1

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    add-int/lit8 v7, v4, -0x1

    int-to-double v10, v7

    mul-double/2addr v8, v10

    double-to-int v7, v8

    add-int/2addr v5, v7

    rem-int v4, v5, v4

    move-object/from16 v0, p2

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetB:I

    .line 347
    :cond_54
    move-object/from16 v0, p2

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetA:I

    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetAt:J

    sub-long v8, p5, v4

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v10, p3

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->facet(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;[FIJF)V

    .line 348
    move-object/from16 v0, p2

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetB:I

    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetAt:J

    sub-long v4, p5, v4

    const-wide/16 v8, 0x17c

    sub-long v8, v4, v8

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v10, p3

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->facet(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;[FIJF)V

    .line 350
    :cond_7e
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-nez v4, :cond_85

    .line 363
    :cond_84
    :goto_84
    return-void

    .line 351
    :cond_85
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->veiledAny(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    .line 352
    if-nez v4, :cond_9d

    move-object/from16 v0, p2

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->veiled:Z

    if-eqz v5, :cond_9d

    move-object/from16 v0, p2

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->seen:Z

    if-eqz v5, :cond_9d

    move-wide/from16 v0, p5

    move-object/from16 v2, p2

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->unveilAt:J

    .line 353
    :cond_9d
    move-object/from16 v0, p2

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->veiled:Z

    .line 354
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->unveilAt:J

    sub-long v4, p5, v4

    .line 355
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_84

    const-wide/16 v6, 0x1c2

    cmp-long v6, v4, v6

    if-gez v6, :cond_84

    .line 356
    long-to-float v4, v4

    const/high16 v5, 0x43e10000    # 450.0f

    div-float v15, v4, v5

    const v4, -0x40f33333    # -0.55f

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, v15

    add-float/2addr v4, v5

    mul-float v4, v4, p3

    .line 357
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move/from16 v0, p3

    neg-float v7, v0

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v5, v6, v7, v4, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 358
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v7, v7, p3

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v5, v6, v7, v4, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 359
    const-string v4, "fx_beam"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, 0x40a00000    # 5.0f

    const v10, 0x3ccccccd    # 0.025f

    mul-float v10, v10, p3

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3ecccccd    # 0.4f

    const v13, 0x3f59999a    # 0.85f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v16, v16, v15

    sub-float v14, v14, v16

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 360
    if-nez p4, :cond_151

    const/4 v4, 0x0

    .line 361
    :goto_11e
    if-eqz v4, :cond_84

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f733333    # 0.95f

    const v12, 0x3f333333    # 0.7f

    const v7, 0x3f666666    # 0.9f

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v15

    mul-float v13, v7, v8

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    move/from16 v7, p3

    move/from16 v8, p3

    invoke-static/range {v4 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto/16 :goto_84

    .line 360
    :cond_151
    invoke-static/range {p4 .. p4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    goto :goto_11e
.end method

.method static hit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 7

    .prologue
    .line 107
    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    :try_start_4
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_d

    .line 117
    :cond_c
    :goto_c
    return-void

    .line 108
    :cond_d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    .line 109
    if-eqz v0, :cond_c

    .line 110
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->now()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    .line 111
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFactionFx;->hv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v2, v3

    iget-object v3, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    neg-double v2, v2

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 112
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFactionFx;->hv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    .line 113
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFactionFx;->hv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4c} :catch_4d

    goto :goto_c

    .line 114
    :catch_4d
    move-exception v0

    goto :goto_c
.end method

.method private static hullFlash(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFF)V
    .registers 22

    .prologue
    .line 210
    move-object/from16 v0, p1

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 211
    if-eqz v1, :cond_11

    iget v2, v1, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v2, :cond_11

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, p5, v2

    if-gtz v2, :cond_12

    .line 214
    :cond_11
    :goto_11
    return-void

    .line 212
    :cond_12
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 213
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v4

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    move/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    invoke-static/range {v1 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_11
.end method

.method static idOf(Ljava/lang/String;)I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 49
    if-nez p0, :cond_5

    move v0, v1

    .line 51
    :cond_4
    :goto_4
    return v0

    .line 50
    :cond_5
    const/4 v0, 0x1

    :goto_6
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFactionFx;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_18

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFactionFx;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_18
    move v0, v1

    .line 51
    goto :goto_4
.end method

.method private static ironclad(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V
    .registers 28

    .prologue
    .line 375
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v4, p4, v4

    .line 376
    move-object/from16 v0, p2

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    move-object/from16 v0, p2

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->spallAt:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_190

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_190

    const-wide/16 v6, 0xc8

    cmp-long v4, v4, v6

    if-gez v4, :cond_190

    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->spallAt:J

    sub-long v4, p4, v4

    const-wide/16 v6, 0xfa

    cmp-long v4, v4, v6

    if-lez v4, :cond_190

    .line 377
    move-wide/from16 v0, p4

    move-object/from16 v2, p2

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->spallAt:J

    .line 378
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p2

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    move-object/from16 v0, p2

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 379
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42f00000    # 120.0f

    const v10, 0x3d75c28f    # 0.06f

    mul-float v10, v10, p3

    const v11, 0x3e0f5c29    # 0.14f

    mul-float v11, v11, p3

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f400000    # 0.75f

    const v14, 0x3eb33333    # 0.35f

    const v15, 0x3f4ccccd    # 0.8f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 380
    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    mul-float/2addr v4, v5

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    move-object/from16 v0, p2

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v6, v4

    .line 381
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v6, v4

    if-lez v4, :cond_13b

    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    div-float/2addr v4, v6

    move v5, v4

    :goto_95
    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v6, v4

    if-lez v4, :cond_13f

    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    div-float/2addr v4, v6

    :goto_a0
    invoke-virtual {v7, v5, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 382
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_b3
    const/4 v4, 0x2

    move/from16 v0, v18

    if-ge v0, v4, :cond_157

    .line 383
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x4038000000000000L    # 24.0

    mul-double/2addr v4, v6

    double-to-int v4, v4

    add-int/lit8 v4, v4, 0x1

    .line 384
    const/16 v5, 0xa

    if-ge v4, v5, :cond_143

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fx_armour_chip_0"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 385
    :goto_d9
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v5

    if-nez v5, :cond_e1

    const-string v4, "fx_spark"

    .line 386
    :cond_e1
    const/high16 v5, 0x43200000    # 160.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x430c0000    # 140.0f

    mul-float/2addr v6, v7

    add-float v8, v5, v6

    .line 387
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v7, v8

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v10, v12

    double-to-float v9, v10

    const/high16 v10, 0x42b40000    # 90.0f

    mul-float/2addr v9, v10

    add-float/2addr v7, v9

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v8, v9

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v10, v12

    double-to-float v9, v10

    const/high16 v10, 0x42b40000    # 90.0f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/high16 v9, 0x44160000    # 600.0f

    const v10, 0x3d23d70a    # 0.04f

    mul-float v10, v10, p3

    const v11, 0x3ccccccd    # 0.025f

    mul-float v11, v11, p3

    const v12, 0x3eb33333    # 0.35f

    const v13, 0x3ea8f5c3    # 0.33f

    const v14, 0x3e99999a    # 0.3f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 382
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto/16 :goto_b3

    .line 381
    :cond_13b
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_95

    :cond_13f
    const/high16 v4, -0x40800000    # -1.0f

    goto/16 :goto_a0

    .line 384
    :cond_143
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fx_armour_chip_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_d9

    .line 390
    :cond_157
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v4

    .line 391
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_190

    const/high16 v5, 0x3f000000    # 0.5f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_190

    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x442f0000    # 700.0f

    const v10, 0x3da3d70a    # 0.08f

    mul-float v10, v10, p3

    const v11, 0x3d4ccccd    # 0.05f

    mul-float v11, v11, p3

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3ee66666    # 0.45f

    const v14, 0x3df5c28f    # 0.12f

    const v15, 0x3f19999a    # 0.6f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 393
    :cond_190
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-nez v4, :cond_197

    .line 413
    :cond_196
    :goto_196
    return-void

    .line 394
    :cond_197
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModScars;->anchors(Lfr/testudo/spacecorsair/display/Texture;)[F

    move-result-object v16

    .line 395
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->firedAt:J

    sub-long v18, p4, v4

    .line 396
    if-eqz v16, :cond_231

    const-wide/16 v4, 0x0

    cmp-long v4, v18, v4

    if-ltz v4, :cond_231

    const-wide/16 v4, 0x258

    cmp-long v4, v18, v4

    if-gez v4, :cond_231

    .line 397
    const/4 v4, 0x5

    move-object/from16 v0, v16

    array-length v5, v0

    div-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v17

    .line 398
    const/4 v4, 0x0

    move v15, v4

    :goto_1bf
    move/from16 v0, v17

    if-ge v15, v0, :cond_231

    .line 399
    mul-int/lit8 v4, v15, 0x46

    int-to-long v4, v4

    sub-long v20, v18, v4

    .line 400
    const-wide/16 v4, 0x0

    cmp-long v4, v20, v4

    if-ltz v4, :cond_1d4

    const-wide/16 v4, 0x8c

    cmp-long v4, v20, v4

    if-ltz v4, :cond_1d8

    .line 398
    :cond_1d4
    :goto_1d4
    add-int/lit8 v4, v15, 0x1

    move v15, v4

    goto :goto_1bf

    .line 401
    :cond_1d8
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v6, v15, 0x2

    aget v6, v16, v6

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v6, v7

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v7

    mul-float/2addr v6, v7

    mul-int/lit8 v7, v15, 0x2

    add-int/lit8 v7, v7, 0x1

    aget v7, v16, v7

    const/high16 v8, 0x3f000000    # 0.5f

    sub-float/2addr v7, v8

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v8

    mul-float/2addr v7, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 402
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3d75c28f    # 0.06f

    mul-float v7, v7, p3

    const v8, 0x3d75c28f    # 0.06f

    mul-float v8, v8, p3

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f333333    # 0.7f

    const/high16 v12, 0x3e800000    # 0.25f

    const v13, 0x3f59999a    # 0.85f

    const/high16 v14, 0x3f800000    # 1.0f

    move-wide/from16 v0, v20

    long-to-float v0, v0

    move/from16 v20, v0

    const/high16 v21, 0x430c0000    # 140.0f

    div-float v20, v20, v21

    sub-float v14, v14, v20

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_1d4

    .line 405
    :cond_231
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v4, :cond_196

    .line 406
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v5

    .line 407
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v4, :cond_29d

    const/4 v4, 0x0

    .line 408
    :goto_242
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x44160000    # 600.0f

    div-float/2addr v4, v7

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 409
    const v4, 0x3da3d70a    # 0.08f

    const v7, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v6

    add-float/2addr v7, v4

    const/4 v4, 0x0

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_2bf

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v5, v9, v5

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    :goto_262
    mul-float v13, v7, v4

    .line 410
    const-string v4, "fx_ironclad_speed_aura"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    if-eqz v4, :cond_196

    const v4, 0x3e19999a    # 0.15f

    cmpl-float v4, v6, v4

    if-lez v4, :cond_196

    .line 411
    const-string v4, "fx_ironclad_speed_aura"

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3fb33333    # 1.4f

    mul-float v7, v7, p3

    const v8, 0x3fb33333    # 1.4f

    mul-float v8, v8, p3

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f51eb85    # 0.82f

    const v12, 0x3ee66666    # 0.45f

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_196

    .line 407
    :cond_29d
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v4, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v6, v7

    add-float/2addr v4, v6

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v4, v6

    goto :goto_242

    .line 409
    :cond_2bf
    const v4, 0x3f19999a    # 0.6f

    goto :goto_262
.end method

.method private static kretari(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V
    .registers 26

    .prologue
    .line 297
    if-nez p4, :cond_88

    const/4 v4, 0x0

    .line 298
    :goto_3
    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3f000000    # 0.5f

    move-wide/from16 v0, p5

    long-to-double v8, v0

    const-wide v10, 0x4091300000000000L    # 1100.0

    div-double/2addr v8, v10

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v7

    and-int/lit8 v7, v7, 0x3f

    int-to-double v10, v7

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    add-float v13, v5, v6

    .line 299
    if-eqz v4, :cond_81

    .line 300
    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3ca3d70a    # 0.02f

    mul-float/2addr v6, v13

    add-float v8, v5, v6

    .line 301
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v7, p3, v8

    mul-float v8, v8, p3

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const v10, 0x3f0ccccd    # 0.55f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f000000    # 0.5f

    const v14, 0x3df5c28f    # 0.12f

    const v15, 0x3e3851ec    # 0.18f

    mul-float/2addr v13, v15

    add-float/2addr v13, v14

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 302
    const-wide/16 v8, 0xbb8

    const v10, 0x3f4ccccd    # 0.8f

    const v11, 0x3e99999a    # 0.3f

    move-wide/from16 v6, p5

    invoke-static/range {v6 .. v11}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->chase(JJFF)F

    move-result v8

    .line 303
    const/high16 v5, -0x40800000    # -1.0f

    cmpl-float v5, v8, v5

    if-lez v5, :cond_81

    const/high16 v9, 0x3e800000    # 0.25f

    const v10, 0x3f333333    # 0.7f

    const v11, 0x3ee66666    # 0.45f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3ecccccd    # 0.4f

    move-object/from16 v5, p0

    move-object v6, v4

    move/from16 v7, p3

    invoke-static/range {v5 .. v13}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->band(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Texture;FFFFFFF)V

    .line 305
    :cond_81
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-nez v4, :cond_8e

    .line 334
    :cond_87
    :goto_87
    return-void

    .line 297
    :cond_88
    invoke-static/range {p4 .. p4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    goto/16 :goto_3

    .line 307
    :cond_8e
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->healAt:J

    sub-long v4, p5, v4

    .line 308
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_137

    const-wide/16 v6, 0x3e8

    cmp-long v6, v4, v6

    if-gez v6, :cond_137

    .line 309
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p2

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    const v9, 0x3d75c28f    # 0.06f

    mul-float v9, v9, p3

    sub-float/2addr v8, v9

    move-object/from16 v0, p2

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v8, v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 310
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p2

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    const v9, 0x3d75c28f    # 0.06f

    mul-float v9, v9, p3

    add-float/2addr v8, v9

    move-object/from16 v0, p2

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v8, v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 311
    const-wide/16 v6, 0x258

    cmp-long v6, v4, v6

    if-gez v6, :cond_1c4

    .line 312
    long-to-float v4, v4

    const/high16 v5, 0x44160000    # 600.0f

    div-float/2addr v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v5, v6

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v8, v5, v6

    .line 313
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v9, v5, v4

    .line 314
    const-string v4, "fx_beam"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v5, v7

    mul-float/2addr v5, v9

    add-float/2addr v5, v7

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v6, v8

    mul-float/2addr v6, v9

    add-float/2addr v6, v8

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v10, v7

    mul-float/2addr v10, v9

    add-float/2addr v7, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v10, v8

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/high16 v9, 0x40800000    # 4.0f

    const v10, 0x3ca3d70a    # 0.02f

    mul-float v10, v10, p3

    .line 315
    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const v10, 0x3f733333    # 0.95f

    const v11, 0x3f666666    # 0.9f

    const v12, 0x3f4ccccd    # 0.8f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    .line 314
    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 323
    :cond_137
    :goto_137
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->shifted(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    .line 324
    if-eqz v4, :cond_158

    move-object/from16 v0, p2

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shifted:Z

    if-nez v5, :cond_158

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->life:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_158

    move-object/from16 v0, p2

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->seen:Z

    if-eqz v5, :cond_158

    move-wide/from16 v0, p5

    move-object/from16 v2, p2

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shiftAt:J

    .line 325
    :cond_158
    move-object/from16 v0, p2

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shifted:Z

    .line 326
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shiftAt:J

    sub-long v6, p5, v4

    .line 327
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 328
    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-ltz v5, :cond_87

    const-wide/16 v8, 0x1f4

    cmp-long v5, v6, v8

    if-gez v5, :cond_87

    if-eqz v4, :cond_87

    iget v5, v4, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v5, :cond_87

    .line 329
    long-to-float v5, v6

    const/high16 v6, 0x43fa0000    # 500.0f

    div-float v13, v5, v6

    .line 330
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const v7, 0x3eb33333    # 0.35f

    mul-float v7, v7, p3

    mul-float/2addr v7, v13

    const/4 v8, 0x0

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v5, v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 331
    const/4 v5, 0x1

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 332
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v7

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v8

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const v10, 0x3f19999a    # 0.6f

    const/high16 v11, 0x3e800000    # 0.25f

    const/high16 v12, 0x3f800000    # 1.0f

    const v14, 0x3f0ccccd    # 0.55f

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v13, v15, v13

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto/16 :goto_87

    .line 317
    :cond_1c4
    const-wide/16 v6, 0x258

    sub-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x43c80000    # 400.0f

    div-float v13, v4, v5

    .line 318
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p2

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    move-object/from16 v0, p2

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 319
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e4ccccd    # 0.2f

    mul-float v7, v7, p3

    const v8, 0x3e4ccccd    # 0.2f

    mul-float v8, v8, p3

    const/4 v9, 0x0

    const v10, 0x3f333333    # 0.7f

    const v11, 0x3e99999a    # 0.3f

    const/high16 v12, 0x3f800000    # 1.0f

    const v14, 0x3f0ccccd    # 0.55f

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v13, v15, v13

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_137
.end method

.method static large(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 98
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-eqz v0, :cond_15

    :cond_d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOk()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static now()J
    .registers 4

    .prologue
    .line 78
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_b

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    :goto_a
    return-wide v0

    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_a
.end method

.method static over(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;FF)V
    .registers 24

    .prologue
    .line 151
    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    const/4 v2, 0x0

    cmpg-float v2, p3, v2

    if-gtz v2, :cond_a

    .line 184
    :cond_9
    :goto_9
    return-void

    .line 152
    :cond_a
    sget-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 154
    :try_start_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_1a

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_18} :catch_ef
    .catchall {:try_start_c .. :try_end_18} :catchall_fc

    if-eqz v2, :cond_1d

    .line 182
    :cond_1a
    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_9

    .line 155
    :cond_1d
    const/4 v2, 0x1

    :try_start_1e
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 156
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->now()J

    move-result-wide v8

    .line 157
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    move-result-object v2

    .line 158
    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    .line 159
    move-object/from16 v0, p0

    invoke-static {v0, v2, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->faction(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;J)I

    move-result v18

    .line 160
    if-ltz v3, :cond_145

    move/from16 v0, v18

    if-eq v0, v3, :cond_145

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;-><init>()V

    move/from16 v0, v18

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facAt:J

    iput-wide v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facAt:J

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    :goto_4a
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_dd

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 163
    :goto_67
    iget v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->life:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_95

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v3, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->life:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_95

    const v2, 0x3f7ae148    # 0.98f

    cmpg-float v2, v10, v2

    if-gez v2, :cond_95

    iget-wide v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v2, v8, v2

    const-wide/16 v6, 0x4e20

    cmp-long v2, v2, v6

    if-gez v2, :cond_95

    iget-wide v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->healAt:J

    sub-long v2, v8, v2

    const-wide/16 v6, 0xfa0

    cmp-long v2, v2, v6

    if-lez v2, :cond_95

    iput-wide v8, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->healAt:J

    .line 164
    :cond_95
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iput v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->life:F

    .line 165
    iget v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->thrust:F

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v2, v3

    const v3, 0x3dcccccd    # 0.1f

    mul-float v3, v3, p4

    add-float/2addr v2, v3

    iput v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->thrust:F

    .line 166
    if-eqz p2, :cond_c8

    if-eqz v18, :cond_c8

    const/16 v2, 0x8

    move/from16 v0, v18

    if-eq v0, v2, :cond_c8

    const/16 v2, 0x9

    move/from16 v0, v18

    if-eq v0, v2, :cond_c8

    const/4 v2, 0x6

    move/from16 v0, v18

    if-eq v0, v2, :cond_c8

    const/4 v2, 0x5

    move/from16 v0, v18

    if-eq v0, v2, :cond_c8

    const/4 v2, 0x7

    move/from16 v0, v18

    if-ne v0, v2, :cond_e0

    :cond_c8
    const/4 v7, 0x0

    .line 167
    :goto_c9
    packed-switch v18, :pswitch_data_148

    .line 178
    :goto_cc
    const/4 v2, 0x3

    move/from16 v0, v18

    if-eq v0, v2, :cond_d6

    const/4 v2, 0x4

    move/from16 v0, v18

    if-ne v0, v2, :cond_d9

    :cond_d6
    const/4 v2, 0x1

    iput-boolean v2, v5, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->seen:Z
    :try_end_d9
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_d9} :catch_ef
    .catchall {:try_start_1e .. :try_end_d9} :catchall_fc

    .line 182
    :cond_d9
    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_9

    .line 161
    :cond_dd
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_67

    .line 166
    :cond_e0
    :try_start_e0
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->glow(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_c9

    :pswitch_e5
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, p3

    .line 168
    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->spartan(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V
    :try_end_ee
    .catch Ljava/lang/Throwable; {:try_start_e0 .. :try_end_ee} :catch_ef
    .catchall {:try_start_e0 .. :try_end_ee} :catchall_fc

    goto :goto_cc

    .line 179
    :catch_ef
    move-exception v2

    .line 182
    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_9

    :pswitch_f4
    move-object/from16 v4, p0

    move/from16 v6, p3

    .line 169
    :try_start_f8
    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->reaver(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;JF)V
    :try_end_fb
    .catch Ljava/lang/Throwable; {:try_start_f8 .. :try_end_fb} :catch_ef
    .catchall {:try_start_f8 .. :try_end_fb} :catchall_fc

    goto :goto_cc

    .line 182
    :catchall_fc
    move-exception v2

    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 183
    throw v2

    :pswitch_100
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, p3

    .line 170
    :try_start_106
    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->kretari(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V

    goto :goto_cc

    :pswitch_10a
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, p3

    .line 171
    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->helion(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V

    goto :goto_cc

    :pswitch_114
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object v12, v5

    move/from16 v13, p3

    move-wide v14, v8

    .line 172
    invoke-static/range {v10 .. v15}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ironclad(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V

    goto :goto_cc

    .line 173
    :pswitch_120
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static {v0, v5, v1, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->warden(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V

    goto :goto_cc

    .line 174
    :pswitch_128
    const/16 v2, 0x9

    move/from16 v0, v18

    if-ne v0, v2, :cond_13a

    const/16 v16, 0x1

    :goto_130
    move-object/from16 v11, p0

    move-object v12, v5

    move/from16 v13, p3

    move-wide v14, v8

    invoke-static/range {v11 .. v16}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->pinlights(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJZ)V

    goto :goto_cc

    :cond_13a
    const/16 v16, 0x0

    goto :goto_130

    .line 175
    :pswitch_13d
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static {v0, v5, v1, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->varn(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V
    :try_end_144
    .catch Ljava/lang/Throwable; {:try_start_106 .. :try_end_144} :catch_ef
    .catchall {:try_start_106 .. :try_end_144} :catchall_fc

    goto :goto_cc

    :cond_145
    move-object v5, v2

    goto/16 :goto_4a

    .line 167
    :pswitch_data_148
    .packed-switch 0x1
        :pswitch_e5
        :pswitch_f4
        :pswitch_100
        :pswitch_10a
        :pswitch_114
        :pswitch_120
        :pswitch_13d
        :pswitch_128
        :pswitch_128
    .end packed-switch
.end method

.method static pin(JZIJI)F
    .registers 15

    .prologue
    const/4 v0, 0x1

    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v1, 0x3dcccccd    # 0.1f

    .line 436
    if-eqz p2, :cond_3b

    .line 437
    const-wide/16 v4, 0x4b0

    rem-long v4, p0, v4

    .line 438
    const-wide/16 v6, 0x5a

    cmp-long v0, v4, v6

    if-ltz v0, :cond_1f

    const-wide/16 v6, 0xc8

    cmp-long v0, v4, v6

    if-ltz v0, :cond_39

    const-wide/16 v6, 0x122

    cmp-long v0, v4, v6

    if-gez v0, :cond_39

    :cond_1f
    move v0, v2

    .line 443
    :goto_20
    const-wide/16 v4, 0x0

    cmp-long v3, p4, v4

    if-ltz v3, :cond_54

    const-wide/16 v4, 0x140

    cmp-long v3, p4, v4

    if-gez v3, :cond_54

    if-ne p3, p6, :cond_54

    .line 444
    const-wide/16 v4, 0xa0

    rem-long v4, p4, v4

    .line 445
    const-wide/16 v6, 0x50

    cmp-long v0, v4, v6

    if-gez v0, :cond_52

    .line 447
    :goto_38
    return v2

    :cond_39
    move v0, v1

    .line 438
    goto :goto_20

    .line 440
    :cond_3b
    const-wide/16 v4, 0x320

    rem-long v4, p0, v4

    const-wide/16 v6, 0x190

    cmp-long v4, v4, v6

    if-gez v4, :cond_4c

    move v4, v0

    .line 441
    :goto_46
    if-gez p3, :cond_4e

    :goto_48
    if-ne v0, v4, :cond_50

    move v0, v2

    goto :goto_20

    :cond_4c
    move v4, v3

    .line 440
    goto :goto_46

    :cond_4e
    move v0, v3

    .line 441
    goto :goto_48

    :cond_50
    move v0, v1

    goto :goto_20

    :cond_52
    move v2, v1

    .line 445
    goto :goto_38

    :cond_54
    move v2, v0

    goto :goto_38
.end method

.method private static pinlights(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJZ)V
    .registers 27

    .prologue
    .line 451
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_63

    const/4 v8, 0x1

    .line 452
    :goto_a
    const/high16 v2, 0x41800000    # 16.0f

    const v3, 0x3d75c28f    # 0.06f

    mul-float v3, v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 453
    const/4 v5, -0x1

    :goto_16
    const/4 v2, 0x1

    if-gt v5, v2, :cond_a5

    .line 454
    move-object/from16 v0, p1

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v6, p3, v2

    move-wide/from16 v2, p3

    move/from16 v4, p5

    invoke-static/range {v2 .. v8}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->pin(JZIJI)F

    move-result v2

    .line 455
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    int-to-float v6, v5

    mul-float v6, v6, p2

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v7

    const v7, 0x3df5c28f    # 0.12f

    mul-float v7, v7, p2

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v6, v7, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 456
    if-eqz p5, :cond_65

    const-string v9, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v14, 0x0

    const v15, 0x3e99999a    # 0.3f

    const v16, 0x3f733333    # 0.95f

    const/high16 v17, 0x3f800000    # 1.0f

    const v3, 0x3f666666    # 0.9f

    mul-float v18, v3, v2

    const/16 v19, 0x1

    move v13, v12

    invoke-static/range {v9 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 453
    :goto_60
    add-int/lit8 v5, v5, 0x2

    goto :goto_16

    .line 451
    :cond_63
    const/4 v8, -0x1

    goto :goto_a

    .line 457
    :cond_65
    if-gez v5, :cond_86

    const-string v9, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const v16, 0x3df5c28f    # 0.12f

    const v17, 0x3dcccccd    # 0.1f

    const v3, 0x3f666666    # 0.9f

    mul-float v18, v3, v2

    const/16 v19, 0x1

    move v13, v12

    invoke-static/range {v9 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_60

    .line 458
    :cond_86
    const-string v9, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v14, 0x0

    const v15, 0x3e19999a    # 0.15f

    const v16, 0x3eb33333    # 0.35f

    const/high16 v17, 0x3f800000    # 1.0f

    const v3, 0x3f666666    # 0.9f

    mul-float v18, v3, v2

    const/16 v19, 0x1

    move v13, v12

    invoke-static/range {v9 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_60

    .line 460
    :cond_a5
    return-void
.end method

.method private static playerShield(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 243
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_10

    :cond_d
    const/high16 v0, -0x40800000    # -1.0f

    :goto_f
    return v0

    :cond_10
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float/2addr v0, v1

    goto :goto_f
.end method

.method static pulling(Lfr/testudo/spacecorsair/business/Element;J)Z
    .registers 8

    .prologue
    .line 144
    if-nez p0, :cond_11

    const/4 v0, 0x0

    .line 145
    :goto_3
    if-eqz v0, :cond_1a

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->pullAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x258

    cmp-long v0, v0, v2

    if-gez v0, :cond_1a

    const/4 v0, 0x1

    :goto_10
    return v0

    .line 144
    :cond_11
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    goto :goto_3

    .line 145
    :cond_1a
    const/4 v0, 0x0

    goto :goto_10
.end method

.method private static reaver(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;JF)V
    .registers 23

    .prologue
    .line 248
    const/4 v3, 0x0

    .line 249
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 250
    if-eqz v2, :cond_12

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v2

    move v3, v2

    .line 251
    :cond_12
    if-nez p3, :cond_58

    const/4 v2, 0x0

    move-object v11, v2

    .line 252
    :goto_16
    if-eqz v11, :cond_51

    .line 253
    const v2, 0x45228000    # 2600.0f

    const/high16 v4, 0x44c80000    # 1600.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    float-to-long v4, v2

    .line 254
    const v6, 0x3f19999a    # 0.6f

    const/4 v7, 0x0

    move-wide/from16 v2, p4

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->chase(JJFF)F

    move-result v5

    .line 255
    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_51

    const v6, 0x3e4ccccd    # 0.2f

    const v7, 0x3f59999a    # 0.85f

    const v8, 0x3d23d70a    # 0.04f

    const v9, 0x3cf5c28f    # 0.03f

    const/high16 v10, 0x3f400000    # 0.75f

    move-object/from16 v2, p0

    move-object v3, v11

    move/from16 v4, p2

    invoke-static/range {v2 .. v10}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->band(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Texture;FFFFFFF)V

    .line 257
    :cond_51
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_5e

    .line 280
    :cond_57
    :goto_57
    return-void

    .line 251
    :cond_58
    invoke-static/range {p3 .. p3}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    move-object v11, v2

    goto :goto_16

    .line 258
    :cond_5e
    move-object/from16 v0, p1

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->drainAt:J

    sub-long v2, p4, v2

    .line 259
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_12f

    const-wide/16 v4, 0x1c2

    cmp-long v4, v2, v4

    if-gez v4, :cond_12f

    .line 260
    long-to-float v2, v2

    const/high16 v3, 0x43e10000    # 450.0f

    div-float v14, v2, v3

    .line 261
    const-string v2, "fx_beam"

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dx:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dy:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x40800000    # 4.0f

    const v8, 0x3c449ba6    # 0.012f

    mul-float v8, v8, p2

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3f19999a    # 0.6f

    const v9, 0x3ca3d70a    # 0.02f

    const v10, 0x3ca3d70a    # 0.02f

    const v11, 0x3ee66666    # 0.45f

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v14

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 262
    const/4 v2, 0x0

    move v13, v2

    :goto_ac
    const/4 v2, 0x3

    if-ge v13, v2, :cond_103

    .line 263
    const v2, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v14

    int-to-float v3, v13

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    rem-float/2addr v2, v3

    .line 264
    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dx:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dx:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dy:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->dy:F

    sub-float/2addr v5, v6

    mul-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 265
    const-string v2, "fx_glow"

    const v5, 0x3d4ccccd    # 0.05f

    mul-float v5, v5, p2

    const v6, 0x3d4ccccd    # 0.05f

    mul-float v6, v6, p2

    const/4 v7, 0x0

    const v8, 0x3f666666    # 0.9f

    const v9, 0x3d4ccccd    # 0.05f

    const v10, 0x3d4ccccd    # 0.05f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v14

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 262
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_ac

    .line 267
    :cond_103
    const-string v2, "fx_glow"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3eb33333    # 0.35f

    mul-float v5, v5, p2

    const v6, 0x3eb33333    # 0.35f

    mul-float v6, v6, p2

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3dcccccd    # 0.1f

    const v10, 0x3da3d70a    # 0.08f

    const v11, 0x3eb33333    # 0.35f

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v14

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 269
    :cond_12f
    move-object/from16 v0, p1

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextEmber:J

    cmp-long v2, p4, v2

    if-ltz v2, :cond_1a5

    .line 270
    const-wide/16 v2, 0xb4

    add-long v2, v2, p4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x4064000000000000L    # 160.0

    mul-double/2addr v4, v6

    double-to-long v4, v4

    add-long/2addr v2, v4

    move-object/from16 v0, p1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextEmber:J

    .line 271
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-float v4, v4

    mul-float v4, v4, p2

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v5

    const v5, 0x3ed70a3d    # 0.42f

    mul-float v5, v5, p2

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 272
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v6, v8

    double-to-float v5, v6

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v5, v6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v6, v8

    double-to-float v6, v6

    const/high16 v7, 0x42200000    # 40.0f

    mul-float/2addr v6, v7

    const/high16 v7, 0x44610000    # 900.0f

    const v8, 0x3cf5c28f    # 0.03f

    mul-float v8, v8, p2

    const v9, 0x3da3d70a    # 0.08f

    mul-float v9, v9, p2

    const v10, 0x3f4ccccd    # 0.8f

    const v11, 0x3d4ccccd    # 0.05f

    const v12, 0x3cf5c28f    # 0.03f

    const v13, 0x3f0ccccd    # 0.55f

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 275
    :cond_1a5
    const/high16 v2, 0x3f400000    # 0.75f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_57

    move-object/from16 v0, p1

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v2, p4, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gez v2, :cond_57

    .line 276
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 277
    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-wide/from16 v0, p4

    long-to-double v4, v0

    const-wide v6, 0x407f400000000000L    # 500.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v11, v2, v3

    .line 278
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3dcccccd    # 0.1f

    mul-float v5, v5, p2

    const v6, 0x3dcccccd    # 0.1f

    mul-float v6, v6, p2

    const/4 v7, 0x0

    const v8, 0x3f666666    # 0.9f

    const v9, 0x3d4ccccd    # 0.05f

    const v10, 0x3d23d70a    # 0.04f

    const v12, 0x3ecccccd    # 0.4f

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_57
.end method

.method static reaverHot(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v2, 0x5

    const/4 v1, 0x0

    .line 285
    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    .line 286
    if-eqz v0, :cond_17

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_17

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 290
    :cond_17
    :goto_17
    return v1

    .line 287
    :cond_18
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_2d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v0

    .line 288
    :goto_28
    if-lt v0, v2, :cond_3a

    const/4 v0, 0x1

    :goto_2b
    move v1, v0

    goto :goto_17

    .line 287
    :cond_2d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-eqz v0, :cond_35

    move v0, v2

    goto :goto_28

    :cond_35
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_38} :catch_3c

    move-result v0

    goto :goto_28

    :cond_3a
    move v0, v1

    .line 288
    goto :goto_2b

    .line 289
    :catch_3c
    move-exception v0

    goto :goto_17
.end method

.method private static spartan(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FLjava/lang/String;J)V
    .registers 26

    .prologue
    .line 218
    if-nez p4, :cond_6a

    const/4 v4, 0x0

    move-object v13, v4

    .line 219
    :goto_4
    if-eqz v13, :cond_36

    .line 220
    const-wide/16 v6, 0x1068

    const/high16 v8, 0x3f400000    # 0.75f

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float v9, v4, v5

    move-wide/from16 v4, p5

    invoke-static/range {v4 .. v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->chase(JJFF)F

    move-result v7

    .line 221
    const/high16 v4, -0x40800000    # -1.0f

    cmpl-float v4, v7, v4

    if-lez v4, :cond_36

    const v8, 0x3e0f5c29    # 0.14f

    const/high16 v9, 0x3f400000    # 0.75f

    const v10, 0x3f666666    # 0.9f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f0ccccd    # 0.55f

    move-object/from16 v4, p0

    move-object v5, v13

    move/from16 v6, p3

    invoke-static/range {v4 .. v12}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->band(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Texture;FFFFFFF)V

    .line 223
    :cond_36
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v4, p5, v4

    .line 224
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_63

    const-wide/16 v6, 0x78

    cmp-long v6, v4, v6

    if-gez v6, :cond_63

    const v6, 0x3f333333    # 0.7f

    const v7, 0x3f59999a    # 0.85f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e6147ae    # 0.22f

    const/high16 v10, 0x3f800000    # 1.0f

    long-to-float v4, v4

    const/high16 v5, 0x42f00000    # 120.0f

    div-float/2addr v4, v5

    sub-float v4, v10, v4

    mul-float/2addr v9, v4

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-static/range {v4 .. v9}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->hullFlash(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFF)V

    .line 225
    :cond_63
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-nez v4, :cond_70

    .line 240
    :cond_69
    :goto_69
    return-void

    .line 218
    :cond_6a
    invoke-static/range {p4 .. p4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    move-object v13, v4

    goto :goto_4

    .line 227
    :cond_70
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v4, :cond_127

    move-object/from16 v4, p0

    check-cast v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->playerShield(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v4

    .line 228
    :goto_7e
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_b1

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shield:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_b1

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shield:F

    const v6, 0x38d1b717    # 1.0E-4f

    add-float/2addr v5, v6

    cmpl-float v5, v4, v5

    if-lez v5, :cond_b1

    const v5, 0x3f7fbe77    # 0.999f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_b1

    move-object/from16 v0, p2

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->sweepAt:J

    sub-long v6, p5, v6

    const-wide/16 v8, 0x44c

    cmp-long v5, v6, v8

    if-lez v5, :cond_b1

    move-wide/from16 v0, p5

    move-object/from16 v2, p2

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->sweepAt:J

    .line 229
    :cond_b1
    move-object/from16 v0, p2

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shield:F

    .line 230
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->sweepAt:J

    sub-long v4, p5, v4

    .line 231
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_69

    const-wide/16 v6, 0x2bc

    cmp-long v6, v4, v6

    if-gez v6, :cond_69

    .line 232
    long-to-float v4, v4

    const/high16 v5, 0x442f0000    # 700.0f

    div-float v16, v4, v5

    const v4, 0x3f0ccccd    # 0.55f

    mul-float v17, p3, v4

    .line 233
    const/4 v4, -0x1

    move v15, v4

    :goto_d3
    const/4 v4, 0x1

    if-gt v15, v4, :cond_12d

    .line 234
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    int-to-float v5, v15

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    mul-float v5, v5, v16

    add-float v9, v4, v5

    .line 235
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v5, 0x0

    move/from16 v0, v17

    neg-float v6, v0

    invoke-virtual {v4, v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    float-to-double v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 236
    const-string v4, "shield_pulse"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e8f5c29    # 0.28f

    mul-float v7, v7, p3

    const v8, 0x3e8f5c29    # 0.28f

    mul-float v8, v8, p3

    const v10, 0x3ee66666    # 0.45f

    const/high16 v11, 0x3f400000    # 0.75f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f333333    # 0.7f

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v14, v14, v16

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 233
    add-int/lit8 v4, v15, 0x2

    move v15, v4

    goto :goto_d3

    .line 227
    :cond_127
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModV34;->shieldFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v4

    goto/16 :goto_7e

    .line 238
    :cond_12d
    const v4, 0x3f19999a    # 0.6f

    cmpl-float v4, v16, v4

    if-lez v4, :cond_69

    const-string v4, "fx_glow"

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3f99999a    # 1.2f

    mul-float v7, v7, p3

    const v8, 0x3f99999a    # 1.2f

    mul-float v8, v8, p3

    const/4 v9, 0x0

    const v10, 0x3ecccccd    # 0.4f

    const v11, 0x3f333333    # 0.7f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3e3851ec    # 0.18f

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v14, v14, v16

    mul-float/2addr v13, v14

    const v14, 0x3ecccccd    # 0.4f

    div-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_69
.end method

.method private static st(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModFactionFx$S;
    .registers 3

    .prologue
    .line 72
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    .line 73
    if-nez v0, :cond_14

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;-><init>()V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFactionFx;->ST:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    :cond_14
    return-object v0
.end method

.method private static varn(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V
    .registers 28

    .prologue
    .line 466
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->large(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-eqz v4, :cond_e

    move-object/from16 v0, p1

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextPull:J

    cmp-long v4, p3, v4

    if-gez v4, :cond_f

    .line 484
    :cond_e
    return-void

    .line 467
    :cond_f
    const-wide/16 v4, 0xa0

    add-long v4, v4, p3

    move-object/from16 v0, p1

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->nextPull:J

    .line 468
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    if-eqz v4, :cond_e

    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    if-eqz v4, :cond_e

    .line 469
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v4, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move-object/from16 v20, v0

    .line 470
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, p2

    const/high16 v5, 0x40800000    # 4.0f

    mul-float v5, v5, p2

    mul-float v21, v4, v5

    .line 471
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v6, 0x0

    move/from16 v0, p2

    neg-float v7, v0

    const v8, 0x3ed70a3d    # 0.42f

    mul-float/2addr v7, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 472
    const/4 v5, 0x0

    .line 473
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_56
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v4

    move/from16 v0, v18

    if-ge v0, v4, :cond_e

    const/4 v4, 0x2

    if-ge v5, v4, :cond_e

    .line 474
    move-object/from16 v0, v20

    move/from16 v1, v18

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lfr/testudo/spacecorsair/business/Element;

    .line 475
    if-eqz v6, :cond_7a

    iget-boolean v4, v6, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_7a

    instance-of v4, v6, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-nez v4, :cond_7f

    instance-of v4, v6, Lfr/testudo/spacecorsair/business/loot/LootElement;

    if-nez v4, :cond_7f

    .line 473
    :cond_7a
    :goto_7a
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_56

    .line 476
    :cond_7f
    iget-object v4, v6, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v7, v4, v7

    iget-object v4, v6, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v8, v4, v8

    .line 477
    mul-float v4, v7, v7

    mul-float v9, v8, v8

    add-float/2addr v4, v9

    cmpl-float v4, v4, v21

    if-gtz v4, :cond_7a

    .line 478
    add-int/lit8 v19, v5, 0x1

    .line 479
    move-wide/from16 v0, p3

    move-object/from16 v2, p1

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->pullAt:J

    .line 480
    const v9, 0x3f333333    # 0.7f

    .line 481
    const-string v4, "fx_core"

    iget-object v5, v6, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v6, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    neg-float v7, v7

    div-float/2addr v7, v9

    neg-float v8, v8

    div-float/2addr v8, v9

    const/high16 v10, 0x447a0000    # 1000.0f

    mul-float/2addr v9, v10

    const v10, 0x3d0f5c29    # 0.035f

    mul-float v10, v10, p2

    const v11, 0x3c75c28f    # 0.015f

    mul-float v11, v11, p2

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f4ccccd    # 0.8f

    const v14, 0x3e99999a    # 0.3f

    const v15, 0x3f59999a    # 0.85f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 482
    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    move/from16 v5, v19

    goto :goto_7a
.end method

.method private static warden(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModFactionFx$S;FJ)V
    .registers 22

    .prologue
    .line 417
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->thrust:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 418
    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v14

    add-float/2addr v2, v3

    mul-float v15, p2, v2

    .line 419
    const/4 v2, -0x1

    move v13, v2

    :goto_1b
    const/4 v2, 0x1

    if-gt v13, v2, :cond_84

    .line 420
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    int-to-float v4, v13

    mul-float v4, v4, p2

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    const v5, 0x3ed70a3d    # 0.42f

    mul-float v5, v5, p2

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 421
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    int-to-float v4, v13

    mul-float v4, v4, p2

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    const v5, 0x3ed70a3d    # 0.42f

    mul-float v5, v5, p2

    add-float/2addr v5, v15

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 422
    const-string v2, "fx_beam"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x40400000    # 3.0f

    const v8, 0x3ca3d70a    # 0.02f

    mul-float v8, v8, p2

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3f0ccccd    # 0.55f

    const/high16 v9, 0x3f400000    # 0.75f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3e800000    # 0.25f

    const v12, 0x3eb33333    # 0.35f

    mul-float/2addr v12, v14

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 419
    add-int/lit8 v2, v13, 0x2

    move v13, v2

    goto :goto_1b

    .line 424
    :cond_84
    move-object/from16 v0, p1

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    sub-long v12, p3, v2

    .line 425
    const-wide/16 v2, 0x0

    cmp-long v2, v12, v2

    if-ltz v2, :cond_10e

    const-wide/16 v2, 0xa0

    cmp-long v2, v12, v2

    if-gez v2, :cond_10e

    .line 426
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hx:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_10f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 427
    :goto_a1
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-float v5, v2, p2

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v6

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    const v7, 0x3d75c28f    # 0.06f

    mul-float v7, v7, p2

    sub-float/2addr v6, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 428
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-float v2, v2, p2

    const v5, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v5

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hy:F

    const v6, 0x3d75c28f    # 0.06f

    mul-float v6, v6, p2

    add-float/2addr v5, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v2, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 429
    const-string v2, "fx_beam"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFactionFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x40400000    # 3.0f

    const v8, 0x3c75c28f    # 0.015f

    mul-float v8, v8, p2

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f666666    # 0.9f

    const/high16 v14, 0x3f800000    # 1.0f

    long-to-float v12, v12

    const/high16 v13, 0x43200000    # 160.0f

    div-float/2addr v12, v13

    sub-float v12, v14, v12

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 431
    :cond_10e
    return-void

    .line 426
    :cond_10f
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_a1
.end method
