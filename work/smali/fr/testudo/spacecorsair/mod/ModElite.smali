.class final Lfr/testudo/spacecorsair/mod/ModElite;
.super Ljava/lang/Object;
.source "ModElite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModElite$S;
    }
.end annotation


# static fields
.field static final DASH_CD_MS:J = 0x2710L

.field static final DASH_MS:J = 0x258L

.field static final DASH_MULT:F = 2.0f

.field static final HARPOON_FLIGHT_MS:J = 0xfaL

.field static final LOCK_MS:J = 0x1f4L

.field static final LOCK_RESET_MS:J = 0x3e8L

.field static final LOCK_SHOW_MS:J = 0xfaL

.field static final SENTRY:Ljava/lang/String; = "spartan_frigate_1"

.field static final SIZE_CCEF:F = 1.35f

.field static final SIZE_DESTROYER:F = 1.1f

.field static final SIZE_FRIGATE:F = 1.15f

.field static final STROBE_MS:J = 0x258L

.field static final TETHER_CD_MS:J = 0x3a98L

.field static final TETHER_MS:J = 0x9c4L

.field static final TETHER_SLOW:F = 0.7f

.field static final TRAIL_N:I = 0x6

.field static final TRAIL_SPEED:F = 0.6f

.field static final TRAIL_STEP_MS:J = 0x2dL

.field private static clock:J

.field private static final kept:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final lb:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static pendingBanner:I

.field private static final sentries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModElite$S;",
            ">;"
        }
    .end annotation
.end field

.field private static testAt:J

.field private static tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

.field private static tetherEnd:J

.field private static tetherHit:Z

.field private static tetherHitAt:J

.field private static tetherOn:Lfr/testudo/spacecorsair/business/Element;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 109
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    .line 111
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->kept:Ljava/util/Map;

    .line 404
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static art(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/mod/ModElite$S;)V
    .registers 7

    .prologue
    .line 167
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->artDone:Z

    if-nez v0, :cond_a

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 174
    :cond_a
    :goto_a
    return-void

    .line 168
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->artDone:Z

    .line 169
    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;

    .line 170
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-eqz v0, :cond_5c

    const-string v0, "ccef_"

    :goto_1b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "spartan_frigate_1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_stage5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 171
    if-eqz v0, :cond_a

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;->d:Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;->d:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_a

    .line 172
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModArt$Art;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;->d:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v3, v3, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;->d:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v4, v4, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModArt$Art;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;Z)V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;->d:Lfr/testudo/spacecorsair/display/Drawable;

    .line 173
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->prefetch(Lfr/testudo/spacecorsair/display/Texture;)V

    goto :goto_a

    .line 170
    :cond_5c
    const-string v0, "pol_"

    goto :goto_1b
.end method

.method static built(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Ljava/lang/String;Z)V
    .registers 6

    .prologue
    .line 125
    :try_start_0
    const-string v0, "spartan_frigate_1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;

    if-nez v0, :cond_12

    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    :goto_11
    return-void

    .line 126
    :cond_12
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    invoke-direct {v0, p2}, Lfr/testudo/spacecorsair/mod/ModElite$S;-><init>(Z)V

    .line 127
    const-string v1, "corsair_elite_s5"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->forceS5:Z

    .line 128
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModElite;->art(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/mod/ModElite$S;)V

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "elite sentry built ccef="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " s5="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4b} :catch_4c

    goto :goto_11

    .line 131
    :catch_4c
    move-exception v0

    goto :goto_11
.end method

.method private static cable(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 12

    .prologue
    .line 446
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    .line 447
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 448
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHit:Z

    if-nez v0, :cond_cb

    .line 449
    const/high16 v0, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x0

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHitAt:J

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sub-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v3, v4

    const/high16 v4, 0x437a0000    # 250.0f

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    .line 450
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v1, v4

    mul-float/2addr v1, v0

    add-float/2addr v1, v3

    .line 451
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v4

    mul-float/2addr v0, v2

    add-float v2, v3, v0

    .line 452
    const-string v0, "fx_police_harpoon_head"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 453
    if-eqz v0, :cond_b6

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42700000    # 60.0f

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v5, v2, v5

    float-to-double v6, v5

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v5, v1, v5

    float-to-double v8, v5

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x42b40000    # 90.0f

    sub-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f666666    # 0.9f

    const/high16 v8, 0x3f400000    # 0.75f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    move v4, v2

    move v3, v1

    .line 456
    :goto_6d
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    long-to-double v0, v0

    const-wide/high16 v6, 0x4044000000000000L    # 40.0

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3e19999a    # 0.15f

    mul-float v9, v0, v1

    .line 457
    const-string v0, "fx_police_tether_strip"

    const-string v1, "fx_beamcore"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3f4ccccd    # 0.8f

    const v8, 0x3f666666    # 0.9f

    const v10, 0x3f266666    # 0.65f

    add-float/2addr v9, v10

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 458
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3f666666    # 0.9f

    const v6, 0x3f733333    # 0.95f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f666666    # 0.9f

    invoke-static/range {v1 .. v8}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    .line 459
    return-void

    .line 454
    :cond_b6
    const-string v0, "fx_core"

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x42080000    # 34.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f59999a    # 0.85f

    const v8, 0x3f19999a    # 0.6f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    :cond_cb
    move v4, v2

    move v3, v1

    goto :goto_6d
.end method

.method static ccefLanded(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V
    .registers 15

    .prologue
    .line 210
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModElite;->ccefSentry(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 219
    :goto_6
    return-void

    .line 211
    :cond_7
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const v1, 0x3f333333    # 0.7f

    div-float v12, v0, v1

    .line 212
    const-string v0, "fx_ccef_warpin_ring"

    const-string v1, "fx_shock"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v12

    const-wide/16 v6, 0x2bc

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f666666    # 0.9f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 213
    const-string v0, "fx_glow"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43e10000    # 450.0f

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v12

    const v7, 0x4019999a    # 2.4f

    mul-float/2addr v7, v12

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f666666    # 0.9f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 214
    sget v0, Lfr/testudo/spacecorsair/mod/ModElite;->pendingBanner:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModElite;->pendingBanner:I

    .line 215
    const-string v0, "ccef sentry shockwave"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_64} :catch_65

    goto :goto_6

    .line 216
    :catch_65
    move-exception v0

    goto :goto_6
.end method

.method static ccefLandingDone()V
    .registers 5

    .prologue
    .line 223
    sget v0, Lfr/testudo/spacecorsair/mod/ModElite;->pendingBanner:I

    if-gtz v0, :cond_5

    .line 231
    :goto_4
    return-void

    .line 224
    :cond_5
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModElite;->pendingBanner:I

    .line 226
    :try_start_8
    const-string v0, "TERMINATION SQUAD"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3e800000    # 0.25f

    const v2, 0x3f666666    # 0.9f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0xc80

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banner(Ljava/lang/String;FFFI)V

    .line 227
    const-string v0, "ccef termination squad"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_1f} :catch_20

    goto :goto_4

    .line 228
    :catch_20
    move-exception v0

    goto :goto_4
.end method

.method static ccefSentry(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 161
    if-nez p0, :cond_b

    const/4 v0, 0x0

    .line 162
    :goto_3
    if-eqz v0, :cond_14

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    :goto_a
    return v0

    .line 161
    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    goto :goto_3

    .line 162
    :cond_14
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static clear()V
    .registers 1

    .prologue
    .line 144
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 145
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->kept:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 146
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 147
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModElite;->pendingBanner:I

    .line 148
    return-void
.end method

.method static dash(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;J)V
    .registers 20

    .prologue
    .line 305
    :try_start_0
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    move-object/from16 v16, v0

    .line 306
    if-eqz v16, :cond_15

    move-object/from16 v0, v16

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v2, :cond_16

    .line 335
    :cond_15
    :goto_15
    return-void

    .line 307
    :cond_16
    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 308
    if-eqz v9, :cond_28

    iget-boolean v2, v9, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_28

    iget-boolean v2, v9, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_31

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eq v9, v2, :cond_31

    :cond_28
    const-wide/16 v2, 0x0

    move-object/from16 v0, v16

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    goto :goto_15

    .line 332
    :catch_2f
    move-exception v2

    goto :goto_15

    .line 309
    :cond_31
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->speed()F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->dashMult()F

    move-result v3

    mul-float v10, v2, v3

    .line 310
    move-object/from16 v0, v16

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_64

    .line 311
    move-object/from16 v0, v16

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    sub-long v2, v2, p1

    move-object/from16 v0, v16

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    .line 312
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, v16

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvx:F

    mul-float/2addr v3, v10

    move-object/from16 v0, v16

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvy:F

    mul-float/2addr v4, v10

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_15

    .line 315
    :cond_64
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    move-object/from16 v0, v16

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashReady:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_15

    .line 316
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v6, v9, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v7, v9, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    invoke-static/range {v2 .. v8}, Lfr/testudo/spacecorsair/mod/ModElite;->runs(FFFFFFF)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 318
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->dashMs()J

    move-result-wide v2

    long-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    .line 319
    iget-object v3, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v9, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, v4

    iget-object v4, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v9, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v4

    .line 320
    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v5, v3, v3

    mul-float v6, v2, v2

    add-float/2addr v5, v6

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 321
    div-float/2addr v3, v4

    move-object/from16 v0, v16

    iput v3, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvx:F

    .line 322
    div-float/2addr v2, v4

    move-object/from16 v0, v16

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvy:F

    .line 323
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->dashMs()J

    move-result-wide v2

    move-object/from16 v0, v16

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    .line 324
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->dashMs()J

    move-result-wide v4

    add-long/2addr v2, v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->dashCd()J

    move-result-wide v4

    add-long/2addr v2, v4

    move-object/from16 v0, v16

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashReady:J

    .line 325
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, v16

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvx:F

    mul-float/2addr v3, v10

    move-object/from16 v0, v16

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvy:F

    mul-float/2addr v4, v10

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 326
    const-string v2, "fx_ccef_dash_burst"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 327
    if-eqz v2, :cond_14f

    .line 328
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43d20000    # 420.0f

    const/high16 v8, 0x430c0000    # 140.0f

    const/high16 v9, 0x43820000    # 260.0f

    const/high16 v10, 0x3e800000    # 0.25f

    const v11, 0x3f666666    # 0.9f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 329
    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvy:F

    float-to-double v2, v2

    move-object/from16 v0, v16

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dvx:F

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x42b40000    # 90.0f

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 331
    :goto_148
    const-string v2, "ccef dash"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V

    goto/16 :goto_15

    .line 330
    :cond_14f
    const-string v2, "fx_glow"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43960000    # 300.0f

    const/high16 v8, 0x42700000    # 60.0f

    const/high16 v9, 0x435c0000    # 220.0f

    const/high16 v10, 0x3e800000    # 0.25f

    const v11, 0x3f666666    # 0.9f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f4ccccd    # 0.8f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_174
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_174} :catch_2f

    goto :goto_148
.end method

.method static dashCd()J
    .registers 4

    .prologue
    .line 58
    const-string v0, "ccef.dash_cd_s"

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static dashMs()J
    .registers 4

    .prologue
    .line 57
    const-string v0, "ccef.dash_s"

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static dashMult()F
    .registers 4

    .prologue
    .line 56
    const-string v0, "ccef.dash_mult"

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static eliteSentry(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 156
    if-nez p0, :cond_11

    const/4 v0, 0x0

    .line 157
    :goto_3
    if-eqz v0, :cond_1a

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v1, :cond_1a

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_10
    return v0

    .line 156
    :cond_11
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    goto :goto_3

    .line 157
    :cond_1a
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static forget(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 2

    .prologue
    .line 138
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->kept:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    return-void
.end method

.method static fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 408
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

.method static hold([JJJJ)Z
    .registers 14

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 77
    aget-wide v2, p0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_12

    aget-wide v2, p0, v0

    sub-long v2, p1, v2

    cmp-long v2, v2, p5

    if-lez v2, :cond_14

    :cond_12
    aput-wide p1, p0, v1

    .line 78
    :cond_14
    aput-wide p1, p0, v0

    .line 79
    aget-wide v2, p0, v1

    sub-long v2, p1, v2

    cmp-long v2, v2, p3

    if-gez v2, :cond_1f

    :goto_1e
    return v0

    :cond_1f
    move v0, v1

    goto :goto_1e
.end method

.method static holdFire(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Z
    .registers 10

    .prologue
    const/4 v8, 0x0

    .line 180
    :try_start_1
    iget-wide v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->nextShootAlowed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_b

    move v0, v8

    .line 185
    :goto_a
    return v0

    .line 181
    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    .line 182
    if-eqz v0, :cond_1f

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v1, :cond_1f

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v1

    if-nez v1, :cond_21

    :cond_1f
    move v0, v8

    goto :goto_a

    .line 183
    :cond_21
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->lock:[J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    const-wide/16 v4, 0x1f4

    const-wide/16 v6, 0x3e8

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModElite;->hold([JJJJ)Z
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2c} :catch_2e

    move-result v0

    goto :goto_a

    .line 184
    :catch_2e
    move-exception v0

    move v0, v8

    .line 185
    goto :goto_a
.end method

.method static keepClass(Lfr/testudo/spacecorsair/business/Element;I)V
    .registers 4

    .prologue
    .line 114
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->kept:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static keptClass(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 2

    .prologue
    .line 118
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->kept:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 119
    if-nez v0, :cond_c

    const/4 v0, -0x1

    :goto_b
    return v0

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_b
.end method

.method private static lockLine(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)V
    .registers 15

    .prologue
    .line 437
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_1d

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->lock:[J

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1d

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->lock:[J

    const/4 v3, 0x1

    aget-wide v2, v2, v3

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v0, v0, v2

    if-lez v0, :cond_1e

    .line 443
    :cond_1d
    :goto_1d
    return-void

    :cond_1e
    move-object v0, p0

    .line 438
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v11, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 439
    if-eqz v11, :cond_1d

    iget-boolean v0, v11, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_1d

    .line 440
    const/high16 v0, 0x3f800000    # 1.0f

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->lock:[J

    const/4 v4, 0x0

    aget-wide v4, v1, v4

    sub-long/2addr v2, v4

    long-to-float v1, v2

    const/high16 v2, 0x43fa0000    # 500.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 441
    const-string v0, "fx_police_lock_line_strip"

    const-string v1, "fx_beam"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, v11, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v11, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3da3d70a    # 0.08f

    const v8, 0x3d75c28f    # 0.06f

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3f0ccccd    # 0.55f

    mul-float/2addr v10, v12

    add-float/2addr v9, v10

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 442
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, v11, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, v11, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3e19999a    # 0.15f

    const v6, 0x3dcccccd    # 0.1f

    const/high16 v7, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v8, v12

    add-float/2addr v7, v8

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    goto :goto_1d
.end method

.method static over(Lfr/testudo/spacecorsair/business/Element;F)Z
    .registers 22

    .prologue
    .line 413
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModElite$S;

    .line 414
    if-eqz v2, :cond_12

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v3, :cond_14

    :cond_12
    const/4 v2, 0x0

    .line 432
    :goto_13
    return v2

    .line 416
    :cond_14
    :try_start_14
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object/from16 v0, p0

    if-ne v0, v3, :cond_21

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v3, :cond_21

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModElite;->cable(Lfr/testudo/spacecorsair/business/Element;)V

    .line 417
    :cond_21
    iget-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v3, :cond_2d

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v3

    if-nez v3, :cond_2f

    :cond_2d
    const/4 v2, 0x0

    goto :goto_13

    .line 418
    :cond_2f
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModElite;->lockLine(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)V

    .line 419
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x258

    rem-long v4, v2, v4

    .line 420
    const-wide/16 v2, 0x12c

    cmp-long v2, v4, v2

    if-gez v2, :cond_12e

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 421
    :goto_45
    const-wide/16 v2, 0x96

    rem-long v2, v4, v2

    const-wide/16 v4, 0x64

    cmp-long v2, v2, v4

    if-gez v2, :cond_133

    const/4 v2, 0x1

    move/from16 v17, v2

    .line 422
    :goto_52
    const/high16 v2, 0x42400000    # 48.0f

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 423
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move/from16 v0, p1

    neg-float v4, v0

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v6

    move/from16 v0, p1

    neg-float v6, v0

    const v7, 0x3d4ccccd    # 0.05f

    mul-float/2addr v6, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 424
    const-string v2, "fx_police_strobe_flare"

    const-string v3, "fx_core"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fx_police_strobe_soft"

    const-string v4, "fx_glow"

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 425
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3dcccccd    # 0.1f

    const v10, 0x3da3d70a    # 0.08f

    if-eqz v18, :cond_138

    if-eqz v17, :cond_138

    const/high16 v11, 0x3f800000    # 1.0f

    :goto_9f
    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 426
    if-eqz v18, :cond_cd

    if-eqz v17, :cond_cd

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x40266666    # 2.6f

    mul-float v9, v5, v3

    const v3, 0x40266666    # 2.6f

    mul-float v10, v5, v3

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3e19999a    # 0.15f

    const v14, 0x3dcccccd    # 0.1f

    const v15, 0x3f0ccccd    # 0.55f

    const/16 v16, 0x1

    move-object/from16 v6, v19

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 427
    :cond_cd
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const v6, 0x3df5c28f    # 0.12f

    mul-float v6, v6, p1

    move/from16 v0, p1

    neg-float v7, v0

    const v8, 0x3d4ccccd    # 0.05f

    mul-float/2addr v7, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 428
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const v8, 0x3df5c28f    # 0.12f

    const v9, 0x3eb33333    # 0.35f

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v18, :cond_13d

    if-eqz v17, :cond_13d

    const/high16 v11, 0x3f800000    # 1.0f

    :goto_fd
    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 429
    if-nez v18, :cond_12b

    if-eqz v17, :cond_12b

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v2, 0x40266666    # 2.6f

    mul-float v13, v5, v2

    const v2, 0x40266666    # 2.6f

    mul-float v6, v5, v2

    const/4 v7, 0x0

    const v8, 0x3e19999a    # 0.15f

    const v9, 0x3ecccccd    # 0.4f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const/4 v12, 0x1

    move-object/from16 v2, v19

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_12b
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_12b} :catch_141

    .line 430
    :cond_12b
    const/4 v2, 0x1

    goto/16 :goto_13

    .line 420
    :cond_12e
    const/4 v2, 0x0

    move/from16 v18, v2

    goto/16 :goto_45

    .line 421
    :cond_133
    const/4 v2, 0x0

    move/from16 v17, v2

    goto/16 :goto_52

    .line 425
    :cond_138
    const v11, 0x3e19999a    # 0.15f

    goto/16 :goto_9f

    .line 428
    :cond_13d
    const v11, 0x3e19999a    # 0.15f

    goto :goto_fd

    .line 431
    :catch_141
    move-exception v2

    .line 432
    const/4 v2, 0x0

    goto/16 :goto_13
.end method

.method static policeWave(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lfr/testudo/spacecorsair/business/player/PlayerShip;",
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/ennemis/Ennemis;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 193
    :try_start_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 194
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModElite;->eliteSentry(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 195
    const-string v0, "ELITE PURSUIT"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e99999a    # 0.3f

    const v3, 0x3e99999a    # 0.3f

    const/16 v4, 0xc80

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banner(Ljava/lang/String;FFFI)V

    .line 196
    const-string v0, "elite_siren"

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x9c4

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 197
    const-string v0, "elite pursuit"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_39} :catch_3a

    .line 203
    :cond_39
    :goto_39
    return-void

    .line 200
    :catch_3a
    move-exception v0

    goto :goto_39
.end method

.method static runs(FFFFFFF)Z
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 84
    sub-float v1, p2, p0

    sub-float v2, p3, p1

    .line 85
    mul-float v3, v1, v1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    .line 86
    mul-float v4, p6, p6

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_11

    .line 87
    :cond_10
    :goto_10
    return v0

    :cond_11
    mul-float/2addr v1, p4

    mul-float/2addr v2, p5

    add-float/2addr v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_10

    const/4 v0, 0x1

    goto :goto_10
.end method

.method static sizeCcef()F
    .registers 4

    .prologue
    .line 52
    const-string v0, "ccef.size_small"

    const v1, 0x3faccccd    # 1.35f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x40200000    # 2.5f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static sizeDestroyer()F
    .registers 4

    .prologue
    .line 51
    const-string v0, "police.size_destroyer"

    const v1, 0x3f8ccccd    # 1.1f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static sizeFrigate()F
    .registers 4

    .prologue
    .line 50
    const-string v0, "police.size_frigate"

    const v1, 0x3f933333    # 1.15f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static sizeMult(IZ)F
    .registers 5

    .prologue
    .line 69
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->sizeFrigate()F

    move-result v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->sizeDestroyer()F

    move-result v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->sizeCcef()F

    move-result v2

    invoke-static {p0, p1, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModElite;->sizeMult(IZFFF)F

    move-result v0

    return v0
.end method

.method static sizeMult(IZFFF)F
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 63
    if-nez p0, :cond_c

    move v0, p2

    .line 64
    :goto_4
    if-eqz p1, :cond_b

    if-eqz p0, :cond_a

    if-ne p0, v1, :cond_b

    :cond_a
    mul-float/2addr v0, p4

    .line 65
    :cond_b
    return v0

    .line 63
    :cond_c
    if-ne p0, v1, :cond_10

    move v0, p3

    goto :goto_4

    :cond_10
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_4
.end method

.method static slow(FJF)F
    .registers 7

    .prologue
    .line 92
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_a

    invoke-static {p0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    :cond_a
    return p3
.end method

.method private static stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z
    .registers 4

    .prologue
    .line 151
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->forceS5:Z

    if-nez v0, :cond_b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_d

    :cond_b
    const/4 v0, 0x1

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 12

    .prologue
    const/4 v4, 0x0

    const/high16 v10, 0x40c00000    # 6.0f

    const/4 v9, 0x0

    .line 346
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->testAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_15

    if-eqz p0, :cond_15

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-eqz v0, :cond_16

    .line 368
    :cond_15
    :goto_15
    return-void

    .line 347
    :cond_16
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->testAt:J

    .line 348
    const-string v0, "corsair_elite_flee"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 350
    const v3, 0x7f7fffff    # Float.MAX_VALUE

    .line 352
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    monitor-enter v1

    :try_start_28
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v6

    monitor-exit v1
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_56

    .line 353
    array-length v7, v6

    const/4 v0, 0x0

    move v5, v0

    move-object v2, v4

    :goto_37
    if-ge v5, v7, :cond_70

    aget-object v0, v6, v5

    .line 354
    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 355
    if-nez v0, :cond_59

    move-object v1, v4

    .line 356
    :goto_40
    if-eqz v1, :cond_109

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-eqz v1, :cond_109

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_109

    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v1, v1, v9

    if-gtz v1, :cond_62

    move v1, v3

    .line 353
    :goto_51
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    move v3, v1

    goto :goto_37

    .line 352
    :catchall_56
    move-exception v0

    :try_start_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw v0

    .line 355
    :cond_59
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModElite$S;

    goto :goto_40

    .line 357
    :cond_62
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v8, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    .line 358
    cmpg-float v8, v1, v3

    if-gez v8, :cond_109

    move-object v2, v0

    goto :goto_51

    .line 360
    :cond_70
    if-eqz v2, :cond_15

    .line 361
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v1, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v3, v0, v3

    .line 362
    const/high16 v0, 0x3f800000    # 1.0f

    mul-float v4, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move-object v0, v2

    .line 363
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    const/high16 v5, 0x44160000    # 600.0f

    add-float/2addr v0, v5

    sub-float/2addr v0, v4

    .line 364
    cmpl-float v5, v0, v9

    if-lez v5, :cond_af

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    div-float v6, v1, v4

    mul-float/2addr v6, v0

    div-float v7, v3, v4

    mul-float/2addr v0, v7

    invoke-virtual {v5, v6, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 365
    :cond_af
    :try_start_af
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->updateSapCoords()V
    :try_end_b2
    .catch Ljava/lang/Throwable; {:try_start_af .. :try_end_b2} :catch_107

    .line 366
    :goto_b2
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    div-float/2addr v1, v4

    mul-float/2addr v1, v10

    div-float/2addr v3, v4

    mul-float/2addr v3, v10

    invoke-virtual {v0, v1, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "elite test flee d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " range="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dashIn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v4, 0x0

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModElite$S;

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashReady:J

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sub-long/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V

    goto/16 :goto_15

    .line 365
    :catch_107
    move-exception v0

    goto :goto_b2

    :cond_109
    move v1, v3

    goto/16 :goto_51
.end method

.method static tetherCd()J
    .registers 4

    .prologue
    .line 55
    const-string v0, "police.tether_cd_s"

    const/high16 v1, 0x41700000    # 15.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static tetherMs()J
    .registers 4

    .prologue
    .line 54
    const-string v0, "police.tether_s"

    const/high16 v1, 0x40200000    # 2.5f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static tetherSlow()F
    .registers 4

    .prologue
    .line 53
    const-string v0, "police.tether_slow"

    const v1, 0x3f333333    # 0.7f

    const v2, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static tetherStep(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 16

    .prologue
    .line 278
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 279
    if-nez v0, :cond_5

    .line 300
    :cond_4
    :goto_4
    return-void

    .line 280
    :cond_5
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v1, :cond_28

    iget v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_28

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_28

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_28

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->tetherEnd:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_28

    if-eqz p0, :cond_28

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    if-eq v0, p0, :cond_2c

    .line 281
    :cond_28
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    goto :goto_4

    .line 284
    :cond_2c
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHit:Z

    if-nez v0, :cond_4

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHitAt:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_4

    .line 285
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHit:Z

    .line 286
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->tetherSlow()F

    move-result v0

    .line 287
    const-wide/16 v2, 0x0

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModElite;->tetherEnd:J

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    .line 288
    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareValue:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareDuree:I

    int-to-long v4, v3

    invoke-static {v2, v4, v5, v0}, Lfr/testudo/spacecorsair/mod/ModElite;->slow(FJF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareValue:F

    .line 289
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareDuree:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareDuree:I

    .line 290
    const/4 v0, 0x0

    move v14, v0

    :goto_60
    const/16 v0, 0xa

    if-ge v14, v0, :cond_b4

    .line 291
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v2

    double-to-float v4, v0

    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    double-to-float v1, v2

    const/high16 v2, 0x43fa0000    # 500.0f

    mul-float/2addr v1, v2

    add-float v5, v0, v1

    .line 292
    const-string v0, "fx_spark"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float/2addr v3, v5

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v4, v5

    const/high16 v5, 0x43820000    # 260.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f400000    # 0.75f

    const v10, 0x3ecccccd    # 0.4f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 293
    const v0, 0x3d23d70a    # 0.04f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 290
    add-int/lit8 v0, v14, 0x1

    move v14, v0

    goto :goto_60

    .line 295
    :cond_b4
    const-string v0, "fx_police_snag_spark"

    const-string v1, "fx_glow"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModElite;->fx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43a00000    # 320.0f

    const/high16 v6, 0x42b40000    # 90.0f

    const/high16 v7, 0x43480000    # 200.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f0ccccd    # 0.55f

    const v10, 0x3ecccccd    # 0.4f

    const v11, 0x3f733333    # 0.95f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 296
    const-string v0, "TETHERED"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3ecccccd    # 0.4f

    const v3, 0x3eb33333    # 0.35f

    invoke-static {p0, v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 297
    const-string v0, "hull_breach"

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3fcccccd    # 1.6f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 298
    const-string v0, "tether hit"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V

    goto/16 :goto_4
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    .line 241
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    add-long/2addr v2, v4

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    .line 243
    :try_start_b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModElite;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 244
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_15

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModElite;->tetherStep(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 245
    :cond_15
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_27

    if-eqz p0, :cond_27

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_27

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-eqz v2, :cond_28

    .line 261
    :cond_27
    :goto_27
    return-void

    .line 247
    :cond_28
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    monitor-enter v3
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_2b} :catch_48

    :try_start_2b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v6

    monitor-exit v3
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_45

    .line 248
    :try_start_36
    array-length v7, v6

    const/4 v2, 0x0

    move v5, v2

    :goto_39
    if-ge v5, v7, :cond_27

    aget-object v2, v6, v5

    .line 249
    check-cast v2, Lfr/testudo/spacecorsair/business/Element;
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_3f} :catch_48

    .line 250
    if-nez v2, :cond_4a

    .line 248
    :cond_41
    :goto_41
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_39

    .line 247
    :catchall_45
    move-exception v2

    :try_start_46
    monitor-exit v3
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    :try_start_47
    throw v2

    .line 258
    :catch_48
    move-exception v2

    goto :goto_27

    .line 251
    :cond_4a
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfr/testudo/spacecorsair/mod/ModElite$S;

    .line 252
    if-eqz v3, :cond_41

    .line 253
    iget-boolean v4, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_41

    iget v4, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v8, 0x0

    cmpg-float v4, v4, v8

    if-lez v4, :cond_41

    .line 254
    iget-boolean v4, v3, Lfr/testudo/spacecorsair/mod/ModElite$S;->artDone:Z

    if-nez v4, :cond_6e

    instance-of v4, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v4, :cond_6e

    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v4, v0

    invoke-static {v4, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->art(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/mod/ModElite$S;)V

    .line 255
    :cond_6e
    invoke-static {v2, v3, p1, p2}, Lfr/testudo/spacecorsair/mod/ModElite;->trailSample(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;J)V

    .line 256
    iget-boolean v4, v3, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v4, :cond_41

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v4, :cond_41

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->stage5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;)Z

    move-result v4

    if-eqz v4, :cond_41

    instance-of v4, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v4, :cond_41

    check-cast v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModElite;->tryTether(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/mod/ModElite$S;)V
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_88} :catch_48

    goto :goto_41
.end method

.method private static trailSample(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModElite$S;J)V
    .registers 12

    .prologue
    const-wide/16 v6, 0x0

    .line 372
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-nez v0, :cond_7

    .line 385
    :cond_6
    :goto_6
    return-void

    .line 373
    :cond_7
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->speed()F

    move-result v1

    mul-float/2addr v0, v1

    .line 374
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 375
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->dashLeft:J

    cmp-long v2, v2, v6

    if-gtz v2, :cond_35

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_52

    :cond_35
    const/4 v0, 0x1

    .line 376
    :goto_36
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->trailAcc:J

    add-long/2addr v2, p2

    iput-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->trailAcc:J

    .line 377
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->trailAcc:J

    const-wide/16 v4, 0x2d

    cmp-long v1, v2, v4

    if-ltz v1, :cond_6

    .line 378
    iput-wide v6, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->trailAcc:J

    .line 379
    if-nez v0, :cond_54

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    if-lez v0, :cond_6

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    goto :goto_6

    .line 375
    :cond_52
    const/4 v0, 0x0

    goto :goto_36

    .line 380
    :cond_54
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tx:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v2, v0, v1

    .line 381
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ty:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v2, v0, v1

    .line 382
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tr:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    aput v2, v0, v1

    .line 383
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x6

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    .line 384
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_6

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    goto :goto_6
.end method

.method private static tryTether(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/mod/ModElite$S;)V
    .registers 9

    .prologue
    .line 264
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    iget-wide v2, p2, Lfr/testudo/spacecorsair/mod/ModElite$S;->tetherReady:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_13

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    if-ne v0, p0, :cond_13

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_14

    .line 275
    :cond_13
    :goto_13
    return-void

    .line 265
    :cond_14
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModView;->outside(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 266
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    iget v1, p1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_13

    .line 267
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->tetherCd()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p2, Lfr/testudo/spacecorsair/mod/ModElite$S;->tetherReady:J

    .line 268
    sput-object p1, Lfr/testudo/spacecorsair/mod/ModElite;->tether:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 269
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherOn:Lfr/testudo/spacecorsair/business/Element;

    .line 270
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHit:Z

    .line 271
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->clock:J

    const-wide/16 v2, 0xfa

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHitAt:J

    .line 272
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherHitAt:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->tetherMs()J

    move-result-wide v2

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModElite;->tetherEnd:J

    .line 273
    const-string v0, "wpn_rail"

    const v1, 0x3f19999a    # 0.6f

    const/high16 v2, 0x3fc00000    # 1.5f

    const-wide/16 v4, 0x12c

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 274
    const-string v0, "tether fired"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V

    goto :goto_13
.end method

.method static under(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 20

    .prologue
    .line 389
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModElite;->sentries:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lfr/testudo/spacecorsair/mod/ModElite$S;

    .line 390
    if-eqz v16, :cond_20

    move-object/from16 v0, v16

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    if-eqz v1, :cond_20

    move-object/from16 v0, v16

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    if-eqz v1, :cond_20

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_21

    .line 402
    :cond_20
    :goto_20
    return-void

    .line 392
    :cond_21
    :try_start_21
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v18

    .line 393
    if-eqz v18, :cond_20

    move-object/from16 v0, v18

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v1, :cond_20

    move-object/from16 v0, v18

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_20

    .line 394
    const/4 v1, 0x1

    move/from16 v17, v1

    :goto_36
    move-object/from16 v0, v16

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tn:I

    move/from16 v0, v17

    if-gt v0, v1, :cond_20

    .line 395
    move-object/from16 v0, v16

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ti:I

    sub-int v1, v1, v17

    rem-int/lit8 v1, v1, 0x6

    add-int/lit8 v1, v1, 0x6

    rem-int/lit8 v6, v1, 0x6

    .line 396
    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, v17

    int-to-float v3, v0

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    mul-float v10, v1, v2

    .line 397
    move-object/from16 v0, v18

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tx:[F

    aget v2, v2, v6

    move-object/from16 v0, v16

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ty:[F

    aget v3, v3, v6

    move-object/from16 v0, v18

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v18

    iget-object v5, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, v16

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tr:[F

    aget v6, v7, v6

    const/high16 v7, 0x3e800000    # 0.25f

    const v8, 0x3f666666    # 0.9f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static/range {v1 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V
    :try_end_8e
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_8e} :catch_93

    .line 394
    add-int/lit8 v1, v17, 0x1

    move/from16 v17, v1

    goto :goto_36

    .line 399
    :catch_93
    move-exception v1

    goto :goto_20
.end method
