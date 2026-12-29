.class public final Lfr/testudo/spacecorsair/mod/ModStationGuns;
.super Ljava/lang/Object;
.source "ModStationGuns.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;,
        Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;
    }
.end annotation


# static fields
.field static final ACTIVE:F = 9000.0f

.field static final AIM_MS:J = 0x190L

.field static final AIM_TOLERANCE:F = 8.0f

.field static final BASE_DPS:F = 2.5f

.field public static final CIVIL:I = 0x5

.field static final DOOM_SHARE:F = 0.15f

.field public static final DRONE:I = 0x1

.field public static final ENEMY_NPC:I = 0x3

.field public static final FACTION_WING:I = 0x4

.field public static final FLAGSHIP:I = 0x6

.field static final HULL_FLOOR:F = 0.1f

.field static final MOUNTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final NEUTRAL:Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

.field static final NEUTRAL_TEX:Ljava/lang/String; = "hw_turret_cap_spartan"

.field static final OUTPOST_DPS:F = 1.5f

.field public static final PLAYER:I = 0x0

.field public static final PROTECTED:I = 0x2

.field static final REPAIR_DELAY_MS:J = 0x2bf20L

.field static final REPAIR_MS:J = 0x493e0L

.field static final RESIST:[F

.field static final SAFE_CAP:I = 0x3

.field static final SCAN_MS:J = 0x3e8L

.field static final STOCK_MOUNTS:[F

.field static final TOP_CAP:I = 0x28

.field static final TURRET:F = 0.15f

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final aim:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final enemies:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static final hulls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;",
            ">;"
        }
    .end annotation
.end field

.field private static level:Lfr/testudo/spacecorsair/game/levels/LevelId;

.field private static final mz:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final posts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;",
            ">;"
        }
    .end annotation
.end field

.field private static scanLeft:J


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .prologue
    const/4 v1, 0x1

    const/4 v13, 0x4

    const/16 v12, 0x8

    .line 69
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    const v2, 0x3e99999a    # 0.3f

    const/16 v3, 0xf0

    const/high16 v4, 0x41500000    # 13.0f

    const/high16 v5, 0x45160000    # 2400.0f

    const/high16 v6, 0x40c00000    # 6.0f

    const/high16 v8, 0x42f00000    # 120.0f

    const v9, 0x3f59999a    # 0.85f

    const v10, 0x3f666666    # 0.9f

    const/high16 v11, 0x3f800000    # 1.0f

    move v7, v1

    invoke-direct/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;-><init>(IFIFFFIFFFF)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->NEUTRAL:Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    .line 75
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_helion"

    new-array v2, v12, [F

    fill-array-data v2, :array_fe

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_ironclad"

    new-array v2, v12, [F

    fill-array-data v2, :array_112

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_kretari"

    new-array v2, v12, [F

    fill-array-data v2, :array_126

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_reaver"

    new-array v2, v12, [F

    fill-array-data v2, :array_13a

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_spartan"

    new-array v2, v12, [F

    fill-array-data v2, :array_14e

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_varn"

    new-array v2, v12, [F

    fill-array-data v2, :array_162

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_base_warden"

    new-array v2, v12, [F

    fill-array-data v2, :array_176

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_mining_1"

    new-array v2, v13, [F

    fill-array-data v2, :array_18a

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_mining_2"

    new-array v2, v13, [F

    fill-array-data v2, :array_196

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_mining_3"

    new-array v2, v13, [F

    fill-array-data v2, :array_1a2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_outpost_1"

    new-array v2, v12, [F

    fill-array-data v2, :array_1ae

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_outpost_2"

    new-array v2, v12, [F

    fill-array-data v2, :array_1c2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    const-string v1, "poi_outpost_3"

    const/4 v2, 0x6

    new-array v2, v2, [F

    fill-array-data v2, :array_1d6

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    new-array v0, v12, [F

    fill-array-data v0, :array_1e6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->STOCK_MOUNTS:[F

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    .line 117
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->aim:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->enemies:Ljava/util/ArrayList;

    .line 143
    new-array v0, v12, [F

    fill-array-data v0, :array_1fa

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->RESIST:[F

    .line 178
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    return-void

    .line 75
    :array_fe
    .array-data 4
        -0x41b6ae7d    # -0.1966f
        -0x418e075f    # -0.2363f
        0x3e49374c    # 0.1965f
        -0x418dd2f2    # -0.2365f
        -0x41af837b    # -0.2036f
        0x3e32ca58    # 0.1746f
        0x3e504817    # 0.2034f
        0x3e32e48f    # 0.1747f
    .end array-data

    .line 76
    :array_112
    .array-data 4
        -0x415e4f76    # -0.3158f
        -0x41695e9e    # -0.2942f
        0x3ea1bda5    # 0.3159f
        -0x41695183    # -0.2943f
        -0x415e425b    # -0.3159f
        0x3e9460aa    # 0.2898f
        0x3ea1d7dc    # 0.3161f
        0x3e946dc6    # 0.2899f
    .end array-data

    .line 77
    :array_126
    .array-data 4
        -0x41761e4f    # -0.2693f
        -0x41e353f8    # -0.153f
        0x3e8aa64c    # 0.2708f
        -0x41e339c1    # -0.1531f
        -0x41744674    # -0.2729f
        0x3e1de69b    # 0.1542f
        0x3e8b4396    # 0.272f
        0x3e1cc63f    # 0.1531f
    .end array-data

    .line 78
    :array_13a
    .array-data 4
        -0x416c710d    # -0.2882f
        -0x41591687    # -0.326f
        0x3e92e48f    # 0.2869f
        -0x41591687    # -0.326f
        -0x416c7e28    # -0.2881f
        0x3ea56042    # 0.323f
        0x3e92f1aa    # 0.287f
        0x3ea5460b    # 0.3228f
    .end array-data

    .line 79
    :array_14e
    .array-data 4
        0x3a03126f    # 5.0E-4f
        -0x4158793e    # -0.3272f
        -0x41543958    # -0.3355f
        0x3aebedfa    # 0.0018f
        0x3eabc6a8    # 0.3355f
        0x3ad1b717    # 0.0016f
        0x3951b717    # 2.0E-4f
        0x3ea3c9ef    # 0.3199f
    .end array-data

    .line 80
    :array_162
    .array-data 4
        -0x4217f62b    # -0.1133f
        -0x415db22d    # -0.317f
        0x3de17c1c    # 0.1101f
        -0x415f6fd2    # -0.3136f
        -0x4154c986    # -0.3344f
        0x3e541206    # 0.2071f
        0x3eab9f56    # 0.3352f
        0x3e56d5d0    # 0.2098f
    .end array-data

    .line 81
    :array_176
    .array-data 4
        -0x416bd3c3    # -0.2894f
        -0x41f5dcc6    # -0.1349f
        0x3e90624e    # 0.282f
        -0x41f43958    # -0.1365f
        -0x416f34d7    # -0.2828f
        0x3df80347    # 0.1211f
        0x3e926e98    # 0.286f
        0x3dfb7e91    # 0.1228f
    .end array-data

    .line 82
    :array_18a
    .array-data 4
        -0x418a3d71    # -0.24f
        -0x41a8f5c3    # -0.21f
        0x3e3851ec    # 0.18f
        0x3e428f5c    # 0.19f
    .end array-data

    .line 83
    :array_196
    .array-data 4
        -0x4175c28f    # -0.27f
        -0x41ae147b    # -0.205f
        0x3e99999a    # 0.3f
        0x0
    .end array-data

    .line 84
    :array_1a2
    .array-data 4
        -0x41851eb8    # -0.245f
        -0x417d70a4    # -0.255f
        0x3eae147b    # 0.34f
        0x3da3d70a    # 0.08f
    .end array-data

    .line 85
    :array_1ae
    .array-data 4
        -0x4229930c    # -0.1047f
        -0x421d14e4    # -0.1108f
        0x3dd2bd3c    # 0.1029f
        -0x421ba5e3    # -0.1115f
        -0x4229c77a    # -0.1046f
        0x3ddf6fd2    # 0.1091f
        0x3dd288ce    # 0.1028f
        0x3ddf6fd2    # 0.1091f
    .end array-data

    .line 86
    :array_1c2
    .array-data 4
        -0x423dd97f    # -0.0948f
        -0x423da512    # -0.0949f
        0x3db78034    # 0.0896f
        -0x423d07c8    # -0.0952f
        -0x423e425b
        0x3db46dc6    # 0.0881f
        0x3db645a2    # 0.089f
        0x3db2617c    # 0.0871f
    .end array-data

    .line 87
    :array_1d6
    .array-data 4
        -0x422c710d    # -0.1033f
        -0x41f7ced9    # -0.133f
        0x3dd3f7cf    # 0.1035f
        -0x41f7b4a2    # -0.1331f
        -0x46ae48e9    # -2.0E-4f
        0x3d401a37    # 0.0469f
    .end array-data

    .line 90
    :array_1e6
    .array-data 4
        -0x41800000    # -0.25f
        -0x41800000    # -0.25f
        0x3e800000    # 0.25f
        -0x41800000    # -0.25f
        -0x41800000    # -0.25f
        0x3e800000    # 0.25f
        0x3e800000    # 0.25f
        0x3e800000    # 0.25f
    .end array-data

    .line 143
    :array_1fa
    .array-data 4
        0x41c80000    # 25.0f
        0x42480000    # 50.0f
        0x42c80000    # 100.0f
        0x43160000    # 150.0f
        0x437a0000    # 250.0f
        0x43c80000    # 400.0f
        0x44160000    # 600.0f
        0x42c80000    # 100.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 4

    .prologue
    .line 150
    if-eqz p2, :cond_a

    iget-object v0, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v0, :cond_a

    if-nez p0, :cond_b

    .line 153
    :cond_a
    :goto_a
    return p1

    .line 151
    :cond_b
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_1c

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->classOf(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v0

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->resist(IF)F

    move-result p1

    goto :goto_a

    .line 152
    :cond_1c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLan;->lastDecl:Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLanCheck;->shipClass(Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;)I

    move-result v0

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->resist(IF)F

    move-result p1

    goto :goto_a
.end method

.method static danger(I)F
    .registers 5

    .prologue
    .line 132
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    add-int/lit8 v2, p0, -0x3

    int-to-float v2, v2

    const/high16 v3, 0x42140000    # 37.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method public static destroyerDps(I)F
    .registers 7

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    .line 380
    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpecByLevel;->alienRatSpec:[Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;

    sget-object v1, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpecByLevel;->UfoSpec:[Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;

    .line 381
    const/4 v2, 0x0

    array-length v3, v0

    array-length v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 382
    aget-object v3, v0, v2

    iget v3, v3, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;->shootDamage:I

    aget-object v4, v1, v2

    iget v4, v4, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;->shootDamage:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v5

    .line 383
    const/high16 v4, 0x42c80000    # 100.0f

    aget-object v0, v0, v2

    iget v0, v0, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;->shootReload:I

    aget-object v1, v1, v2

    iget v1, v1, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;->shootReload:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr v0, v5

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 384
    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v3

    div-float v0, v1, v0

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->curve(I)F
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3b} :catch_3e

    move-result v1

    mul-float/2addr v0, v1

    .line 386
    :goto_3d
    return v0

    .line 385
    :catch_3e
    move-exception v0

    .line 386
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->curve(I)F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_3d
.end method

.method static disabled(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 190
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    .line 191
    if-eqz v0, :cond_10

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static doomShare()F
    .registers 1

    .prologue
    .line 137
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    :goto_5
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->doomShare(I)F

    move-result v0

    return v0

    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    iget v0, v0, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    goto :goto_5
.end method

.method static doomShare(I)F
    .registers 5

    .prologue
    .line 139
    const v0, 0x3e19999a    # 0.15f

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->danger(I)F

    move-result v3

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method static doomed(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 5

    .prologue
    .line 182
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    .line 183
    if-nez v0, :cond_14

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;-><init>()V

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    :cond_14
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    .line 185
    invoke-virtual {v0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->hit(F)V

    .line 186
    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    if-eqz v0, :cond_3f

    if-nez v1, :cond_3f

    const-string v0, "stationhull"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disabled "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :cond_3f
    return-void
.end method

.method static draw(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 15

    .prologue
    const/4 v10, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 494
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-nez v0, :cond_8

    .line 509
    :cond_7
    return-void

    .line 495
    :cond_8
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->drawHull(Lfr/testudo/spacecorsair/business/Element;)V

    .line 496
    :cond_13
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->post(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    move-result-object v12

    .line 497
    if-eqz v12, :cond_7

    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->art:Ljava/lang/String;

    if-eqz v0, :cond_25

    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 498
    :cond_25
    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    array-length v0, v0

    div-int/lit8 v13, v0, 0x2

    move v11, v10

    .line 499
    :goto_2b
    if-ge v11, v13, :cond_7

    .line 500
    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget v1, v1, Lfr/testudo/spacecorsair/business/world/station/Station;->spin:F

    iget-object v2, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v3, v11, 0x2

    aget v2, v2, v3

    iget v3, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v2, v3

    iget-object v3, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v4, v11, 0x2

    add-int/lit8 v4, v4, 0x1

    aget v3, v3, v4

    iget v4, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 501
    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    aget v5, v0, v11

    .line 502
    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    aget v0, v0, v11

    if-lez v0, :cond_7e

    .line 503
    iget v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, v1

    iget-object v1, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    aget v1, v1, v11

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    .line 504
    float-to-double v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 505
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v4, v8

    neg-float v4, v4

    mul-float/2addr v4, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v0, v2

    invoke-virtual {v1, v4, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 507
    :cond_7e
    iget-object v0, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->tex:Ljava/lang/String;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v3, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    iget v4, v12, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    move v7, v6

    move v8, v6

    move v9, v6

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 499
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_2b
.end method

.method private static drawHull(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 8

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 204
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    .line 205
    if-nez v0, :cond_e

    .line 212
    :goto_d
    return-void

    .line 206
    :cond_e
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    .line 207
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    if-nez v1, :cond_32

    new-instance v1, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v1, v3, v3}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    const/high16 v4, 0x43200000    # 160.0f

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    float-to-int v4, v4

    const/16 v6, 0x14

    invoke-static {v1, v4, v6}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->newGreen(Lfr/testudo/spacecorsair/engine/Vector2;II)Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    move-result-object v1

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    .line 208
    :cond_32
    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    if-eqz v1, :cond_68

    move v1, v2

    :goto_39
    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    if-eqz v4, :cond_6a

    move v4, v3

    :goto_3e
    invoke-virtual {v6, v2, v1, v4, v3}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->setValueColor(FFFF)V

    .line 209
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    const/high16 v2, 0x42c80000    # 100.0f

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    mul-float/2addr v2, v4

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->setValue(F)V

    .line 210
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v2, v4

    invoke-virtual {v1, v3, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 211
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    invoke-virtual {v1, v2, v0}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/hud/InfoBar;)V

    goto :goto_d

    :cond_68
    move v1, v3

    .line 208
    goto :goto_39

    :cond_6a
    move v4, v2

    goto :goto_3e
.end method

.method static factionOf(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/game/levels/LevelId;)I
    .registers 4

    .prologue
    .line 371
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/AlienTradeStation;

    if-eqz v0, :cond_b

    const-string v0, "kretari"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModRep;->index(Ljava/lang/String;)I

    move-result v0

    .line 374
    :goto_a
    return v0

    .line 372
    :cond_b
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSector;->basePoint(Lfr/testudo/spacecorsair/game/levels/LevelId;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_22

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    const/high16 v1, 0x42480000    # 50.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_22

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSector;->baseFaction(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v0

    goto :goto_a

    .line 374
    :cond_22
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModMap;->owner(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v0

    goto :goto_a
.end method

.method static factionOfSender(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 3

    .prologue
    .line 112
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_25

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    if-ne v0, p0, :cond_21

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    .line 113
    :goto_20
    return v0

    .line 112
    :cond_21
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 113
    :cond_25
    const/4 v0, -0x1

    goto :goto_20
.end method

.method private static fire(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 28

    .prologue
    .line 470
    move/from16 v0, p3

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 471
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    move/from16 v16, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    neg-float v0, v2

    move/from16 v17, v0

    .line 472
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    mul-float v3, v3, v16

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    add-float v18, v2, v3

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    mul-float v3, v3, v17

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    add-float v19, v2, v3

    .line 473
    const/4 v2, 0x0

    move v11, v2

    :goto_38
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->shots:I

    if-ge v11, v2, :cond_d7

    .line 474
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->shots:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_c6

    int-to-float v2, v11

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->shots:I

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->spread:F

    mul-float/2addr v2, v3

    :goto_56
    add-float v12, p3, v2

    .line 475
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    const/4 v4, 0x6

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    move-object/from16 v0, p1

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    move-object/from16 v0, p1

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move-object/from16 v0, p1

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    aget-object v10, v3, v10

    move/from16 v3, p5

    .line 476
    invoke-virtual/range {v2 .. v10}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    .line 477
    invoke-virtual/range {p6 .. p6}, Lfr/testudo/spacecorsair/business/Element;->getLevel()I

    move-result v3

    iput v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->level:I

    .line 478
    iget-object v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v3, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 479
    iget-object v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v4, 0x0

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->speed:F

    neg-float v5, v5

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    float-to-double v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 480
    iput v12, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->spin:F

    .line 481
    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    const v4, 0x3f933333    # 1.15f

    mul-float/2addr v3, v4

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->speed:F

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    float-to-long v4, v3

    iput-wide v4, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    .line 482
    sget-object v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v3, v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 473
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto/16 :goto_38

    .line 474
    :cond_c6
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v2, v4

    double-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->spread:F

    mul-float/2addr v2, v3

    goto :goto_56

    .line 484
    :cond_d7
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_186

    const/high16 v9, 0x43200000    # 160.0f

    .line 485
    :goto_e0
    const-string v2, "fx_core"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x430c0000    # 140.0f

    const v3, 0x3e99999a    # 0.3f

    mul-float v8, v9, v3

    move-object/from16 v0, p1

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    move-object/from16 v0, p1

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    move-object/from16 v0, p1

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, v18

    move/from16 v4, v19

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 486
    const-string v2, "fx_glow"

    const/high16 v3, 0x42200000    # 40.0f

    mul-float v5, v16, v3

    const/high16 v3, 0x42200000    # 40.0f

    mul-float v6, v17, v3

    const/high16 v7, 0x435c0000    # 220.0f

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v8, v9, v3

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v9, v3

    move-object/from16 v0, p1

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    const v4, 0x3f666666    # 0.9f

    mul-float v11, v3, v4

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v12, v3, v4

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, v18

    move/from16 v4, v19

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 487
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p7

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    invoke-virtual {v4, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v4

    const v5, 0x459c4000    # 5000.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 488
    const v3, 0x3d4ccccd    # 0.05f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_185

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->SOUND:[Ljava/lang/String;

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    aget-object v3, v3, v4

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v2

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    if-ltz v2, :cond_194

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->PITCH:[F

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    aget v2, v2, v5

    :goto_16f
    const v5, 0x3f733333    # 0.95f

    const v6, 0x3f866666    # 1.05f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    mul-float/2addr v2, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->GAP:[J

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    aget-wide v6, v5, v6

    invoke-static {v3, v4, v2, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 489
    :cond_185
    return-void

    .line 484
    :cond_186
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    if-nez v2, :cond_190

    const/high16 v9, 0x42f00000    # 120.0f

    goto/16 :goto_e0

    :cond_190
    const/high16 v9, 0x42a00000    # 80.0f

    goto/16 :goto_e0

    .line 488
    :cond_194
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_16f
.end method

.method private static guns(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/LevelId;J)V
    .registers 22

    .prologue
    .line 398
    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->aimLeft:J

    sub-long v2, v2, p3

    move-object/from16 v0, p0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->aimLeft:J

    .line 399
    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->aimLeft:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2a

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_38

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p2

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 400
    :cond_2a
    const-wide/16 v2, 0x190

    move-object/from16 v0, p0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->aimLeft:J

    .line 401
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->pick(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/LevelId;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 403
    :cond_38
    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 404
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    array-length v2, v2

    div-int/lit8 v11, v2, 0x2

    .line 405
    const/4 v2, 0x0

    move v10, v2

    :goto_45
    if-ge v10, v11, :cond_205

    .line 406
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->guns:[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->guns:[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    array-length v3, v3

    rem-int v3, v10, v3

    aget-object v3, v2, v3

    .line 407
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    aget v2, v2, v10

    if-lez v2, :cond_68

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    aget v4, v2, v10

    int-to-long v4, v4

    sub-long v4, v4, p3

    long-to-int v4, v4

    aput v4, v2, v10

    .line 408
    :cond_68
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    aget v2, v2, v10

    if-lez v2, :cond_7c

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    aget v4, v2, v10

    int-to-long v4, v4

    sub-long v4, v4, p3

    long-to-int v4, v4

    aput v4, v2, v10

    .line 409
    :cond_7c
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget v4, v4, Lfr/testudo/spacecorsair/business/world/station/Station;->spin:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v6, v10, 0x2

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v7, v10, 0x2

    add-int/lit8 v7, v7, 0x1

    aget v6, v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v6, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 410
    move-object/from16 v0, p0

    invoke-static {v0, v10}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->outward(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;I)F

    move-result v2

    .line 411
    if-nez v8, :cond_158

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    .line 412
    :goto_b4
    if-eqz v8, :cond_162

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    if-eqz v4, :cond_162

    const/high16 v4, 0x44160000    # 600.0f

    .line 413
    :goto_be
    if-eqz v8, :cond_165

    sub-float v4, v6, v4

    iget v5, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    cmpg-float v4, v4, v5

    if-gez v4, :cond_165

    const/4 v4, 0x1

    .line 414
    :goto_c9
    if-eqz v4, :cond_111

    .line 415
    iget v2, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->speed:F

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v2, v5

    div-float v2, v6, v2

    .line 416
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModStationGuns;->aim:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, v8, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v9, v8, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v9, v12

    mul-float/2addr v9, v2

    add-float/2addr v7, v9

    iget-object v9, v8, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v12, v8, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v13, 0x42c80000    # 100.0f

    mul-float/2addr v12, v13

    mul-float/2addr v2, v12

    add-float/2addr v2, v9

    invoke-virtual {v5, v7, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 417
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->aim:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v5

    float-to-double v12, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->aim:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v2, v5

    float-to-double v14, v2

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v12

    double-to-float v2, v12

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v2, v5

    .line 419
    :cond_111
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    aget v5, v5, v10

    sub-float/2addr v2, v5

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v2

    .line 420
    iget v5, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->turn:F

    move-wide/from16 v0, p3

    long-to-float v7, v0

    mul-float/2addr v5, v7

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v5, v7

    .line 421
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    aget v9, v9, v10

    neg-float v12, v5

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v12, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v5, v9

    invoke-static {v5}, Lfr/testudo/spacecorsair/business/Element;->normalizeSpin(F)F

    move-result v5

    aput v5, v7, v10

    .line 422
    if-eqz v4, :cond_153

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    aget v4, v4, v10

    if-gtz v4, :cond_153

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x41000000    # 8.0f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_168

    .line 405
    :cond_153
    :goto_153
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto/16 :goto_45

    .line 411
    :cond_158
    iget-object v4, v8, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    goto/16 :goto_b4

    .line 412
    :cond_162
    const/4 v4, 0x0

    goto/16 :goto_be

    .line 413
    :cond_165
    const/4 v4, 0x0

    goto/16 :goto_c9

    .line 423
    :cond_168
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->reload:I

    int-to-float v4, v4

    const v5, 0x3f666666    # 0.9f

    const v7, 0x3e4ccccd    # 0.2f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    double-to-float v9, v12

    mul-float/2addr v7, v9

    add-float/2addr v5, v7

    mul-float/2addr v4, v5

    float-to-int v4, v4

    aput v4, v2, v10

    .line 424
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    const/16 v4, 0xa0

    aput v4, v2, v10

    .line 426
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->shot:F

    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->reload:I

    int-to-float v4, v4

    mul-float/2addr v2, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v2, v4

    const/4 v4, 0x1

    iget v5, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->shots:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float v7, v2, v4

    .line 427
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    aget v5, v2, v10

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->fire(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 428
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->logged:Z

    if-nez v2, :cond_153

    const-string v2, "corsair_nodialog"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_153

    .line 429
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->logged:Z

    .line 430
    const-string v2, "ModStationGuns"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->art:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " f="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " fire at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " dmg="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_153

    .line 433
    :cond_205
    return-void
.end method

.method static hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 244
    if-eqz p1, :cond_8

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_9

    .line 253
    :cond_8
    :goto_8
    return v1

    .line 245
    :cond_9
    instance-of v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_1c

    const-string v0, ""

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->playerWanted()Z

    move-result v2

    check-cast p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-boolean v3, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    invoke-static {p0, v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rule(IILjava/lang/String;ZZ)Z

    move-result v1

    goto :goto_8

    .line 246
    :cond_1c
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_8

    .line 247
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_31

    const-string v2, ""

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->playerWanted()Z

    move-result v3

    invoke-static {p0, v0, v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rule(IILjava/lang/String;ZZ)Z

    move-result v1

    goto :goto_8

    .line 248
    :cond_31
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 249
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    .line 250
    if-eqz v2, :cond_50

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v3, :cond_4e

    const/4 v3, 0x6

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-static {p0, v3, v2, v1, v1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rule(IILjava/lang/String;ZZ)Z

    move-result v2

    if-eqz v2, :cond_4e

    :goto_4c
    move v1, v0

    goto :goto_8

    :cond_4e
    move v0, v1

    goto :goto_4c

    .line 251
    :cond_50
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_5e

    const/4 v0, 0x3

    invoke-static {p1, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->npcFaction(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2, v1, v1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rule(IILjava/lang/String;ZZ)Z

    move-result v1

    goto :goto_8

    .line 252
    :cond_5e
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v0, :cond_8

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSector;->factionShip(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x4

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2, v1, v1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rule(IILjava/lang/String;ZZ)Z

    move-result v1

    goto :goto_8
.end method

.method static ignore(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 6

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 281
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v0, :cond_24

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v0, :cond_24

    move v1, v2

    .line 282
    :goto_10
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v0, :cond_26

    move-object v0, p1

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v0, :cond_26

    move v0, v2

    .line 283
    :goto_1e
    if-nez v1, :cond_28

    if-nez v0, :cond_28

    move v2, v3

    .line 285
    :cond_23
    :goto_23
    return v2

    :cond_24
    move v1, v3

    .line 281
    goto :goto_10

    :cond_26
    move v0, v3

    .line 282
    goto :goto_1e

    .line 284
    :cond_28
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v0, :cond_30

    instance-of v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v0, :cond_23

    .line 285
    :cond_30
    if-eqz v1, :cond_3e

    check-cast p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->side(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-eq v0, v2, :cond_23

    move v2, v3

    goto :goto_23

    :cond_3e
    check-cast p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0, p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->side(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-eq v0, v2, :cond_23

    move v2, v3

    goto :goto_23
.end method

.method static npcFaction(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 231
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v0

    .line 232
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_d

    .line 236
    :goto_c
    return-object v0

    .line 233
    :cond_d
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienRat;

    if-nez v0, :cond_1d

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;

    if-nez v0, :cond_1d

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienBlatte;

    if-nez v0, :cond_1d

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienTourelle;

    if-eqz v0, :cond_20

    :cond_1d
    const-string v0, "kretari"

    goto :goto_c

    .line 234
    :cond_20
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModMap;->owner(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v0

    .line 235
    if-ltz v0, :cond_37

    const-string v1, "reaver"

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v0, v2, v0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "reaver"

    goto :goto_c

    .line 236
    :cond_37
    const-string v0, ""

    goto :goto_c
.end method

.method private static outward(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;I)F
    .registers 7

    .prologue
    .line 391
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v1, p1, 0x2

    aget v0, v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    mul-int/lit8 v2, p1, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v1, v1, v2

    .line 392
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget v3, v3, Lfr/testudo/spacecorsair/business/world/station/Station;->spin:F

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v0, v4

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    mul-float/2addr v1, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v0, v1, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 393
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->mz:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v3, v3, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    add-float/2addr v0, v1

    return v0
.end method

.method private static pick(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/LevelId;)Lfr/testudo/spacecorsair/business/Element;
    .registers 10

    .prologue
    const/4 v5, 0x0

    .line 437
    const/4 v2, 0x0

    .line 438
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->range:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    add-float/2addr v1, v0

    .line 439
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    invoke-static {v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 440
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v3, v3, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    .line 441
    cmpg-float v3, v0, v1

    if-gez v3, :cond_d3

    .line 443
    :goto_20
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->enemies:Ljava/util/ArrayList;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    move v4, v5

    move v2, v0

    move-object v3, p1

    .line 444
    :goto_28
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->enemies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_53

    .line 445
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->enemies:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 446
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v6, v6, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    .line 447
    cmpg-float v6, v1, v2

    if-gez v6, :cond_cf

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    invoke-static {v6, v0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v6

    if-eqz v6, :cond_cf

    .line 444
    :goto_4e
    add-int/lit8 v4, v4, 0x1

    move v2, v1

    move-object v3, v0

    goto :goto_28

    .line 449
    :cond_53
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    if-ltz v0, :cond_8b

    .line 450
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->caps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_61
    :goto_61
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 451
    if-eqz v0, :cond_61

    .line 452
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v6, v6, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    const/high16 v6, 0x44160000    # 600.0f

    sub-float/2addr v1, v6

    .line 453
    cmpg-float v6, v1, v2

    if-gez v6, :cond_61

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    invoke-static {v6, v0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v6

    if-eqz v6, :cond_61

    move v2, v1

    move-object v3, v0

    goto :goto_61

    .line 456
    :cond_8b
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    if-ltz v0, :cond_c9

    .line 457
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 458
    :goto_97
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_c9

    .line 459
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 460
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v1, :cond_b0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_b0

    .line 458
    :cond_ad
    :goto_ad
    add-int/lit8 v5, v5, 0x1

    goto :goto_97

    .line 461
    :cond_b0
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v6, v6, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    .line 462
    cmpg-float v6, v1, v2

    if-gez v6, :cond_ad

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    invoke-static {v6, v0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v6

    if-eqz v6, :cond_ad

    move v2, v1

    move-object v3, v0

    goto :goto_ad

    .line 465
    :cond_c9
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->enemies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 466
    return-object v3

    :cond_cf
    move v1, v2

    move-object v0, v3

    goto/16 :goto_4e

    :cond_d3
    move v0, v1

    move-object p1, v2

    goto/16 :goto_20
.end method

.method static playerWanted()Z
    .registers 1

    .prologue
    .line 217
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPolice;->heat()I

    move-result v0

    if-lez v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private static poiClass(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 366
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/ThreeDockStation;

    if-nez v0, :cond_14

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/BasicTradeStation;

    if-nez v0, :cond_14

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/MissionStation;

    if-nez v0, :cond_14

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/CasinoStation;

    if-nez v0, :cond_14

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/AlienTradeStation;

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method private static post(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;
    .registers 3

    .prologue
    .line 289
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    if-ne v0, p0, :cond_1f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    .line 290
    :goto_1e
    return-object v0

    .line 289
    :cond_1f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 290
    :cond_23
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method static rel(ILjava/lang/String;)I
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 221
    if-ltz p0, :cond_b

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    .line 225
    :cond_b
    :goto_b
    return v0

    .line 222
    :cond_c
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v1, v1, p0

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModRep;->index(Ljava/lang/String;)I

    move-result v1

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModRep;->index(Ljava/lang/String;)I

    move-result v2

    .line 223
    if-ltz v1, :cond_b

    if-ltz v2, :cond_b

    .line 224
    if-ne v1, v2, :cond_22

    const/4 v0, 0x2

    goto :goto_b

    .line 225
    :cond_22
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModRep;->REL:[[I

    aget-object v0, v0, v1

    aget v0, v0, v2

    goto :goto_b
.end method

.method private static repairs(J)V
    .registers 6

    .prologue
    .line 195
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 196
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    invoke-virtual {v1, p0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->repair(J)V

    .line 198
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_37

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_a

    :cond_37
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    .line 200
    :cond_3b
    return-void
.end method

.method static resist(IF)F
    .registers 5

    .prologue
    const/high16 v2, 0x42c80000    # 100.0f

    .line 145
    if-ltz p0, :cond_9

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->RESIST:[F

    array-length v0, v0

    if-lt p0, v0, :cond_a

    :cond_9
    :goto_9
    return p1

    :cond_a
    mul-float v0, p1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->RESIST:[F

    aget v1, v1, p0

    add-float/2addr v1, v2

    div-float p1, v0, v1

    goto :goto_9
.end method

.method public static rule(IILjava/lang/String;ZZ)Z
    .registers 9

    .prologue
    const/4 v3, -0x1

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 258
    packed-switch p1, :pswitch_data_36

    :pswitch_6
    move v0, v1

    .line 266
    :cond_7
    :goto_7
    return v0

    .line 259
    :pswitch_8
    if-eqz p3, :cond_c

    if-eqz p4, :cond_7

    :cond_c
    move v0, v1

    goto :goto_7

    :pswitch_e
    move v0, p3

    .line 260
    goto :goto_7

    .line 262
    :pswitch_10
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_7

    if-ltz p0, :cond_7

    .line 263
    invoke-static {p0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rel(ILjava/lang/String;)I

    move-result v2

    if-lt v2, v0, :cond_7

    move v0, v1

    goto :goto_7

    .line 264
    :pswitch_22
    if-ltz p0, :cond_2a

    invoke-static {p0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rel(ILjava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_7

    :cond_2a
    move v0, v1

    goto :goto_7

    .line 265
    :pswitch_2c
    if-ltz p0, :cond_34

    invoke-static {p0, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->rel(ILjava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_7

    :cond_34
    move v0, v1

    goto :goto_7

    .line 258
    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_8
        :pswitch_e
        :pswitch_6
        :pswitch_10
        :pswitch_22
        :pswitch_6
        :pswitch_2c
    .end packed-switch
.end method

.method private static scan(Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/game/levels/LevelId;)V
    .registers 14

    .prologue
    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 324
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_c
    if-ltz v1, :cond_25

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->removed:Z

    if-eqz v0, :cond_21

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_21
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_c

    .line 325
    :cond_25
    iget-object v9, p0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v3

    .line 326
    :goto_28
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_146

    .line 327
    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 328
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v1, :cond_48

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_48

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->poiClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->post(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 326
    :cond_48
    :goto_48
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_28

    .line 329
    :cond_4c
    check-cast v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    .line 330
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPoi;->artFor(Lfr/testudo/spacecorsair/business/world/station/Station;)Ljava/lang/String;

    move-result-object v4

    .line 331
    if-nez v4, :cond_f9

    move-object v1, v5

    .line 332
    :goto_55
    if-eqz v1, :cond_5d

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v6

    if-eqz v6, :cond_48

    .line 333
    :cond_5d
    if-nez v1, :cond_103

    move v8, v7

    .line 334
    :goto_60
    if-eqz v8, :cond_65

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->STOCK_MOUNTS:[F

    move-object v4, v5

    .line 335
    :cond_65
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/world/station/Station;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v6

    .line 336
    if-eqz v6, :cond_48

    iget-object v10, v6, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v10, :cond_48

    .line 337
    new-instance v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    invoke-direct {v10}, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;-><init>()V

    .line 338
    iput-object v0, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    .line 339
    iput-object v4, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->art:Ljava/lang/String;

    .line 340
    iput-object v1, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->mounts:[F

    .line 341
    iget-object v11, v6, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v11, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v6, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    .line 342
    iget v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->side:F

    const v11, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v11

    iput v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ts:F

    .line 343
    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->factionOf(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v6

    iput v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    .line 344
    iget v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    if-ltz v6, :cond_106

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    iget v11, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    aget-object v6, v6, v11

    :goto_a0
    iput-object v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->guns:[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    .line 345
    iget v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    if-ltz v6, :cond_10d

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v11, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    aget-object v6, v6, v11

    iget-object v6, v6, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->turretTex:Ljava/lang/String;

    :goto_ae
    iput-object v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->tex:Ljava/lang/String;

    .line 346
    iget-object v6, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->tex:Ljava/lang/String;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModArt;->prefetch(Ljava/lang/String;)V

    .line 347
    if-eqz v8, :cond_112

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/world/station/AlienTradeStation;

    if-nez v4, :cond_cb

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModMap;->isHome(Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v4

    if-eqz v4, :cond_110

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModMap;->owner(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v4

    if-ltz v4, :cond_110

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/station/ThreeDockStation;

    if-nez v0, :cond_110

    :cond_cb
    move v0, v7

    .line 349
    :goto_cc
    if-eqz v0, :cond_119

    const/high16 v0, 0x40200000    # 2.5f

    .line 350
    :goto_d0
    iget v4, p1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->destroyerDps(I)F

    move-result v4

    mul-float/2addr v0, v4

    iget v4, p1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->turretMult(I)F

    move-result v4

    mul-float/2addr v0, v4

    iput v0, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->shot:F

    .line 351
    iget-object v4, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->guns:[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    array-length v6, v4

    move v0, v3

    :goto_e8
    if-ge v0, v6, :cond_11c

    aget-object v8, v4, v0

    iget v11, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->range:F

    iget v8, v8, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    invoke-static {v11, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->range:F

    add-int/lit8 v0, v0, 0x1

    goto :goto_e8

    .line 331
    :cond_f9
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStationGuns;->MOUNTS:Ljava/util/Map;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    goto/16 :goto_55

    :cond_103
    move v8, v3

    .line 333
    goto/16 :goto_60

    .line 344
    :cond_106
    new-array v6, v7, [Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    sget-object v11, Lfr/testudo/spacecorsair/mod/ModStationGuns;->NEUTRAL:Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    aput-object v11, v6, v3

    goto :goto_a0

    .line 345
    :cond_10d
    const-string v6, "hw_turret_cap_spartan"

    goto :goto_ae

    :cond_110
    move v0, v3

    .line 347
    goto :goto_cc

    .line 348
    :cond_112
    const-string v0, "poi_base_"

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    goto :goto_cc

    .line 349
    :cond_119
    const/high16 v0, 0x3fc00000    # 1.5f

    goto :goto_d0

    .line 352
    :cond_11c
    array-length v0, v1

    div-int/lit8 v1, v0, 0x2

    .line 353
    new-array v0, v1, [F

    iput-object v0, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    .line 354
    new-array v0, v1, [I

    iput-object v0, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    .line 355
    new-array v0, v1, [I

    iput-object v0, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->kick:[I

    move v0, v3

    .line 356
    :goto_12c
    if-ge v0, v1, :cond_13f

    .line 357
    iget-object v4, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->ang:[F

    invoke-static {v10, v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->outward(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;I)F

    move-result v6

    aput v6, v4, v0

    .line 358
    iget-object v4, v10, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->reload:[I

    mul-int/lit16 v6, v0, 0xfa

    aput v6, v4, v0

    .line 356
    add-int/lit8 v0, v0, 0x1

    goto :goto_12c

    .line 360
    :cond_13f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_48

    .line 362
    :cond_146
    return-void
.end method

.method static side(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)I
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 273
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-nez v1, :cond_7

    const/4 v0, 0x0

    .line 276
    :cond_6
    :goto_6
    return v0

    .line 274
    :cond_7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->post(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    move-result-object v1

    .line 275
    if-eqz v1, :cond_6

    .line 276
    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->f:I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v1, p1, v2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hostile(ILfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x2

    goto :goto_6
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    const-wide/16 v6, 0x0

    const/4 v0, 0x0

    .line 296
    :try_start_3
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 297
    if-nez v1, :cond_3c

    move-object v2, v0

    .line 298
    :goto_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-eq v2, v0, :cond_20

    .line 299
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 300
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 301
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModStationGuns;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 302
    const-wide/16 v4, 0x0

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scanLeft:J

    .line 304
    :cond_20
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->hulls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-static {p1, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->repairs(J)V

    .line 305
    :cond_2b
    if-eqz v2, :cond_3b

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_3b

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSector;->excluded(Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 321
    :cond_3b
    :goto_3b
    return-void

    .line 297
    :cond_3c
    iget-object v0, v1, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    move-object v2, v0

    goto :goto_c

    .line 306
    :cond_40
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scanLeft:J

    sub-long/2addr v4, p1

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scanLeft:J

    .line 307
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scanLeft:J

    cmp-long v0, v4, v6

    if-gtz v0, :cond_52

    .line 308
    const-wide/16 v4, 0x3e8

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scanLeft:J

    .line 309
    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->scan(Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 311
    :cond_52
    const/4 v0, 0x0

    move v1, v0

    :goto_54
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_3b

    .line 312
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModStationGuns;->posts:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;

    .line 313
    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-boolean v3, v3, Lfr/testudo/spacecorsair/business/world/station/Station;->removed:Z

    if-eqz v3, :cond_6e

    .line 311
    :goto_6a
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_54

    .line 314
    :cond_6e
    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->disabled(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-eqz v3, :cond_7c

    const/4 v3, 0x0

    iput-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    goto :goto_6a

    .line 318
    :catch_7a
    move-exception v0

    goto :goto_3b

    .line 315
    :cond_7c
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->st:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v4, v4, Lfr/testudo/spacecorsair/business/world/station/Station;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v3

    const v4, 0x460ca000    # 9000.0f

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->range:F

    add-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_94

    const/4 v3, 0x0

    iput-object v3, v0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;->target:Lfr/testudo/spacecorsair/business/Element;

    goto :goto_6a

    .line 316
    :cond_94
    invoke-static {v0, p0, v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->guns(Lfr/testudo/spacecorsair/mod/ModStationGuns$Post;Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/LevelId;J)V
    :try_end_97
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_97} :catch_7a

    goto :goto_6a
.end method

.method static turretMult(I)F
    .registers 3

    .prologue
    .line 134
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->danger(I)F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method
