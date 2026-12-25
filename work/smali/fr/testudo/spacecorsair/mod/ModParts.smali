.class public final Lfr/testudo/spacecorsair/mod/ModParts;
.super Ljava/lang/Object;
.source "ModParts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModParts$S;
    }
.end annotation


# static fields
.field static final BREATHE:F = 0.05f

.field static final CLOSE_MS:F = 500.0f

.field static final COVER:I = 0x3

.field static final CUT:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final DILATE:I = 0x6

.field static final DILATE_K:F = 0.18f

.field static final DILATE_MS:J = 0x1a4L

.field static final FIRE_HOLD_MS:J = 0x28aL

.field static final FLEX:I = 0x5

.field static final FLEX_DEG:F = 9.0f

.field static final FLUTTER_DEG:F = 3.0f

.field static final GIMBAL:I = 0x1

.field static final GIMBAL_GAIN:F = 0.08f

.field static final GIMBAL_MAX:F = 8.0f

.field static final GLOW:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final HATCH:I = 0x2

.field static final LAUNCH_HOLD_MS:J = 0x708L

.field private static final NONE:[F

.field static final OPEN_MS:F = 180.0f

.field static final PLATE:I = 0x4

.field private static final PLATE_ART:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PLATE_DEG:F = 7.0f

.field static final RECOIL:I = 0x0

.field static final RECOIL_MS:J = 0xaaL

.field private static final RES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final RING_FULL:F = 300.0f

.field static final RING_IDLE:F = 25.0f

.field static final ROW:I = 0x8

.field static final SHIELD_HOLD_MS:J = 0x258L

.field static final SKILL_HOLD_MS:J = 0x640L

.field static final SLIDE:I = 0x9

.field static final SPIN:I = 0x8

.field private static final ST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModParts$S;",
            ">;"
        }
    .end annotation
.end field

.field static final STAGGER_MS:J = 0x2dL

.field static final STATIC:I = 0xa

.field static final SWAY:I = 0x7

.field static final SWAY_BOOST_DEG:F = 4.0f

.field static final SWAY_DEG:F = 3.0f

.field static final SWIVEL_DEG:F = 15.0f

.field static final T:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final TILT:F = 0.06f

.field static final T_BOOST:I = 0x2

.field static final T_DOOM:I = 0x10

.field static final T_FIRE:I = 0x1

.field static final T_HARVEST:I = 0x200

.field static final T_IDLE:I = 0x8

.field static final T_LAUNCH:I = 0x40

.field static final T_SHIELD:I = 0x20

.field static final T_SKILL:I = 0x4

.field static final T_SPEED:I = 0x80

.field static final T_TURN:I = 0x100

.field private static bsp:F

.field private static bw:F

.field private static bx:F

.field private static by:F

.field private static final c0:Lfr/testudo/spacecorsair/engine/Vector2;

.field static volatile skillAt:J

.field private static final tv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tv2:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static tx:Lfr/testudo/spacecorsair/display/Texture;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/16 v6, 0x40

    const/16 v5, 0x50

    const/16 v4, 0x48

    const/4 v3, 0x0

    const/4 v7, 0x3

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->CUT:Ljava/util/HashMap;

    .line 57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "monolith"

    new-array v2, v5, [F

    fill-array-data v2, :array_2b6

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "tempest"

    new-array v2, v5, [F

    fill-array-data v2, :array_35a

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "imperator"

    const/16 v2, 0x58

    new-array v2, v2, [F

    fill-array-data v2, :array_3fe

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "wraith"

    const/16 v2, 0x60

    new-array v2, v2, [F

    fill-array-data v2, :array_4b2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "bastille"

    const/16 v2, 0x60

    new-array v2, v2, [F

    fill-array-data v2, :array_576

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    const/16 v2, 0x78

    new-array v2, v2, [F

    fill-array-data v2, :array_63a

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "leviathan"

    new-array v2, v4, [F

    fill-array-data v2, :array_72e

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "moth"

    const/16 v2, 0x88

    new-array v2, v2, [F

    fill-array-data v2, :array_7c2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_spartan"

    const/16 v2, 0x88

    new-array v2, v2, [F

    fill-array-data v2, :array_8d6

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "spartan_capital_1"

    new-array v2, v4, [F

    fill-array-data v2, :array_9ea

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "spartan_capital_1_stage2"

    new-array v2, v4, [F

    fill-array-data v2, :array_a7e

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "crimson_throne"

    new-array v2, v6, [F

    fill-array-data v2, :array_b12

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "crimson_throne_stage1"

    const/16 v2, 0x38

    new-array v2, v2, [F

    fill-array-data v2, :array_b96

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "crimson_throne_stage5"

    new-array v2, v6, [F

    fill-array-data v2, :array_c0a

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_reaver"

    new-array v2, v5, [F

    fill-array-data v2, :array_c8e

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "secret_ironclad"

    new-array v2, v6, [F

    fill-array-data v2, :array_d32

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_ironclad"

    new-array v2, v5, [F

    fill-array-data v2, :array_db6

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_kretari"

    new-array v2, v4, [F

    fill-array-data v2, :array_e5a

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "kretari_battleship_1"

    new-array v2, v6, [F

    fill-array-data v2, :array_eee

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_varn"

    const/16 v2, 0x68

    new-array v2, v2, [F

    fill-array-data v2, :array_f72

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_helion"

    const/16 v2, 0x78

    new-array v2, v2, [F

    fill-array-data v2, :array_1046

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_warden"

    const/16 v2, 0x90

    new-array v2, v2, [F

    fill-array-data v2, :array_113a

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "helion_titan_1"

    new-array v2, v4, [F

    fill-array-data v2, :array_125e

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "warden_titan_1"

    new-array v2, v5, [F

    fill-array-data v2, :array_12f2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v2, "crimson_throne_stage4"

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v4, "crimson_throne_stage5"

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    new-array v1, v7, [F

    fill-array-data v1, :array_1396

    new-array v2, v7, [F

    fill-array-data v2, :array_13a0

    new-array v4, v7, [F

    fill-array-data v4, :array_13aa

    .line 371
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_17b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v6, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17b

    .line 372
    :cond_18d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "monolith"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "leviathan"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "cap_spartan"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "secret_reaver"

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    new-array v0, v7, [F

    fill-array-data v0, :array_13b4

    new-array v2, v7, [F

    fill-array-data v2, :array_13be

    new-array v5, v7, [F

    fill-array-data v5, :array_13c8

    .line 377
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v7, "cap_kretari"

    invoke-virtual {v6, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v7, "kretari_battleship_1"

    invoke-virtual {v6, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v6, "cap_helion"

    invoke-virtual {v0, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v6, "helion_titan_1"

    invoke-virtual {v0, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "cap_reaver"

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "crimson_throne"

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "crimson_throne_stage1"

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "crimson_throne_stage5"

    invoke-virtual {v0, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "crimson_throne_stage4"

    invoke-virtual {v0, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "cap_warden"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "warden_titan_1"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_20f
    :goto_20f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 390
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    move v2, v3

    move v4, v3

    .line 392
    :goto_223
    add-int/lit8 v6, v2, 0x8

    array-length v7, v1

    if-gt v6, v7, :cond_234

    aget v6, v1, v2

    float-to-int v6, v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_231

    add-int/lit8 v4, v4, 0x1

    :cond_231
    add-int/lit8 v2, v2, 0x8

    goto :goto_223

    .line 393
    :cond_234
    if-eqz v4, :cond_20f

    .line 394
    new-array v6, v4, [Ljava/lang/String;

    move v2, v3

    .line 395
    :goto_239
    if-ge v2, v4, :cond_25e

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "_part"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v2

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_239

    .line 396
    :cond_25e
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->CUT:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20f

    .line 401
    :cond_26a
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->PLATE_ART:Ljava/util/HashMap;

    .line 403
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->PLATE_ART:Ljava/util/HashMap;

    const-string v1, "secret_ironclad"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "secret_ironclad_armoured"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "secret_ironclad_stripped"

    aput-object v5, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->NONE:[F

    .line 407
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    .line 544
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    .line 545
    const-wide/32 v0, -0x1869f

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    .line 583
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 57
    nop

    :array_2b6
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efd566d    # 0.4948f
        0x3e84c2f8    # 0.2593f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3efd566d    # 0.4948f
        0x3e84c2f8    # 0.2593f
        0x0
        0x3f800000    # 1.0f
        0x3eb7e910    # 0.3592f
        0x3f0e353f    # 0.5555f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3eb7e910    # 0.3592f
        0x3f0e353f    # 0.5555f
        0x0
        0x3f800000    # 1.0f
        0x3f22b6ae    # 0.6356f
        0x3f0e353f    # 0.5555f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3f22b6ae    # 0.6356f
        0x3f0e353f    # 0.5555f
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3ec7ef9e    # 0.3905f
        0x3ed096bc    # 0.4074f
        0x3ccccccd    # 0.025f
        0x3d3851ec    # 0.045f
        0x3ec7ef9e    # 0.3905f
        0x3ed096bc    # 0.4074f
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3f1c0831    # 0.6095f
        0x3ed096bc    # 0.4074f
        0x3ccccccd    # 0.025f
        0x3d3851ec    # 0.045f
        0x3f1c0831    # 0.6095f
        0x3ed096bc    # 0.4074f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ebbe76d    # 0.367f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ebbe76d    # 0.367f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3edcac08    # 0.431f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3edcac08    # 0.431f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f000000    # 0.5f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f000000    # 0.5f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f11eb85    # 0.57f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f11eb85    # 0.57f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f224dd3    # 0.634f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f224dd3    # 0.634f
        0x3f675f70    # 0.9038f
    .end array-data

    .line 69
    :array_35a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efa9fbe    # 0.4895f
        0x3ebad42c    # 0.3649f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3efa9fbe    # 0.4895f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3eb4af4f    # 0.3529f
        0x3f204817    # 0.6261f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3eb4af4f    # 0.3529f
        0x3f204817    # 0.6261f
        0x0
        0x3f800000    # 1.0f
        0x3f219ce0    # 0.6313f
        0x3f204817    # 0.6261f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3f219ce0    # 0.6313f
        0x3f204817    # 0.6261f
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x3f000000    # 0.5f
        0x3f1020c5    # 0.563f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3f1020c5    # 0.563f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eb5c28f    # 0.355f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eb5c28f    # 0.355f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed47ae1    # 0.415f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ed47ae1    # 0.415f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef126e9    # 0.471f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ef126e9    # 0.471f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f076c8b    # 0.529f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f076c8b    # 0.529f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f15c28f    # 0.585f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f15c28f    # 0.585f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f251eb8    # 0.645f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f251eb8    # 0.645f
        0x3f66b50b    # 0.9012f
    .end array-data

    .line 81
    :array_3fe
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f014e3c    # 0.5051f
        0x3e95c28f    # 0.2925f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3f014e3c    # 0.5051f
        0x3e95c28f    # 0.2925f
        0x0
        0x3f800000    # 1.0f
        0x3ecbd3c3    # 0.3981f
        0x3eea71de    # 0.4579f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3ecbd3c3    # 0.3981f
        0x3eea71de    # 0.4579f
        0x0
        0x3f800000    # 1.0f
        0x3f1cb924    # 0.6122f
        0x3eea71de    # 0.4579f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3f1cb924    # 0.6122f
        0x3eea71de    # 0.4579f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e83afb8    # 0.2572f
        0x3ee10625    # 0.4395f
        0x3d0f5c29    # 0.035f
        0x3d75c28f    # 0.06f
        0x3e930be1    # 0.2872f
        0x3ecc8b44    # 0.3995f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f3e2824    # 0.7428f
        0x3ee10625    # 0.4395f
        0x3d0f5c29    # 0.035f
        0x3d75c28f    # 0.06f
        0x3f367a10    # 0.7128f
        0x3ecc8b44    # 0.3995f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3eceb1c4    # 0.4037f
        0x3e3126e9    # 0.173f
        0x3ca3d70a    # 0.02f
        0x3cd4fdf4    # 0.026f
        0x3eceb1c4    # 0.4037f
        0x3e3126e9    # 0.173f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f18a71e    # 0.5963f
        0x3e3126e9    # 0.173f
        0x3ca3d70a    # 0.02f
        0x3cd4fdf4    # 0.026f
        0x3f18a71e    # 0.5963f
        0x3e3126e9    # 0.173f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed2f1aa    # 0.412f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ed2f1aa    # 0.412f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef126e9    # 0.471f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ef126e9    # 0.471f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f072b02    # 0.528f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f072b02    # 0.528f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1645a2    # 0.587f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f1645a2    # 0.587f
        0x3f6617c2    # 0.8988f
    .end array-data

    .line 94
    :array_4b2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efcfaad    # 0.4941f
        0x3eb63886    # 0.3559f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3efcfaad    # 0.4941f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3ea902de    # 0.3301f
        0x3f0dd2f2    # 0.554f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3ea902de    # 0.3301f
        0x3f0dd2f2    # 0.554f
        0x0
        0x3f800000    # 1.0f
        0x3f2b7e91    # 0.6699f
        0x3f0dd2f2    # 0.554f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3f2b7e91    # 0.6699f
        0x3f0dd2f2    # 0.554f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3ef6c8b4    # 0.482f
        0x3cc49ba6    # 0.024f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3ef6c8b4    # 0.482f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e81ff2e    # 0.2539f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3e8c3c9f    # 0.2739f
        0x3f045a1d    # 0.517f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f3f0069    # 0.7461f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3f39e1b1    # 0.7261f
        0x3f045a1d    # 0.517f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eb95810    # 0.362f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eb95810    # 0.362f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed1eb85    # 0.41f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ed1eb85    # 0.41f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eeb020c    # 0.459f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eeb020c    # 0.459f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0a7efa    # 0.541f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f0a7efa    # 0.541f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f170a3d    # 0.59f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f170a3d    # 0.59f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2353f8    # 0.638f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2353f8    # 0.638f
        0x3f636113    # 0.8882f
    .end array-data

    .line 108
    :array_576
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3effbe77    # 0.4995f
        0x3e95f6fd    # 0.2929f
        0x3d02a993    # 0.0319f
        0x3d02a993    # 0.0319f
        0x3effbe77    # 0.4995f
        0x3e95f6fd    # 0.2929f
        0x0
        0x3f800000    # 1.0f
        0x3ea84b5e    # 0.3287f
        0x3f14bc6a    # 0.581f
        0x3d15182b    # 0.0364f
        0x3d15182b    # 0.0364f
        0x3ea84b5e    # 0.3287f
        0x3f14bc6a    # 0.581f
        0x0
        0x3f800000    # 1.0f
        0x3f2b98c8    # 0.6703f
        0x3f14bc6a    # 0.581f
        0x3d15182b    # 0.0364f
        0x3d15182b    # 0.0364f
        0x3f2b98c8    # 0.6703f
        0x3f14bc6a    # 0.581f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3ed6872b    # 0.419f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3ed6872b    # 0.419f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3ecb4396    # 0.397f
        0x3edfbe77    # 0.437f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3ecb4396    # 0.397f
        0x3edfbe77    # 0.437f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f1a5e35    # 0.603f
        0x3edfbe77    # 0.437f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3f1a5e35    # 0.603f
        0x3edfbe77    # 0.437f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ea24dd3    # 0.317f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ea24dd3    # 0.317f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ebd70a4    # 0.37f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ebd70a4    # 0.37f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eda9fbe    # 0.427f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f12b021    # 0.573f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2147ae    # 0.63f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2147ae    # 0.63f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2ed917    # 0.683f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2ed917    # 0.683f
        0x3f604ea5    # 0.8762f
    .end array-data

    .line 122
    :array_63a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3eb61134    # 0.3556f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3eb61134    # 0.3556f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3eb61134    # 0.3556f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3eb61134    # 0.3556f
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3efb22d1    # 0.4905f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3efb22d1    # 0.4905f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3efb22d1    # 0.4905f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3efb22d1    # 0.4905f
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3f2703b0    # 0.6524f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3f2703b0    # 0.6524f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3f2703b0    # 0.6524f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3f2703b0    # 0.6524f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3edd2f1b    # 0.432f
        0x3e0f5c29    # 0.14f
        0x3d0f5c29    # 0.035f
        0x3dae147b    # 0.085f
        0x3eeb851f    # 0.46f
        0x3e666666    # 0.225f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3f116873    # 0.568f
        0x3e0f5c29    # 0.14f
        0x3d0f5c29    # 0.035f
        0x3dae147b    # 0.085f
        0x3f0a3d71    # 0.54f
        0x3e666666    # 0.225f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec18937    # 0.378f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3ec18937    # 0.378f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3eda9fbe    # 0.427f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef3b646    # 0.476f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3ef3b646    # 0.476f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0624dd    # 0.524f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f0624dd    # 0.524f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f12b021    # 0.573f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1f3b64    # 0.622f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f1f3b64    # 0.622f
        0x3f6710cb    # 0.9026f
    .end array-data

    .line 139
    :array_72e
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3ee978d5    # 0.456f
        0x3d6978d5    # 0.057f
        0x3c75c28f    # 0.015f
        0x3d3851ec    # 0.045f
        0x3eef9db2    # 0.468f
        0x3dcccccd    # 0.1f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3f0b4396    # 0.544f
        0x3d6978d5    # 0.057f
        0x3c75c28f    # 0.015f
        0x3d3851ec    # 0.045f
        0x3f083127    # 0.532f
        0x3dcccccd    # 0.1f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3eda9fbe    # 0.427f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3eda9fbe    # 0.427f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3eda9fbe    # 0.427f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3eda9fbe    # 0.427f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f12a993    # 0.5729f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3f12a993    # 0.5729f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3f12a993    # 0.5729f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3f12a993    # 0.5729f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f2b923a    # 0.6702f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3f2b923a    # 0.6702f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3f2b923a    # 0.6702f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3f2b923a    # 0.6702f
        0x40000000    # 2.0f
        0x41800000    # 16.0f
        0x3f000000    # 0.5f
        0x3f3d013b    # 0.7383f
        0x3cb43958    # 0.022f
        0x3cd4fdf4    # 0.026f
        0x3f000000    # 0.5f
        0x3f3d013b    # 0.7383f
    .end array-data

    .line 150
    :array_7c2
    .array-data 4
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3e8cbfb1    # 0.2749f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3e8cbfb1    # 0.2749f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3e8cbfb1    # 0.2749f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3e8cbfb1    # 0.2749f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3ed6872b    # 0.419f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3ed6872b    # 0.419f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3ed6872b    # 0.419f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3ed6872b    # 0.419f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3f126e98    # 0.572f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3f126e98    # 0.572f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3f126e98    # 0.572f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3f126e98    # 0.572f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3e1eb852    # 0.155f
        0x3f50a3d7    # 0.815f
        0x3d23d70a    # 0.04f
        0x3d99999a    # 0.075f
        0x3e3d70a4    # 0.185f
        0x3f3eb852    # 0.745f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3f5851ec    # 0.845f
        0x3f50a3d7    # 0.815f
        0x3d23d70a    # 0.04f
        0x3d99999a    # 0.075f
        0x3f50a3d7    # 0.815f
        0x3f3eb852    # 0.745f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3e8cbfb1    # 0.2749f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3e8cbfb1    # 0.2749f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3edfbe77    # 0.437f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3edfbe77    # 0.437f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3f195810    # 0.599f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3f195810    # 0.599f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec39581    # 0.382f
        0x3f604189    # 0.876f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ec39581    # 0.382f
        0x3f5a1cac    # 0.852f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f65a1cb    # 0.897f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3eda9fbe    # 0.427f
        0x3f5f7cee    # 0.873f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef1a9fc    # 0.472f
        0x3f6bc6a8    # 0.921f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ef1a9fc    # 0.472f
        0x3f65a1cb    # 0.897f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0624dd    # 0.524f
        0x3f6bc6a8    # 0.921f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f0624dd    # 0.524f
        0x3f65a1cb    # 0.897f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f65a1cb    # 0.897f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f12b021    # 0.573f
        0x3f5f7cee    # 0.873f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1d2f1b    # 0.614f
        0x3f604189    # 0.876f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f1d2f1b    # 0.614f
        0x3f5a1cac    # 0.852f
    .end array-data

    .line 169
    :array_8d6
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3ebad42c    # 0.3649f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3ebad42c    # 0.3649f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3ef22d0e    # 0.473f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3ef22d0e    # 0.473f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3f195810    # 0.599f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3f195810    # 0.599f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3f195810    # 0.599f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3f195810    # 0.599f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3f4089a0    # 0.7521f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3f4089a0    # 0.7521f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3f4089a0    # 0.7521f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3f4089a0    # 0.7521f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3f204817    # 0.6261f
        0x3d0f5c29    # 0.035f
        0x3d23d70a    # 0.04f
        0x3f000000    # 0.5f
        0x3f204817    # 0.6261f
        0x40800000    # 4.0f
        0x42100000    # 36.0f
        0x3eac56d6    # 0.3366f
        0x3f0b851f    # 0.545f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3eb923a3    # 0.3616f
        0x3f0b851f    # 0.545f
        0x40800000    # 4.0f
        0x42100000    # 36.0f
        0x3f29d495    # 0.6634f
        0x3f0b851f    # 0.545f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f236e2f    # 0.6384f
        0x3f0b851f    # 0.545f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ea872b0    # 0.329f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ea872b0    # 0.329f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec5a1cb    # 0.386f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ec5a1cb    # 0.386f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ee2d0e5    # 0.443f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ee2d0e5    # 0.443f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0e978d    # 0.557f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f0e978d    # 0.557f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1d2f1b    # 0.614f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f1d2f1b    # 0.614f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2bc6a8    # 0.671f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f2bc6a8    # 0.671f
        0x3f5ef9db    # 0.871f
    .end array-data

    .line 188
    :array_9ea
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efef9db    # 0.498f
        0x3e800000    # 0.25f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3efef9db    # 0.498f
        0x3e800000    # 0.25f
        0x0
        0x3f800000    # 1.0f
        0x3ec3126f    # 0.381f
        0x3f0f5c29    # 0.56f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3ec3126f    # 0.381f
        0x3f0f5c29    # 0.56f
        0x0
        0x3f800000    # 1.0f
        0x3f1d70a4    # 0.615f
        0x3f0f5c29    # 0.56f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f1d70a4    # 0.615f
        0x3f0f5c29    # 0.56f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e970a3d    # 0.295f
        0x3eeb020c    # 0.459f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e970a3d    # 0.295f
        0x3eeb020c    # 0.459f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f347ae1    # 0.705f
        0x3eeb020c    # 0.459f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f347ae1    # 0.705f
        0x3eeb020c    # 0.459f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e970a3d    # 0.295f
        0x3f251eb8    # 0.645f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e970a3d    # 0.295f
        0x3f251eb8    # 0.645f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f347ae1    # 0.705f
        0x3f251eb8    # 0.645f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f347ae1    # 0.705f
        0x3f251eb8    # 0.645f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eac8b44    # 0.337f
        0x3f5d70a4    # 0.865f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3eac8b44    # 0.337f
        0x3f4b020c    # 0.793f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f29ba5e    # 0.663f
        0x3f5d70a4    # 0.865f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3f29ba5e    # 0.663f
        0x3f4b020c    # 0.793f
    .end array-data

    .line 199
    :array_a7e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e851eb8    # 0.26f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f000000    # 0.5f
        0x3e851eb8    # 0.26f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3ec10625    # 0.377f
        0x3f126e98    # 0.572f
        0x0
        0x3f800000    # 1.0f
        0x3f1ef9db    # 0.621f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f1ef9db    # 0.621f
        0x3f126e98    # 0.572f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e8bc6a8    # 0.273f
        0x3ef020c5    # 0.469f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e8bc6a8    # 0.273f
        0x3ef020c5    # 0.469f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f3a1cac    # 0.727f
        0x3ef020c5    # 0.469f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f3a1cac    # 0.727f
        0x3ef020c5    # 0.469f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e8bc6a8    # 0.273f
        0x3f276c8b    # 0.654f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e8bc6a8    # 0.273f
        0x3f276c8b    # 0.654f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f3a1cac    # 0.727f
        0x3f276c8b    # 0.654f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f3a1cac    # 0.727f
        0x3f276c8b    # 0.654f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eab020c    # 0.334f
        0x3f600000    # 0.875f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3eab020c    # 0.334f
        0x3f4d9168    # 0.803f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2a7efa    # 0.666f
        0x3f600000    # 0.875f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3f2a7efa    # 0.666f
        0x3f4d9168    # 0.803f
    .end array-data

    .line 210
    :array_b12
    .array-data 4
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f0020c5    # 0.5005f
        0x3df9db23    # 0.122f
        0x3d0f5c29    # 0.035f
        0x3ca3d70a    # 0.02f
        0x3f0020c5    # 0.5005f
        0x3df9db23    # 0.122f
        0x0
        0x3f800000    # 1.0f
        0x3ec1cac1    # 0.3785f
        0x3ea85879    # 0.3288f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec1cac1    # 0.3785f
        0x3ea85879    # 0.3288f
        0x0
        0x3f800000    # 1.0f
        0x3f1f5c29    # 0.6225f
        0x3ea85879    # 0.3288f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1f5c29    # 0.6225f
        0x3ea85879    # 0.3288f
        0x0
        0x3f800000    # 1.0f
        0x3ebc6a7f    # 0.368f
        0x3eeee632    # 0.4666f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ebc6a7f    # 0.368f
        0x3eeee632    # 0.4666f
        0x0
        0x3f800000    # 1.0f
        0x3f220c4a    # 0.633f
        0x3eeee632    # 0.4666f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f220c4a    # 0.633f
        0x3eeee632    # 0.4666f
        0x0
        0x3f800000    # 1.0f
        0x3ebc6a7f    # 0.368f
        0x3f367382    # 0.7127f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ebc6a7f    # 0.368f
        0x3f367382    # 0.7127f
        0x0
        0x3f800000    # 1.0f
        0x3f220c4a    # 0.633f
        0x3f367382    # 0.7127f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f220c4a    # 0.633f
        0x3f367382    # 0.7127f
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f0020c5    # 0.5005f
        0x3f10a3d7    # 0.565f
        0x3d4ccccd    # 0.05f
        0x3d23d70a    # 0.04f
        0x3f0020c5    # 0.5005f
        0x3f10a3d7    # 0.565f
    .end array-data

    .line 220
    :array_b96
    .array-data 4
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f000000    # 0.5f
        0x3e074539    # 0.1321f
        0x3d0f5c29    # 0.035f
        0x3ca3d70a    # 0.02f
        0x3f000000    # 0.5f
        0x3e074539    # 0.1321f
        0x0
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e812d77    # 0.2523f
        0x3c89a027    # 0.0168f
        0x3c89a027    # 0.0168f
        0x3f000000    # 0.5f
        0x3e812d77    # 0.2523f
        0x0
        0x3f800000    # 1.0f
        0x3ec154ca    # 0.3776f
        0x3eb089a0    # 0.3448f
        0x3ca0902e    # 0.0196f
        0x3ca0902e    # 0.0196f
        0x3ec154ca    # 0.3776f
        0x3eb089a0    # 0.3448f
        0x0
        0x3f800000    # 1.0f
        0x3f1e703b    # 0.6189f
        0x3eb089a0    # 0.3448f
        0x3ca0902e    # 0.0196f
        0x3ca0902e    # 0.0196f
        0x3f1e703b    # 0.6189f
        0x3eb089a0    # 0.3448f
        0x0
        0x3f800000    # 1.0f
        0x3ec154ca    # 0.3776f
        0x3eee147b    # 0.465f
        0x3ca0902e    # 0.0196f
        0x3ca0902e    # 0.0196f
        0x3ec154ca    # 0.3776f
        0x3eee147b    # 0.465f
        0x0
        0x3f800000    # 1.0f
        0x3f1e703b    # 0.6189f
        0x3eee147b    # 0.465f
        0x3ca0902e    # 0.0196f
        0x3ca0902e    # 0.0196f
        0x3f1e703b    # 0.6189f
        0x3eee147b    # 0.465f
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f000000    # 0.5f
        0x3f1374bc    # 0.576f
        0x3d4ccccd    # 0.05f
        0x3d23d70a    # 0.04f
        0x3f000000    # 0.5f
        0x3f1374bc    # 0.576f
    .end array-data

    .line 229
    :array_c0a
    .array-data 4
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f000000    # 0.5f
        0x3e135a86    # 0.1439f
        0x3d0f5c29    # 0.035f
        0x3ccccccd    # 0.025f
        0x3f000000    # 0.5f
        0x3e135a86    # 0.1439f
        0x0
        0x3f800000    # 1.0f
        0x3ebd566d    # 0.3698f
        0x3eaccccd    # 0.3375f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3ebd566d    # 0.3698f
        0x3eaccccd    # 0.3375f
        0x0
        0x3f800000    # 1.0f
        0x3f2154ca    # 0.6302f
        0x3eaccccd    # 0.3375f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3f2154ca    # 0.6302f
        0x3eaccccd    # 0.3375f
        0x0
        0x3f800000    # 1.0f
        0x3ebd566d    # 0.3698f
        0x3eea3055    # 0.4574f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3ebd566d    # 0.3698f
        0x3eea3055    # 0.4574f
        0x0
        0x3f800000    # 1.0f
        0x3f2154ca    # 0.6302f
        0x3eea3055    # 0.4574f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3f2154ca    # 0.6302f
        0x3eea3055    # 0.4574f
        0x0
        0x3f800000    # 1.0f
        0x3ebd566d    # 0.3698f
        0x3f34d014    # 0.7063f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3ebd566d    # 0.3698f
        0x3f34d014    # 0.7063f
        0x0
        0x3f800000    # 1.0f
        0x3f2154ca    # 0.6302f
        0x3f34d014    # 0.7063f
        0x3cd4fdf4    # 0.026f
        0x3cd4fdf4    # 0.026f
        0x3f2154ca    # 0.6302f
        0x3f34d014    # 0.7063f
        0x40000000    # 2.0f
        0x41880000    # 17.0f
        0x3f000000    # 0.5f
        0x3f13c361    # 0.5772f
        0x3d8f5c29    # 0.07f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3f13c361    # 0.5772f
    .end array-data

    .line 239
    :array_c8e
    .array-data 4
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3ed53f7d    # 0.4165f
        0x3dd49518    # 0.1038f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3edf7cee    # 0.4365f
        0x3e27bb30    # 0.1638f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3f156042    # 0.5835f
        0x3dd49518    # 0.1038f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3f104189    # 0.5635f
        0x3e27bb30    # 0.1638f
        0x41100000    # 9.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3dc63f14    # 0.0968f
        0x3ca3d70a    # 0.02f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3d9d4952    # 0.0768f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f02d773    # 0.5111f
        0x3ee8f5c3    # 0.455f
        0x3d23d70a    # 0.04f
        0x3d75c28f    # 0.06f
        0x3f02d773    # 0.5111f
        0x3ee8f5c3    # 0.455f
        0x0
        0x3f800000    # 1.0f
        0x3ec9d495    # 0.3942f
        0x3eb63886    # 0.3559f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3ec9d495    # 0.3942f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3f1c7e28    # 0.6113f
        0x3eb63886    # 0.3559f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3f1c7e28    # 0.6113f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3ec9d495    # 0.3942f
        0x3f049ba6    # 0.518f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3ec9d495    # 0.3942f
        0x3f049ba6    # 0.518f
        0x0
        0x3f800000    # 1.0f
        0x3f1c7e28    # 0.6113f
        0x3f049ba6    # 0.518f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3f1c7e28    # 0.6113f
        0x3f049ba6    # 0.518f
        0x0
        0x3f800000    # 1.0f
        0x3ec9d495    # 0.3942f
        0x3f350481    # 0.7071f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3ec9d495    # 0.3942f
        0x3f350481    # 0.7071f
        0x0
        0x3f800000    # 1.0f
        0x3f1c7e28    # 0.6113f
        0x3f350481    # 0.7071f
        0x3cb6ae7d    # 0.0223f
        0x3cb6ae7d    # 0.0223f
        0x3f1c7e28    # 0.6113f
        0x3f350481    # 0.7071f
    .end array-data

    .line 251
    :array_d32
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3e979a6b    # 0.2961f
        0x3ecd1b71    # 0.4006f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3e979a6b    # 0.2961f
        0x3ecd1b71    # 0.4006f
        0x0
        0x3f800000    # 1.0f
        0x3f356d5d    # 0.7087f
        0x3ecd1b71    # 0.4006f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3f356d5d    # 0.7087f
        0x3ecd1b71    # 0.4006f
        0x0
        0x3f800000    # 1.0f
        0x3e979a6b    # 0.2961f
        0x3f100000    # 0.5625f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3e979a6b    # 0.2961f
        0x3f100000    # 0.5625f
        0x0
        0x3f800000    # 1.0f
        0x3f356d5d    # 0.7087f
        0x3f100000    # 0.5625f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3f356d5d    # 0.7087f
        0x3f100000    # 0.5625f
        0x0
        0x3f800000    # 1.0f
        0x3e979a6b    # 0.2961f
        0x3f397247    # 0.7244f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3e979a6b    # 0.2961f
        0x3f397247    # 0.7244f
        0x0
        0x3f800000    # 1.0f
        0x3f356d5d    # 0.7087f
        0x3f397247    # 0.7244f
        0x3d051eb8    # 0.0325f
        0x3d051eb8    # 0.0325f
        0x3f356d5d    # 0.7087f
        0x3f397247    # 0.7244f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3eede00d    # 0.4646f
        0x3eed4fdf    # 0.4635f
        0x3c449ba6    # 0.012f
        0x3ccccccd    # 0.025f
        0x3eede00d    # 0.4646f
        0x3eed4fdf    # 0.4635f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f0d42c4    # 0.5518f
        0x3eed4fdf    # 0.4635f
        0x3c449ba6    # 0.012f
        0x3ccccccd    # 0.025f
        0x3f0d42c4    # 0.5518f
        0x3eed4fdf    # 0.4635f
    .end array-data

    .line 261
    :array_db6
    .array-data 4
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3e3c6a7f    # 0.184f
        0x3e4bc6a8    # 0.199f
        0x3d89374c    # 0.067f
        0x3d89374c    # 0.067f
        0x3f800000    # 1.0f
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3f50e560    # 0.816f
        0x3e4bc6a8    # 0.199f
        0x3d89374c    # 0.067f
        0x3d89374c    # 0.067f
        0x3f800000    # 1.0f
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3e2e147b    # 0.17f
        0x3f451eb8    # 0.77f
        0x3d89374c    # 0.067f
        0x3d89374c    # 0.067f
        0x3f800000    # 1.0f
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3f547ae1    # 0.83f
        0x3f451eb8    # 0.77f
        0x3d89374c    # 0.067f
        0x3d89374c    # 0.067f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3e570a3d    # 0.21f
        0x3ed6872b    # 0.419f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3e570a3d    # 0.21f
        0x3ed6872b    # 0.419f
        0x0
        0x3f800000    # 1.0f
        0x3f49fbe7    # 0.789f
        0x3ed6872b    # 0.419f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3f49fbe7    # 0.789f
        0x3ed6872b    # 0.419f
        0x0
        0x3f800000    # 1.0f
        0x3e570a3d    # 0.21f
        0x3f170a3d    # 0.59f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3e570a3d    # 0.21f
        0x3f170a3d    # 0.59f
        0x0
        0x3f800000    # 1.0f
        0x3f49fbe7    # 0.789f
        0x3f170a3d    # 0.59f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3f49fbe7    # 0.789f
        0x3f170a3d    # 0.59f
        0x0
        0x3f800000    # 1.0f
        0x3e570a3d    # 0.21f
        0x3f452546    # 0.7701f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3e570a3d    # 0.21f
        0x3f452546    # 0.7701f
        0x0
        0x3f800000    # 1.0f
        0x3f49fbe7    # 0.789f
        0x3f452546    # 0.7701f
        0x3d0793de    # 0.0331f
        0x3d0793de    # 0.0331f
        0x3f49fbe7    # 0.789f
        0x3f452546    # 0.7701f
    .end array-data

    .line 273
    :array_e5a
    .array-data 4
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3ec7e282    # 0.3904f
        0x3ebad42c    # 0.3649f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3ec7e282    # 0.3904f
        0x3ebad42c    # 0.3649f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f1e978d    # 0.6195f
        0x3ebad42c    # 0.3649f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3f1e978d    # 0.6195f
        0x3ebad42c    # 0.3649f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3ebb22d1    # 0.3655f
        0x3f024dd3    # 0.509f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3ebb22d1    # 0.3655f
        0x3f024dd3    # 0.509f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f1fdf3b    # 0.6245f
        0x3f024dd3    # 0.509f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3f1fdf3b    # 0.6245f
        0x3f024dd3    # 0.509f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3ec55326    # 0.3854f
        0x3f1ba5e3    # 0.608f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3ec55326    # 0.3854f
        0x3f1ba5e3    # 0.608f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f1e978d    # 0.6195f
        0x3f1ba5e3    # 0.608f
        0x3cc3c9ef    # 0.0239f
        0x3cc3c9ef    # 0.0239f
        0x3f1e978d    # 0.6195f
        0x3f1ba5e3    # 0.608f
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x3f000000    # 0.5f
        0x3edfbe77    # 0.437f
        0x3d378034    # 0.0448f
        0x3d378034    # 0.0448f
        0x3f000000    # 0.5f
        0x3edfbe77    # 0.437f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3e9a0275    # 0.3008f
        0x3e9f2e49    # 0.3109f
        0x3cf5c28f    # 0.03f
        0x3d4ccccd    # 0.05f
        0x3ea95e9e    # 0.3308f
        0x3eb3a92a    # 0.3509f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3f32fec5    # 0.6992f
        0x3e9f2e49    # 0.3109f
        0x3cf5c28f    # 0.03f
        0x3d4ccccd    # 0.05f
        0x3f2b50b1    # 0.6692f
        0x3eb3a92a    # 0.3509f
    .end array-data

    .line 284
    :array_eee
    .array-data 4
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3eda5e35    # 0.4265f
        0x3ebcfaad    # 0.3691f
        0x3d037b4a
        0x3d037b4a
        0x3eda5e35    # 0.4265f
        0x3ebcfaad    # 0.3691f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f0f62b7    # 0.5601f
        0x3ebcfaad    # 0.3691f
        0x3d037b4a
        0x3d037b4a
        0x3f0f62b7    # 0.5601f
        0x3ebcfaad    # 0.3691f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3eda5e35    # 0.4265f
        0x3f13f141    # 0.5779f
        0x3d037b4a
        0x3d037b4a
        0x3eda5e35    # 0.4265f
        0x3f13f141    # 0.5779f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f0f62b7    # 0.5601f
        0x3f13f141    # 0.5779f
        0x3d037b4a
        0x3d037b4a
        0x3f0f62b7    # 0.5601f
        0x3f13f141    # 0.5779f
        0x40e00000    # 7.0f
        0x41200000    # 10.0f
        0x3ea710cb    # 0.3263f
        0x3f558e22    # 0.8342f
        0x3d75c28f    # 0.06f
        0x3d8f5c29    # 0.07f
        0x3ebb8bac    # 0.3663f
        0x3f43a29c    # 0.7642f
        0x40e00000    # 7.0f
        0x41200000    # 10.0f
        0x3f2c779a    # 0.6737f
        0x3f558e22    # 0.8342f
        0x3d75c28f    # 0.06f
        0x3d8f5c29    # 0.07f
        0x3f223a2a    # 0.6337f
        0x3f43a29c    # 0.7642f
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x3eeb7803    # 0.4599f
        0x3f49652c    # 0.7867f
        0x3cdab9f5    # 0.0267f
        0x3cdab9f5    # 0.0267f
        0x3eeb7803    # 0.4599f
        0x3f49652c    # 0.7867f
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x3f051eb8    # 0.52f
        0x3f49652c    # 0.7867f
        0x3cdab9f5    # 0.0267f
        0x3cdab9f5    # 0.0267f
        0x3f051eb8    # 0.52f
        0x3f49652c    # 0.7867f
    .end array-data

    .line 294
    :array_f72
    .array-data 4
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3e99999a    # 0.3f
        0x3ee8f5c3    # 0.455f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3e99999a    # 0.3f
        0x3ee8f5c3    # 0.455f
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3f333333    # 0.7f
        0x3ee8f5c3    # 0.455f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3f333333    # 0.7f
        0x3ee8f5c3    # 0.455f
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3e99999a    # 0.3f
        0x3f126e98    # 0.572f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3e99999a    # 0.3f
        0x3f126e98    # 0.572f
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3f333333    # 0.7f
        0x3f126e98    # 0.572f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3f333333    # 0.7f
        0x3f126e98    # 0.572f
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3e99999a    # 0.3f
        0x3f2bcd36    # 0.6711f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3e99999a    # 0.3f
        0x3f2bcd36    # 0.6711f
        0x40000000    # 2.0f
        0x44000000    # 512.0f
        0x3f333333    # 0.7f
        0x3f2bcd36    # 0.6711f
        0x3d75c28f    # 0.06f
        0x3ccccccd    # 0.025f
        0x3f333333    # 0.7f
        0x3f2bcd36    # 0.6711f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3ec40b78    # 0.3829f
        0x3ca3d70a    # 0.02f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3ec40b78    # 0.3829f
        0x0
        0x3f800000    # 1.0f
        0x3ec9a027    # 0.3938f
        0x3eb19ce0    # 0.3469f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3ec9a027    # 0.3938f
        0x3eb19ce0    # 0.3469f
        0x0
        0x3f800000    # 1.0f
        0x3f1b2fec    # 0.6062f
        0x3eb19ce0    # 0.3469f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3f1b2fec    # 0.6062f
        0x3eb19ce0    # 0.3469f
        0x0
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
        0x3efb645a    # 0.491f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3ecccccd    # 0.4f
        0x3efb645a    # 0.491f
        0x0
        0x3f800000    # 1.0f
        0x3f1b2fec    # 0.6062f
        0x3efb645a    # 0.491f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3f1b2fec    # 0.6062f
        0x3efb645a    # 0.491f
        0x0
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
        0x3f2bcd36    # 0.6711f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3ecccccd    # 0.4f
        0x3f2bcd36    # 0.6711f
        0x0
        0x3f800000    # 1.0f
        0x3f1b2fec    # 0.6062f
        0x3f2bcd36    # 0.6711f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x3f1b2fec    # 0.6062f
        0x3f2bcd36    # 0.6711f
    .end array-data

    .line 309
    :array_1046
    .array-data 4
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3e5e4f76    # 0.2171f
        0x3f06e979    # 0.527f
        0x3e22680a    # 0.1586f
        0x3e22680a    # 0.1586f
        0x0
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3f4126e9    # 0.7545f
        0x3f06e979    # 0.527f
        0x3e22680a    # 0.1586f
        0x3e22680a    # 0.1586f
        0x0
        0x0
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x3e97c1be    # 0.2964f
        0x3f06e979    # 0.527f
        0x3da2680a    # 0.0793f
        0x3cb43958    # 0.022f
        0x3e97c1be    # 0.2964f
        0x3f06e979    # 0.527f
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x3f2cd9e8    # 0.6752f
        0x3f06e979    # 0.527f
        0x3da2680a    # 0.0793f
        0x3cb43958    # 0.022f
        0x3f2cd9e8    # 0.6752f
        0x3f06e979    # 0.527f
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x3efafb7f    # 0.4902f
        0x3f049ba6    # 0.518f
        0x3d49eecc    # 0.0493f
        0x3d49eecc    # 0.0493f
        0x3efafb7f    # 0.4902f
        0x3f049ba6    # 0.518f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e97c1be    # 0.2964f
        0x3f50aa65    # 0.8151f
        0x3cf5c28f    # 0.03f
        0x3d4ccccd    # 0.05f
        0x3ea71de7    # 0.3264f
        0x3f466cf4    # 0.7751f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f341f21    # 0.7036f
        0x3f50aa65    # 0.8151f
        0x3cf5c28f    # 0.03f
        0x3d4ccccd    # 0.05f
        0x3f2c710d    # 0.6736f
        0x3f466cf4    # 0.7751f
        0x0
        0x3f800000    # 1.0f
        0x3ee08312    # 0.4385f
        0x3eb2f1aa    # 0.3495f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3ee08312    # 0.4385f
        0x3eb2f1aa    # 0.3495f
        0x0
        0x3f800000    # 1.0f
        0x3f0dcc64    # 0.5539f
        0x3eb2f1aa    # 0.3495f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3f0dcc64    # 0.5539f
        0x3eb2f1aa    # 0.3495f
        0x0
        0x3f800000    # 1.0f
        0x3ee08312    # 0.4385f
        0x3ed35a86    # 0.4128f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3ee08312    # 0.4385f
        0x3ed35a86    # 0.4128f
        0x0
        0x3f800000    # 1.0f
        0x3f0dcc64    # 0.5539f
        0x3ed35a86    # 0.4128f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3f0dcc64    # 0.5539f
        0x3ed35a86    # 0.4128f
        0x0
        0x3f800000    # 1.0f
        0x3ee08312    # 0.4385f
        0x3f2dbf48    # 0.6787f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3ee08312    # 0.4385f
        0x3f2dbf48    # 0.6787f
        0x0
        0x3f800000    # 1.0f
        0x3f0dcc64    # 0.5539f
        0x3f2dbf48    # 0.6787f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3f0dcc64    # 0.5539f
        0x3f2dbf48    # 0.6787f
        0x0
        0x3f800000    # 1.0f
        0x3ee08312    # 0.4385f
        0x3f3f06f7    # 0.7462f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3ee08312    # 0.4385f
        0x3f3f06f7    # 0.7462f
        0x0
        0x3f800000    # 1.0f
        0x3f0dcc64    # 0.5539f
        0x3f3f06f7    # 0.7462f
        0x3cd013a9    # 0.0254f
        0x3cd013a9    # 0.0254f
        0x3f0dcc64    # 0.5539f
        0x3f3f06f7    # 0.7462f
    .end array-data

    .line 326
    :array_113a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ed126e9    # 0.4085f
        0x3eb63886    # 0.3559f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3ed126e9    # 0.4085f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3f176c8b    # 0.5915f
        0x3eb63886    # 0.3559f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3f176c8b    # 0.5915f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3ed126e9    # 0.4085f
        0x3ef22d0e    # 0.473f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3ed126e9    # 0.4085f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3f176c8b    # 0.5915f
        0x3ef22d0e    # 0.473f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3f176c8b    # 0.5915f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3ed566cf    # 0.4168f
        0x3f170a3d    # 0.59f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3ed566cf    # 0.4168f
        0x3f170a3d    # 0.59f
        0x0
        0x3f800000    # 1.0f
        0x3f154c98    # 0.5832f
        0x3f170a3d    # 0.59f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3f154c98    # 0.5832f
        0x3f170a3d    # 0.59f
        0x0
        0x3f800000    # 1.0f
        0x3ed566cf    # 0.4168f
        0x3f350481    # 0.7071f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3ed566cf    # 0.4168f
        0x3f350481    # 0.7071f
        0x0
        0x3f800000    # 1.0f
        0x3f154c98    # 0.5832f
        0x3f350481    # 0.7071f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3f154c98    # 0.5832f
        0x3f350481    # 0.7071f
        0x0
        0x3f800000    # 1.0f
        0x3ed566cf    # 0.4168f
        0x3f50aa65    # 0.8151f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3ed566cf    # 0.4168f
        0x3f50aa65    # 0.8151f
        0x0
        0x3f800000    # 1.0f
        0x3f154c98    # 0.5832f
        0x3f50aa65    # 0.8151f
        0x3c87fcb9    # 0.0166f
        0x3c87fcb9    # 0.0166f
        0x3f154c98    # 0.5832f
        0x3f50aa65    # 0.8151f
        0x40000000    # 2.0f
        0x42880000    # 68.0f
        0x3f011340    # 0.5042f
        0x3f0b851f    # 0.545f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f011340    # 0.5042f
        0x3f0b851f    # 0.545f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eb95810    # 0.362f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3eb95810    # 0.362f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed1eb85    # 0.41f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ed1eb85    # 0.41f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ee978d5    # 0.456f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ee978d5    # 0.456f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f000000    # 0.5f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f000000    # 0.5f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0b4396    # 0.544f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f0b4396    # 0.544f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f174bc7    # 0.591f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f174bc7    # 0.591f
        0x3f67ef9e    # 0.906f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2353f8    # 0.638f
        0x3f6e147b    # 0.93f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f2353f8    # 0.638f
        0x3f67ef9e    # 0.906f
    .end array-data

    .line 346
    :array_125e
    .array-data 4
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e76fd22    # 0.2412f
        0x3ed70a3d    # 0.42f
        0x3d8f5c29    # 0.07f
        0x3db851ec    # 0.09f
        0x3ea47454    # 0.3212f
        0x3ed70a3d    # 0.42f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4240b8    # 0.7588f
        0x3ed70a3d    # 0.42f
        0x3d8f5c29    # 0.07f
        0x3db851ec    # 0.09f
        0x3f2dc5d6    # 0.6788f
        0x3ed70a3d    # 0.42f
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x3f028f5c    # 0.51f
        0x3e570a3d    # 0.21f
        0x3d43c9ef    # 0.0478f
        0x3d43c9ef    # 0.0478f
        0x3f028f5c    # 0.51f
        0x3e570a3d    # 0.21f
        0x0
        0x3f800000    # 1.0f
        0x3ed73eab    # 0.4204f
        0x3e9eb852    # 0.31f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3ed73eab    # 0.4204f
        0x3e9eb852    # 0.31f
        0x0
        0x3f800000    # 1.0f
        0x3f16f007    # 0.5896f
        0x3e9eb852    # 0.31f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3f16f007    # 0.5896f
        0x3e9eb852    # 0.31f
        0x0
        0x3f800000    # 1.0f
        0x3ed73eab    # 0.4204f
        0x3edc28f6    # 0.43f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3ed73eab    # 0.4204f
        0x3edc28f6    # 0.43f
        0x0
        0x3f800000    # 1.0f
        0x3f16f007    # 0.5896f
        0x3edc28f6    # 0.43f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3f16f007    # 0.5896f
        0x3edc28f6    # 0.43f
        0x0
        0x3f800000    # 1.0f
        0x3ed73eab    # 0.4204f
        0x3f0ccccd    # 0.55f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3ed73eab    # 0.4204f
        0x3f0ccccd    # 0.55f
        0x0
        0x3f800000    # 1.0f
        0x3f16f007    # 0.5896f
        0x3f0ccccd    # 0.55f
        0x3d230553    # 0.0398f
        0x3d230553    # 0.0398f
        0x3f16f007    # 0.5896f
        0x3f0ccccd    # 0.55f
    .end array-data

    .line 357
    :array_12f2
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3ec51eb8    # 0.385f
        0x3e051eb8    # 0.13f
        0x3ca3d70a    # 0.02f
        0x3d8f5c29    # 0.07f
        0x3ec7ae14    # 0.39f
        0x3e4ccccd    # 0.2f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3f1d70a4    # 0.615f
        0x3e051eb8    # 0.13f
        0x3ca3d70a    # 0.02f
        0x3d8f5c29    # 0.07f
        0x3f1c28f6    # 0.61f
        0x3e4ccccd    # 0.2f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3eafdf3b    # 0.3435f
        0x3f5ae148    # 0.855f
        0x3d79db23    # 0.061f
        0x3d79db23    # 0.061f
        0x40000000    # 2.0f
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x3f281062    # 0.6565f
        0x3f5ae148    # 0.855f
        0x3d79db23    # 0.061f
        0x3d79db23    # 0.061f
        0x40000000    # 2.0f
        0x0
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3ec00000    # 0.375f
        0x3f0f1aa0    # 0.559f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3ec00000    # 0.375f
        0x3f0f1aa0    # 0.559f
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3f200000    # 0.625f
        0x3f0f1aa0    # 0.559f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3f200000    # 0.625f
        0x3f0f1aa0    # 0.559f
        0x0
        0x3f800000    # 1.0f
        0x3ed70a3d    # 0.42f
        0x3f2ac711    # 0.6671f
        0x3d03126f    # 0.032f
        0x3d03126f    # 0.032f
        0x3ed70a3d    # 0.42f
        0x3f2ac711    # 0.6671f
        0x0
        0x3f800000    # 1.0f
        0x3f147ae1    # 0.58f
        0x3f2ac711    # 0.6671f
        0x3d03126f    # 0.032f
        0x3d03126f    # 0.032f
        0x3f147ae1    # 0.58f
        0x3f2ac711    # 0.6671f
        0x0
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
        0x3edcc63f    # 0.4312f
        0x3d03126f    # 0.032f
        0x3d03126f    # 0.032f
        0x3ecccccd    # 0.4f
        0x3edcc63f    # 0.4312f
        0x0
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3edcc63f    # 0.4312f
        0x3d03126f    # 0.032f
        0x3d03126f    # 0.032f
        0x3f19999a    # 0.6f
        0x3edcc63f    # 0.4312f
    .end array-data

    .line 370
    :array_1396
    .array-data 4
        0x3f000000    # 0.5f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    :array_13a0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3eb33333    # 0.35f
    .end array-data

    :array_13aa
    .array-data 4
        0x3f800000    # 1.0f
        0x3ee66666    # 0.45f
        0x3e19999a    # 0.15f
    .end array-data

    .line 376
    :array_13b4
    .array-data 4
        0x3f400000    # 0.75f
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data

    :array_13be
    .array-data 4
        0x3f800000    # 1.0f
        0x3f51eb85    # 0.82f
        0x3ecccccd    # 0.4f
    .end array-data

    :array_13c8
    .array-data 4
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
        0x3df5c28f    # 0.12f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static at(FF)V
    .registers 7

    .prologue
    const/high16 v4, 0x3f000000    # 0.5f

    .line 748
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 749
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    sub-float v2, p0, v4

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    sub-float v3, p1, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 750
    return-void
.end method

.method private static copy(FFFFFFFFFFF)V
    .registers 26

    .prologue
    .line 754
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 755
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v2, p4, v2

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    add-float v2, v2, p7

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v3, p5, v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    add-float v3, v3, p8

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 756
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    add-float v1, v1, p6

    sub-float v2, p0, p4

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    mul-float v2, v2, p9

    sub-float v3, p1, p5

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    mul-float v3, v3, p9

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 757
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, p2

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    mul-float v3, v3, p9

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v4, v4, p3

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v4, v5

    mul-float v4, v4, p9

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    add-float v5, v5, p6

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    sub-float v11, p0, p2

    sub-float v12, p1, p3

    add-float v13, p0, p2

    add-float v14, p1, p3

    move/from16 v9, p10

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 758
    return-void
.end method

.method private static dark(FFFFFFFF)V
    .registers 23

    .prologue
    .line 767
    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_8

    .line 771
    :goto_7
    return-void

    .line 768
    :cond_8
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 769
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 770
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, p2

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v4, v4, p3

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v4, v5

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    const/4 v10, 0x0

    sub-float v11, p0, p2

    sub-float v12, p1, p3

    add-float v13, p0, p2

    add-float v14, p1, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_7
.end method

.method private static doom()Z
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 576
    :try_start_1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->busy()Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->overcharged()Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    const/4 v0, 0x1

    .line 578
    :cond_e
    :goto_e
    return v0

    .line 577
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method static draw(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFFFJ)V
    .registers 44

    .prologue
    .line 592
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->parts(Ljava/lang/String;)[F

    move-result-object v28

    .line 593
    if-eqz v28, :cond_8

    if-nez p0, :cond_9

    .line 744
    :cond_8
    :goto_8
    return-void

    .line 594
    :cond_9
    sget-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 596
    :try_start_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOk()Z

    move-result v4

    if-eqz v4, :cond_26

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_26

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_22} :catch_713
    .catchall {:try_start_b .. :try_end_22} :catchall_71e

    const/16 v5, 0xfa

    if-ge v4, v5, :cond_2f

    .line 740
    :cond_26
    sput-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 741
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 742
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_8

    .line 597
    :cond_2f
    :try_start_2f
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v5

    .line 598
    if-eqz v5, :cond_39

    iget v4, v5, Lfr/testudo/spacecorsair/display/Texture;->name:I
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_37} :catch_713
    .catchall {:try_start_2f .. :try_end_37} :catchall_71e

    if-gtz v4, :cond_42

    .line 740
    :cond_39
    sput-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 741
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 742
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_8

    .line 599
    :cond_42
    :try_start_42
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->PLATE_ART:Ljava/util/HashMap;

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 600
    if-eqz v4, :cond_736

    .line 601
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v6

    .line 602
    const/4 v7, 0x0

    cmpg-float v7, v6, v7

    if-gez v7, :cond_2ef

    const/4 v4, 0x0

    .line 603
    :goto_58
    if-eqz v4, :cond_736

    iget v6, v4, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v6, :cond_736

    move-object v8, v4

    .line 605
    :goto_5f
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfr/testudo/spacecorsair/mod/ModParts$S;

    .line 606
    if-nez v4, :cond_732

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModParts$S;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModParts$S;-><init>()V

    move-wide/from16 v0, p6

    iput-wide v0, v4, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v5, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v27, v4

    .line 607
    :goto_7d
    move-object/from16 v0, v27

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sub-long v4, p6, v4

    const-wide/16 v6, 0xfa

    cmp-long v4, v4, v6

    if-lez v4, :cond_94

    const/high16 v4, 0x7fc00000    # Float.NaN

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    const/4 v4, 0x0

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    .line 608
    :cond_94
    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x64

    move-object/from16 v0, v27

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sub-long v10, p6, v10

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v0, v4

    move/from16 v30, v0

    .line 609
    move-wide/from16 v0, p6

    move-object/from16 v2, v27

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    .line 611
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v4, :cond_302

    const/4 v4, 0x0

    move v7, v4

    .line 612
    :goto_b7
    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    move/from16 v0, v30

    neg-float v5, v0

    float-to-double v10, v5

    const-wide v12, 0x40dd4c0000000000L    # 30000.0

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v5, v10

    mul-float/2addr v4, v5

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    .line 613
    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    sub-float v5, v7, v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v9, 0x457a0000    # 4000.0f

    div-float v9, v30, v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    .line 614
    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_124

    const/4 v4, 0x0

    cmpl-float v4, v30, v4

    if-lez v4, :cond_124

    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    sub-float v5, p5, v5

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModParts;->wrap(F)F

    move-result v5

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float/2addr v5, v6

    div-float v5, v5, v30

    move-object/from16 v0, v27

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    sub-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v9, 0x43160000    # 150.0f

    div-float v9, v30, v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    .line 615
    :cond_124
    move/from16 v0, p5

    move-object/from16 v1, v27

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    .line 616
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModV34;->shieldFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v4

    .line 617
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_154

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_154

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    const v6, 0x38d1b717    # 1.0E-4f

    add-float/2addr v5, v6

    cmpl-float v5, v4, v5

    if-lez v5, :cond_154

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_154

    move-wide/from16 v0, p6

    move-object/from16 v2, v27

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModParts$S;->shieldUpAt:J

    .line 618
    :cond_154
    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    .line 619
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v4, :cond_30d

    move-object/from16 v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v4, v0

    iget-boolean v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    move v6, v4

    .line 622
    :goto_166
    if-nez v6, :cond_1b2

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v4, :cond_18a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->overCap()Z

    move-result v4

    if-nez v4, :cond_1b2

    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_18a

    const v4, 0x3f59999a    # 0.85f

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v5

    cmpl-float v4, v7, v4

    if-gtz v4, :cond_1b2

    :cond_18a
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v4, :cond_337

    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_337

    const v4, 0x3f59999a    # 0.85f

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v5

    cmpl-float v4, v7, v4

    if-lez v4, :cond_337

    const v4, 0x3f866666    # 1.05f

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    mul-float/2addr v4, v5

    cmpl-float v4, v7, v4

    if-lez v4, :cond_337

    :cond_1b2
    const/4 v4, 0x1

    move v5, v4

    .line 624
    :goto_1b4
    const/16 v4, 0x108

    .line 625
    move-object/from16 v0, v27

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v10, p6, v10

    const-wide/16 v12, 0x28a

    cmp-long v9, v10, v12

    if-gez v9, :cond_1c4

    const/16 v4, 0x109

    .line 626
    :cond_1c4
    if-eqz v6, :cond_1c8

    or-int/lit8 v4, v4, 0x2

    .line 627
    :cond_1c8
    if-eqz v5, :cond_1cc

    or-int/lit16 v4, v4, 0x80

    .line 628
    :cond_1cc
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v5, :cond_1de

    sget-wide v10, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    sub-long v10, p6, v10

    const-wide/16 v12, 0x640

    cmp-long v5, v10, v12

    if-gez v5, :cond_1de

    or-int/lit8 v4, v4, 0x4

    .line 629
    :cond_1de
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v5, :cond_1ec

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModParts;->doom()Z

    move-result v5

    if-eqz v5, :cond_1ec

    or-int/lit8 v4, v4, 0x10

    .line 630
    :cond_1ec
    move-object/from16 v0, v27

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shieldUpAt:J

    sub-long v10, p6, v10

    const-wide/16 v12, 0x258

    cmp-long v5, v10, v12

    if-gez v5, :cond_1fa

    or-int/lit8 v4, v4, 0x20

    .line 631
    :cond_1fa
    move-object/from16 v0, v27

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->launchAt:J

    sub-long v10, p6, v10

    const-wide/16 v12, 0x708

    cmp-long v5, v10, v12

    if-gez v5, :cond_208

    or-int/lit8 v4, v4, 0x40

    .line 632
    :cond_208
    move-object/from16 v0, p0

    move-wide/from16 v1, p6

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->pulling(Lfr/testudo/spacecorsair/business/Element;J)Z

    move-result v5

    if-eqz v5, :cond_72e

    or-int/lit16 v4, v4, 0x200

    move/from16 v26, v4

    .line 633
    :goto_216
    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ang:F

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float v9, v30, v4

    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v10

    if-lez v4, :cond_33b

    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    div-float v4, v7, v4

    :goto_22e
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModParts;->ringRate(F)F

    move-result v4

    mul-float/2addr v4, v9

    add-float/2addr v4, v5

    const/high16 v5, 0x43b40000    # 360.0f

    rem-float/2addr v4, v5

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ang:F

    .line 634
    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->sway:F

    if-eqz v6, :cond_33e

    const/high16 v4, 0x43be0000    # 380.0f

    :goto_243
    div-float v4, v30, v4

    add-float/2addr v4, v5

    const v5, 0x441d1463

    rem-float/2addr v4, v5

    move-object/from16 v0, v27

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->sway:F

    .line 635
    move-object/from16 v0, v28

    array-length v4, v0

    div-int/lit8 v31, v4, 0x8

    .line 636
    move-object/from16 v0, v27

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    if-eqz v4, :cond_262

    move-object/from16 v0, v27

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    array-length v4, v4

    move/from16 v0, v31

    if-eq v4, v0, :cond_26a

    :cond_262
    move/from16 v0, v31

    new-array v4, v0, [F

    move-object/from16 v0, v27

    iput-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    .line 637
    :cond_26a
    const/4 v4, 0x1

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 638
    sput-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sput p2, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sput p3, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    sput p4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    sput p5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    .line 639
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->glowOf(Ljava/lang/String;)[F

    move-result-object v32

    .line 640
    const/16 v24, 0x0

    const/16 v23, 0x0

    .line 641
    const-string v4, "pol_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v33

    .line 642
    const/4 v4, 0x0

    move/from16 v25, v4

    :goto_28a
    move/from16 v0, v25

    move/from16 v1, v31

    if-ge v0, v1, :cond_709

    .line 643
    mul-int/lit8 v9, v25, 0x8

    aget v4, v28, v9

    float-to-int v12, v4

    add-int/lit8 v4, v9, 0x1

    aget v4, v28, v4

    float-to-int v13, v4

    .line 644
    add-int/lit8 v4, v9, 0x2

    aget v4, v28, v4

    add-int/lit8 v5, v9, 0x3

    aget v5, v28, v5

    add-int/lit8 v6, v9, 0x4

    aget v6, v28, v6

    add-int/lit8 v7, v9, 0x5

    aget v7, v28, v7

    add-int/lit8 v8, v9, 0x6

    aget v8, v28, v8

    add-int/lit8 v9, v9, 0x7

    aget v9, v28, v9

    .line 645
    const/4 v10, 0x7

    if-ne v12, v10, :cond_345

    and-int/lit8 v10, v26, 0x2

    if-eqz v10, :cond_342

    const/4 v10, 0x1

    .line 646
    :goto_2ba
    move-object/from16 v0, v27

    iget-object v11, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    move-object/from16 v0, v27

    iget-object v14, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    aget v14, v14, v25

    move/from16 v0, v30

    invoke-static {v14, v0, v10}, Lfr/testudo/spacecorsair/mod/ModParts;->step(FFZ)F

    move-result v10

    aput v10, v11, v25

    .line 647
    move-object/from16 v0, v27

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    aget v10, v10, v25

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModParts;->ease(F)F

    move-result v34

    .line 648
    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v10, v4, v10

    if-gez v10, :cond_34f

    const/high16 v10, -0x40800000    # -1.0f

    move v11, v10

    .line 649
    :goto_2df
    packed-switch v12, :pswitch_data_73a

    move/from16 v4, v23

    move/from16 v5, v24

    .line 642
    :goto_2e6
    add-int/lit8 v6, v25, 0x1

    move/from16 v25, v6

    move/from16 v23, v4

    move/from16 v24, v5

    goto :goto_28a

    .line 602
    :cond_2ef
    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_2fe

    const/4 v6, 0x0

    aget-object v4, v4, v6

    :goto_2f8
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    goto/16 :goto_58

    :cond_2fe
    const/4 v6, 0x1

    aget-object v4, v4, v6

    goto :goto_2f8

    .line 611
    :cond_302
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4}, Lfr/testudo/spacecorsair/engine/Vector2;->length()F

    move-result v4

    move v7, v4

    goto/16 :goto_b7

    .line 620
    :cond_30d
    move-object/from16 v0, v27

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_333

    const v4, 0x3f8f5c29    # 1.12f

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    mul-float/2addr v4, v5

    cmpl-float v4, v7, v4

    if-lez v4, :cond_333

    const v4, 0x3f666666    # 0.9f

    move-object/from16 v0, v27

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v5

    cmpl-float v4, v7, v4

    if-lez v4, :cond_333

    const/4 v4, 0x1

    move v6, v4

    goto/16 :goto_166

    :cond_333
    const/4 v4, 0x0

    move v6, v4

    goto/16 :goto_166

    .line 622
    :cond_337
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_1b4

    .line 633
    :cond_33b
    const/4 v4, 0x0

    goto/16 :goto_22e

    .line 634
    :cond_33e
    const/high16 v4, 0x44160000    # 600.0f

    goto/16 :goto_243

    .line 645
    :cond_342
    const/4 v10, 0x0

    goto/16 :goto_2ba

    :cond_345
    and-int v10, v13, v26

    if-eqz v10, :cond_34c

    const/4 v10, 0x1

    goto/16 :goto_2ba

    :cond_34c
    const/4 v10, 0x0

    goto/16 :goto_2ba

    .line 648
    :cond_34f
    const/high16 v10, 0x3f800000    # 1.0f

    move v11, v10

    goto :goto_2df

    .line 651
    :pswitch_353
    move-object/from16 v0, v27

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v8, p6, v8

    add-int/lit8 v15, v24, 0x1

    rem-int/lit8 v10, v24, 0x4

    int-to-long v10, v10

    const-wide/16 v12, 0x2d

    mul-long/2addr v10, v12

    sub-long/2addr v8, v10

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModParts;->recoil(J)F

    move-result v16

    .line 652
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v16, v8

    if-gtz v8, :cond_372

    move/from16 v4, v23

    move v5, v15

    goto/16 :goto_2e6

    .line 653
    :cond_372
    const/4 v10, 0x0

    const/4 v11, 0x0

    const v8, 0x3e99999a    # 0.3f

    mul-float v8, v8, v16

    mul-float/2addr v8, v7

    mul-float v12, v8, p4

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3d23d70a    # 0.04f

    mul-float v9, v9, v16

    sub-float v13, v8, v9

    const/high16 v14, 0x3f800000    # 1.0f

    move v8, v4

    move v9, v5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    .line 654
    sub-float/2addr v5, v7

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 655
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v8, v7, p4

    const v9, 0x3fcccccd    # 1.6f

    mul-float v17, v8, v9

    mul-float v7, v7, p4

    const v8, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v7

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const v7, 0x3ee66666    # 0.45f

    mul-float v13, v7, v16

    const/4 v14, 0x1

    move/from16 v7, v17

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    move/from16 v4, v23

    move v5, v15

    .line 656
    goto/16 :goto_2e6

    .line 659
    :pswitch_3bf
    move-object/from16 v0, v27

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModParts;->gimbal(F)F

    move-result v10

    .line 660
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3ecccccd    # 0.4f

    cmpg-float v11, v11, v12

    if-gez v11, :cond_3d8

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 661
    :cond_3d8
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 662
    goto/16 :goto_2e6

    .line 665
    :pswitch_3e7
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v34, v8

    if-gtz v8, :cond_3f4

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 666
    :cond_3f4
    const v8, 0x3cf5c28f    # 0.03f

    const v9, 0x3cf5c28f    # 0.03f

    const v10, 0x3d23d70a    # 0.04f

    const v11, 0x3f6b851f    # 0.92f

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModParts;->dark(FFFFFFFF)V

    .line 667
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 668
    const-string v8, "fx_glow"

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v6

    mul-float v11, v11, p4

    const v12, 0x3ecccccd    # 0.4f

    add-float v12, v12, v34

    mul-float/2addr v11, v12

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v12, v7

    mul-float v12, v12, p4

    const v13, 0x3f99999a    # 1.2f

    mul-float/2addr v12, v13

    const/4 v13, 0x0

    aget v14, v32, v13

    const/4 v13, 0x1

    aget v15, v32, v13

    const/4 v13, 0x2

    aget v16, v32, v13

    const v13, 0x3f0ccccd    # 0.55f

    mul-float v17, v13, v34

    const/16 v18, 0x1

    move/from16 v13, p5

    invoke-static/range {v8 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 669
    mul-float v8, v34, v6

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v8, v9

    mul-float v8, v8, p4

    .line 670
    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v6, v9

    sub-float v9, v4, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v6, v10

    neg-float v11, v8

    invoke-static {v9, v5, v10, v7, v11}, Lfr/testudo/spacecorsair/mod/ModParts;->half(FFFFF)V

    .line 671
    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v6, v9

    add-float/2addr v4, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModParts;->half(FFFFF)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 672
    goto/16 :goto_2e6

    .line 675
    :pswitch_460
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v34, v8

    if-gtz v8, :cond_46d

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 676
    :cond_46d
    sub-float v20, v5, v7

    sub-float/2addr v5, v7

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v8, v7

    mul-float v8, v8, v34

    add-float v22, v5, v8

    .line 677
    const/4 v5, 0x1

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 678
    add-float v5, v20, v22

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v5, v8

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 679
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    mul-float v11, v5, p4

    sub-float v5, v22, v20

    mul-float v12, v5, p4

    const v14, 0x3e4ccccd    # 0.2f

    const v15, 0x3e570a3d    # 0.21f

    const v16, 0x3e75c28f    # 0.24f

    const v17, 0x3f733333    # 0.95f

    const/16 v18, 0x0

    sub-float v19, v4, v6

    add-float v21, v4, v6

    move/from16 v13, p5

    invoke-static/range {v8 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 680
    sub-float v5, v4, v6

    move/from16 v0, v22

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 681
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->set(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 682
    add-float/2addr v4, v6

    move/from16 v0, v22

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 683
    const-string v4, "fx_beam"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, 0x40000000    # 2.0f

    mul-float v7, v7, p4

    const v10, 0x3df5c28f    # 0.12f

    mul-float/2addr v7, v10

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/high16 v10, 0x3f400000    # 0.75f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3f59999a    # 0.85f

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v13, v7, v34

    const/4 v14, 0x1

    move v7, v15

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 684
    goto/16 :goto_2e6

    .line 688
    :pswitch_4f5
    and-int/lit8 v10, v13, 0x8

    if-eqz v10, :cond_553

    const/high16 v10, 0x40400000    # 3.0f

    move-wide/from16 v0, p6

    long-to-double v14, v0

    const-wide v16, 0x4085e00000000000L    # 700.0

    div-double v14, v14, v16

    move/from16 v0, v25

    int-to-double v0, v0

    move-wide/from16 v16, v0

    const-wide v18, 0x3ff4cccccccccccdL    # 1.3

    mul-double v16, v16, v18

    add-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v13, v14

    mul-float/2addr v10, v13

    neg-float v11, v11

    mul-float/2addr v10, v11

    move/from16 v18, v10

    .line 693
    :goto_51d
    const/4 v10, 0x4

    if-ne v12, v10, :cond_542

    const v14, 0x3d23d70a    # 0.04f

    const v15, 0x3d23d70a    # 0.04f

    const v16, 0x3d4ccccd    # 0.05f

    const v10, 0x3f333333    # 0.7f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float v17, v10, v11

    move v10, v4

    move v11, v5

    move v12, v6

    move v13, v7

    invoke-static/range {v10 .. v17}, Lfr/testudo/spacecorsair/mod/ModParts;->dark(FFFFFFFF)V

    .line 694
    :cond_542
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    move/from16 v10, v18

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 695
    goto/16 :goto_2e6

    .line 690
    :cond_553
    const v10, 0x3c23d70a    # 0.01f

    cmpg-float v10, v34, v10

    if-gtz v10, :cond_560

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 691
    :cond_560
    const/4 v10, 0x4

    if-ne v12, v10, :cond_56c

    const/high16 v10, 0x40e00000    # 7.0f

    :goto_565
    mul-float v10, v10, v34

    neg-float v11, v11

    mul-float/2addr v10, v11

    move/from16 v18, v10

    goto :goto_51d

    :cond_56c
    const/high16 v10, 0x41100000    # 9.0f

    goto :goto_565

    .line 698
    :pswitch_56f
    and-int/lit8 v8, v13, 0x8

    if-eqz v8, :cond_5a4

    const/4 v8, 0x1

    move/from16 v16, v8

    .line 699
    :goto_576
    if-eqz v16, :cond_5a8

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x3f000000    # 0.5f

    move-wide/from16 v0, p6

    long-to-double v10, v0

    const-wide v12, 0x408c200000000000L    # 900.0

    div-double/2addr v10, v12

    move/from16 v0, v25

    int-to-double v12, v0

    const-wide v14, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v12, v14

    add-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    move v15, v8

    .line 700
    :goto_597
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v15, v8

    if-gtz v8, :cond_5b4

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 698
    :cond_5a4
    const/4 v8, 0x0

    move/from16 v16, v8

    goto :goto_576

    .line 699
    :cond_5a8
    move-object/from16 v0, v27

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v8, p6, v8

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModParts;->pulse(J)F

    move-result v8

    move v15, v8

    goto :goto_597

    .line 701
    :cond_5b4
    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v16, :cond_5f9

    const v8, 0x3d4ccccd    # 0.05f

    :goto_5bb
    mul-float/2addr v8, v15

    add-float v13, v9, v8

    .line 702
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    move v8, v4

    move v9, v5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    .line 703
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 704
    mul-float v4, v6, p4

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v4, v5

    mul-float v7, v4, v13

    .line 705
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v9, 0x0

    const/4 v8, 0x0

    aget v10, v32, v8

    const/4 v8, 0x1

    aget v11, v32, v8

    const/4 v8, 0x2

    aget v12, v32, v8

    if-eqz v16, :cond_5fd

    const v8, 0x3e99999a    # 0.3f

    :goto_5ec
    mul-float v13, v8, v15

    const/4 v14, 0x1

    move v8, v7

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 706
    goto/16 :goto_2e6

    .line 701
    :cond_5f9
    const v8, 0x3e3851ec    # 0.18f

    goto :goto_5bb

    .line 705
    :cond_5fd
    const v8, 0x3f333333    # 0.7f

    goto :goto_5ec

    .line 709
    :pswitch_601
    move-object/from16 v0, v27

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->sway:F

    float-to-double v12, v10

    move/from16 v0, v25

    int-to-double v14, v0

    const-wide v16, 0x3ffb333333333333L    # 1.7

    mul-double v14, v14, v16

    add-double/2addr v12, v14

    .line 710
    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v14, 0x40800000    # 4.0f

    mul-float v14, v14, v34

    add-float/2addr v10, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v10, v12

    neg-float v11, v11

    mul-float/2addr v10, v11

    .line 711
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 712
    goto/16 :goto_2e6

    .line 715
    :pswitch_62f
    add-int/lit8 v19, v23, 0x1

    .line 716
    if-eqz v33, :cond_64c

    const/4 v9, 0x0

    .line 717
    :goto_634
    if-eqz v9, :cond_63b

    array-length v10, v9

    move/from16 v0, v23

    if-lt v0, v10, :cond_657

    :cond_63b
    const/4 v9, 0x0

    move-object/from16 v20, v9

    .line 718
    :goto_63e
    if-eqz v20, :cond_728

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-gtz v9, :cond_660

    move/from16 v4, v19

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 716
    :cond_64c
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModParts;->CUT:Ljava/util/HashMap;

    move-object/from16 v0, p1

    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    goto :goto_634

    .line 717
    :cond_657
    aget-object v9, v9, v23

    invoke-static {v9}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v9

    move-object/from16 v20, v9

    goto :goto_63e

    .line 719
    :cond_660
    float-to-int v8, v8

    .line 720
    move-object/from16 v0, v27

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ang:F

    move-wide/from16 v0, p6

    move/from16 v2, v23

    invoke-static {v8, v0, v1, v2, v9}, Lfr/testudo/spacecorsair/mod/ModParts;->spinAngle(IJIF)F

    move-result v9

    .line 721
    if-nez v8, :cond_6cc

    const/high16 v8, 0x3f800000    # 1.0f

    const v10, 0x3d75c28f    # 0.06f

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3f000000    # 0.5f

    move-wide/from16 v0, p6

    long-to-double v14, v0

    const-wide v16, 0x40a3880000000000L    # 2500.0

    div-double v14, v14, v16

    move/from16 v0, v23

    int-to-double v0, v0

    move-wide/from16 v16, v0

    add-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v13, v14

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    mul-float/2addr v10, v11

    sub-float/2addr v8, v10

    .line 722
    :goto_692
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 723
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v21, v0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v6

    mul-float v4, v4, p4

    mul-float v22, v4, v8

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v7

    mul-float v8, v4, p4

    add-float v9, v9, p5

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    move-object/from16 v4, v20

    move/from16 v6, v21

    move/from16 v7, v22

    invoke-static/range {v4 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    move/from16 v4, v19

    move/from16 v5, v24

    .line 724
    goto/16 :goto_2e6

    .line 721
    :cond_6cc
    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_692

    .line 727
    :pswitch_6cf
    const v10, 0x3c23d70a    # 0.01f

    cmpg-float v10, v34, v10

    if-gtz v10, :cond_6dc

    move/from16 v4, v23

    move/from16 v5, v24

    goto/16 :goto_2e6

    .line 728
    :cond_6dc
    const/4 v10, 0x0

    sub-float/2addr v8, v4

    mul-float v8, v8, p4

    mul-float v11, v8, v34

    sub-float v8, v9, v5

    mul-float v8, v8, p4

    mul-float v12, v8, v34

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    move v8, v4

    move v9, v5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    move/from16 v5, v24

    .line 729
    goto/16 :goto_2e6

    .line 732
    :pswitch_6f7
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    move v8, v4

    move v9, v5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V
    :try_end_703
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_703} :catch_713
    .catchall {:try_start_42 .. :try_end_703} :catchall_71e

    move/from16 v4, v23

    move/from16 v5, v24

    .line 733
    goto/16 :goto_2e6

    .line 740
    :cond_709
    sput-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 741
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 742
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto/16 :goto_8

    .line 737
    :catch_713
    move-exception v4

    .line 740
    sput-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 741
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 742
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto/16 :goto_8

    .line 740
    :catchall_71e
    move-exception v4

    sput-boolean v29, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 741
    const/4 v5, 0x0

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 742
    const/4 v5, 0x0

    sput-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    .line 743
    throw v4

    :cond_728
    move/from16 v4, v19

    move/from16 v5, v24

    goto/16 :goto_2e6

    :cond_72e
    move/from16 v26, v4

    goto/16 :goto_216

    :cond_732
    move-object/from16 v27, v4

    goto/16 :goto_7d

    :cond_736
    move-object v8, v5

    goto/16 :goto_5f

    .line 649
    nop

    :pswitch_data_73a
    .packed-switch 0x0
        :pswitch_353
        :pswitch_3bf
        :pswitch_3e7
        :pswitch_460
        :pswitch_4f5
        :pswitch_4f5
        :pswitch_56f
        :pswitch_601
        :pswitch_62f
        :pswitch_6cf
        :pswitch_6f7
    .end packed-switch
.end method

.method static ease(F)F
    .registers 4

    .prologue
    .line 503
    mul-float v0, p0, p0

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p0

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method static fired(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 550
    if-nez p0, :cond_3

    .line 557
    :cond_2
    :goto_2
    return-void

    .line 551
    :cond_3
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModParts$S;

    .line 552
    if-eqz v0, :cond_2

    .line 553
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_13} :catch_14

    goto :goto_2

    .line 554
    :catch_14
    move-exception v0

    goto :goto_2
.end method

.method static gimbal(F)F
    .registers 5

    .prologue
    const/high16 v0, 0x41000000    # 8.0f

    const/high16 v1, -0x3f000000    # -8.0f

    .line 508
    neg-float v2, p0

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    .line 509
    cmpl-float v3, v2, v0

    if-lez v3, :cond_e

    :goto_d
    return v0

    :cond_e
    cmpg-float v0, v2, v1

    if-gez v0, :cond_14

    move v0, v1

    goto :goto_d

    :cond_14
    move v0, v2

    goto :goto_d
.end method

.method private static glowOf(Ljava/lang/String;)[F
    .registers 3

    .prologue
    .line 481
    const-string v0, "pol_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "pol_"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 482
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 483
    if-nez v0, :cond_26

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v1, "tempest"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    :cond_26
    return-object v0
.end method

.method private static half(FFFFF)V
    .registers 16

    .prologue
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 762
    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p0

    move v5, p1

    move v7, p4

    move v8, v6

    move v10, v9

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    .line 763
    return-void
.end method

.method static launch(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 562
    if-nez p0, :cond_c

    const/4 v0, 0x0

    .line 563
    :goto_3
    if-eqz v0, :cond_b

    :try_start_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->launchAt:J

    .line 567
    :cond_b
    :goto_b
    return-void

    .line 562
    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModParts$S;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_3

    .line 564
    :catch_15
    move-exception v0

    goto :goto_b
.end method

.method static mountsUv(Ljava/lang/String;I)[F
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v0, 0x0

    .line 453
    :try_start_4
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShips;->HULLS:[Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    array-length v4, v3

    move v1, v2

    :goto_8
    if-ge v1, v4, :cond_2b

    aget-object v6, v3, v1

    .line 454
    if-eqz v6, :cond_16

    iget-object v5, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19

    .line 453
    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 455
    :cond_19
    invoke-static {v6, p1}, Lfr/testudo/spacecorsair/mod/ModV38;->pads(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)[Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v5

    .line 456
    iget v1, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->size:I

    int-to-float v4, v1

    .line 458
    if-eqz v5, :cond_2c

    array-length v1, v5

    move v3, v1

    .line 465
    :goto_24
    const/4 v1, 0x0

    cmpg-float v1, v4, v1

    if-lez v1, :cond_2b

    if-gtz v3, :cond_4a

    .line 477
    :cond_2b
    :goto_2b
    return-object v0

    .line 460
    :cond_2c
    iget-object v1, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v1, :cond_2b

    iget-object v1, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonPos:[Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_2b

    .line 461
    iget-object v1, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget-object v5, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonPos:[Lfr/testudo/spacecorsair/engine/Vector2;

    .line 462
    iget-object v1, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonCount:I

    array-length v3, v5

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 463
    iget-object v3, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v3, v3, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v4, v3

    move v3, v1

    goto :goto_24

    .line 466
    :cond_4a
    mul-int/lit8 v1, v3, 0x2

    new-array v1, v1, [F

    .line 467
    :goto_4e
    if-ge v2, v3, :cond_6d

    .line 468
    aget-object v6, v5, v2

    if-eqz v6, :cond_2b

    .line 469
    mul-int/lit8 v6, v2, 0x2

    aget-object v7, v5, v2

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v7, v4

    add-float/2addr v7, v8

    aput v7, v1, v6

    .line 470
    mul-int/lit8 v6, v2, 0x2

    add-int/lit8 v6, v6, 0x1

    aget-object v7, v5, v2

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float/2addr v7, v4

    add-float/2addr v7, v8

    aput v7, v1, v6
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_6a} :catch_6f

    .line 467
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_6d
    move-object v0, v1

    .line 472
    goto :goto_2b

    .line 474
    :catch_6f
    move-exception v1

    goto :goto_2b
.end method

.method static parts(Ljava/lang/String;)[F
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 411
    if-nez p0, :cond_4

    .line 420
    :goto_3
    return-object v2

    .line 412
    :cond_4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 413
    if-nez v0, :cond_38

    .line 414
    const-string v0, "pol_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "pol_"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 415
    :goto_21
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 416
    if-nez v0, :cond_2f

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModParts;->stageRecoil(Ljava/lang/String;)[F

    move-result-object v0

    .line 417
    :cond_2f
    if-nez v0, :cond_33

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->NONE:[F

    .line 418
    :cond_33
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    :cond_38
    array-length v1, v0

    if-nez v1, :cond_3c

    move-object v0, v2

    :cond_3c
    move-object v2, v0

    goto :goto_3

    :cond_3e
    move-object v1, p0

    .line 414
    goto :goto_21
.end method

.method static pulse(J)F
    .registers 6

    .prologue
    .line 534
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_c

    const-wide/16 v0, 0x1a4

    cmp-long v0, p0, v0

    if-ltz v0, :cond_e

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0

    :cond_e
    const/high16 v0, 0x3f800000    # 1.0f

    long-to-float v1, p0

    const/high16 v2, 0x43d20000    # 420.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    goto :goto_d
.end method

.method static recoil(J)F
    .registers 6

    .prologue
    const v2, 0x3e4ccccd    # 0.2f

    .line 489
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_f

    const-wide/16 v0, 0xaa

    cmp-long v0, p0, v0

    if-ltz v0, :cond_11

    :cond_f
    const/4 v0, 0x0

    .line 491
    :goto_10
    return v0

    .line 490
    :cond_11
    long-to-float v0, p0

    const/high16 v1, 0x432a0000    # 170.0f

    div-float/2addr v0, v1

    .line 491
    cmpg-float v1, v0, v2

    if-gez v1, :cond_1b

    div-float/2addr v0, v2

    goto :goto_10

    :cond_1b
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    const v1, 0x3f4ccccd    # 0.8f

    div-float/2addr v0, v1

    goto :goto_10
.end method

.method static ringRate(F)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 528
    cmpg-float v2, p0, v0

    if-gez v2, :cond_f

    move p0, v0

    .line 529
    :cond_8
    :goto_8
    const/high16 v0, 0x41c80000    # 25.0f

    const/high16 v1, 0x43960000    # 300.0f

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    return v0

    .line 528
    :cond_f
    cmpl-float v0, p0, v1

    if-lez v0, :cond_8

    move p0, v1

    goto :goto_8
.end method

.method static skill()V
    .registers 2

    .prologue
    .line 571
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    .line 572
    return-void
.end method

.method static spinAngle(IJIF)F
    .registers 14

    .prologue
    const/4 v0, 0x1

    .line 521
    if-ne p0, v0, :cond_1b

    const/high16 v0, 0x41700000    # 15.0f

    long-to-double v2, p1

    const-wide v4, 0x40a7700000000000L    # 3000.0

    div-double/2addr v2, v4

    int-to-double v4, p3

    const-wide v6, 0x3ffe666666666666L    # 1.9

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v0, v1

    .line 523
    :goto_1a
    return v0

    .line 522
    :cond_1b
    const/4 v1, 0x2

    if-ne p0, v1, :cond_23

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float v0, p4, v0

    goto :goto_1a

    .line 523
    :cond_23
    const-wide/16 v2, 0x7530

    rem-long v2, p1, v2

    long-to-float v1, v2

    const v2, 0x3c449ba6    # 0.012f

    mul-float/2addr v1, v2

    rem-int/lit8 v2, p3, 0x2

    if-nez v2, :cond_33

    :goto_30
    int-to-float v0, v0

    mul-float/2addr v0, v1

    goto :goto_1a

    :cond_33
    const/4 v0, -0x1

    goto :goto_30
.end method

.method static stageRecoil(Ljava/lang/String;)[F
    .registers 13

    .prologue
    const/high16 v4, -0x40800000    # -1.0f

    const/4 v2, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v3, 0x0

    .line 427
    if-nez p0, :cond_16

    const/4 v0, -0x1

    .line 428
    :goto_a
    if-lez v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v5, v0, 0x7

    if-eq v1, v5, :cond_1d

    :cond_14
    move-object v0, v3

    .line 447
    :cond_15
    :goto_15
    return-object v0

    .line 427
    :cond_16
    const-string v0, "_stage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    goto :goto_a

    .line 429
    :cond_1d
    add-int/lit8 v1, v0, 0x6

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v6, v1, -0x30

    .line 430
    const/4 v1, 0x1

    if-lt v6, v1, :cond_2b

    const/4 v1, 0x5

    if-le v6, v1, :cond_2d

    :cond_2b
    move-object v0, v3

    goto :goto_15

    .line 431
    :cond_2d
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 432
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 433
    if-nez v0, :cond_3d

    move-object v0, v3

    goto :goto_15

    :cond_3d
    move v1, v2

    .line 435
    :goto_3e
    add-int/lit8 v5, v1, 0x8

    array-length v8, v0

    if-gt v5, v8, :cond_b9

    aget v5, v0, v1

    float-to-int v5, v5

    if-nez v5, :cond_58

    add-int/lit8 v4, v1, 0x4

    aget v4, v0, v4

    add-int/lit8 v1, v1, 0x5

    aget v0, v0, v1

    move v1, v0

    move v5, v4

    .line 436
    :goto_52
    cmpg-float v0, v5, v10

    if-gtz v0, :cond_5b

    move-object v0, v3

    goto :goto_15

    .line 435
    :cond_58
    add-int/lit8 v1, v1, 0x8

    goto :goto_3e

    .line 437
    :cond_5b
    invoke-static {v7, v6}, Lfr/testudo/spacecorsair/mod/ModParts;->mountsUv(Ljava/lang/String;I)[F

    move-result-object v4

    .line 438
    if-eqz v4, :cond_64

    array-length v0, v4

    if-nez v0, :cond_66

    :cond_64
    move-object v0, v3

    goto :goto_15

    .line 439
    :cond_66
    array-length v0, v4

    div-int/lit8 v0, v0, 0x2

    mul-int/lit8 v0, v0, 0x8

    new-array v0, v0, [F

    .line 440
    :goto_6d
    array-length v6, v4

    div-int/lit8 v6, v6, 0x2

    if-ge v2, v6, :cond_15

    .line 441
    mul-int/lit8 v6, v2, 0x2

    aget v6, v4, v6

    mul-int/lit8 v7, v2, 0x2

    add-int/lit8 v7, v7, 0x1

    aget v7, v4, v7

    .line 442
    sub-float v8, v6, v5

    cmpg-float v8, v8, v10

    if-ltz v8, :cond_94

    add-float v8, v6, v5

    cmpl-float v8, v8, v11

    if-gtz v8, :cond_94

    sub-float v8, v7, v1

    cmpg-float v8, v8, v10

    if-ltz v8, :cond_94

    add-float v8, v7, v1

    cmpl-float v8, v8, v11

    if-lez v8, :cond_96

    :cond_94
    move-object v0, v3

    goto :goto_15

    .line 443
    :cond_96
    mul-int/lit8 v8, v2, 0x8

    .line 444
    aput v10, v0, v8

    add-int/lit8 v9, v8, 0x1

    aput v11, v0, v9

    add-int/lit8 v9, v8, 0x2

    aput v6, v0, v9

    add-int/lit8 v9, v8, 0x3

    aput v7, v0, v9

    .line 445
    add-int/lit8 v9, v8, 0x4

    aput v5, v0, v9

    add-int/lit8 v9, v8, 0x5

    aput v1, v0, v9

    add-int/lit8 v9, v8, 0x6

    aput v6, v0, v9

    add-int/lit8 v6, v8, 0x7

    aput v7, v0, v6

    .line 440
    add-int/lit8 v2, v2, 0x1

    goto :goto_6d

    :cond_b9
    move v1, v4

    move v5, v4

    goto :goto_52
.end method

.method static step(FFZ)F
    .registers 7

    .prologue
    const/high16 v2, 0x42c80000    # 100.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 496
    cmpg-float v3, p1, v0

    if-gtz v3, :cond_a

    .line 499
    :goto_9
    return p0

    .line 497
    :cond_a
    cmpl-float v3, p1, v2

    if-lez v3, :cond_f

    move p1, v2

    .line 498
    :cond_f
    if-eqz p2, :cond_1c

    const/high16 v2, 0x43340000    # 180.0f

    div-float v2, p1, v2

    :goto_15
    add-float/2addr v2, p0

    .line 499
    cmpg-float v3, v2, v0

    if-gez v3, :cond_21

    :goto_1a
    move p0, v0

    goto :goto_9

    .line 498
    :cond_1c
    neg-float v2, p1

    const/high16 v3, 0x43fa0000    # 500.0f

    div-float/2addr v2, v3

    goto :goto_15

    .line 499
    :cond_21
    cmpl-float v0, v2, v1

    if-lez v0, :cond_27

    move v0, v1

    goto :goto_1a

    :cond_27
    move v0, v2

    goto :goto_1a
.end method

.method static wrap(F)F
    .registers 4

    .prologue
    const/high16 v2, 0x43b40000    # 360.0f

    .line 513
    rem-float v0, p0, v2

    .line 514
    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_b

    sub-float/2addr v0, v2

    .line 515
    :cond_b
    const/high16 v1, -0x3ccc0000    # -180.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_12

    add-float/2addr v0, v2

    .line 516
    :cond_12
    return v0
.end method
