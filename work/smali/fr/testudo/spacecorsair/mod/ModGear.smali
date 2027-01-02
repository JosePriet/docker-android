.class public final Lfr/testudo/spacecorsair/mod/ModGear;
.super Ljava/lang/Object;
.source "ModGear.java"


# static fields
.field public static final AFTERGLOW:I = 0xd

.field public static final BULKHEAD:I = 0x0

.field static final CLASS_MISSILE:[F

.field public static final COUNT:I = 0x16

.field static final CUT_EXCEPTIONAL:F = 0.7f

.field static final CUT_LEGENDARY:F = 0.95f

.field static final CUT_RARE:F = 0.4f

.field public static final FARWAKE:I = 0xf

.field public static final FLICKER:I = 0x3

.field static final FREE_BACK_MS:J = 0xbb8L

.field static final FREE_MS:J = 0x7d0L

.field static final HC_BIG:F = 1.5f

.field static final HC_FRIGATE:F = 0.5f

.field static final HC_TAG:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

.field public static final HULLCRACKER:I = 0x10

.field static final LEAK_LEGENDARY:F = 0.05f

.field public static final LONGSTRIDE:I = 0xe

.field static final MISSILE:[[I

.field private static final MK:[Ljava/lang/String;

.field public static final OSMIUM:I = 0x13

.field public static final PATROL:I = 0x9

.field public static final RAMPART:I = 0x6

.field static final SHIELD:[[I

.field private static final SHIELD_COLOR:[[F

.field public static final SLIPSTREAM:I = 0xc

.field private static final SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

.field public static final TYPES:[Ljava/lang/String;

.field private static freeUsed:J

.field private static idle:J


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/4 v9, 0x2

    const/4 v3, 0x1

    const/4 v8, 0x3

    const/4 v1, 0x0

    const/4 v5, 0x4

    .line 34
    const/16 v0, 0x16

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "modBulkhead1"

    aput-object v2, v0, v1

    const-string v2, "modBulkhead2"

    aput-object v2, v0, v3

    const-string v2, "modBulkhead3"

    aput-object v2, v0, v9

    const-string v2, "modFlicker1"

    aput-object v2, v0, v8

    const-string v2, "modFlicker2"

    aput-object v2, v0, v5

    const/4 v2, 0x5

    const-string v4, "modFlicker3"

    aput-object v4, v0, v2

    const/4 v2, 0x6

    const-string v4, "modRampart1"

    aput-object v4, v0, v2

    const/4 v2, 0x7

    const-string v4, "modRampart2"

    aput-object v4, v0, v2

    const/16 v2, 0x8

    const-string v4, "modRampart3"

    aput-object v4, v0, v2

    const/16 v2, 0x9

    const-string v4, "modPatrolShield1"

    aput-object v4, v0, v2

    const/16 v2, 0xa

    const-string v4, "modPatrolShield2"

    aput-object v4, v0, v2

    const/16 v2, 0xb

    const-string v4, "modPatrolShield3"

    aput-object v4, v0, v2

    const/16 v2, 0xc

    const-string v4, "modSlipstream"

    aput-object v4, v0, v2

    const/16 v2, 0xd

    const-string v4, "modAfterglow"

    aput-object v4, v0, v2

    const/16 v2, 0xe

    const-string v4, "modLongstride"

    aput-object v4, v0, v2

    const/16 v2, 0xf

    const-string v4, "modFarwake"

    aput-object v4, v0, v2

    const/16 v2, 0x10

    const-string v4, "modHullcracker1"

    aput-object v4, v0, v2

    const/16 v2, 0x11

    const-string v4, "modHullcracker2"

    aput-object v4, v0, v2

    const/16 v2, 0x12

    const-string v4, "modHullcracker3"

    aput-object v4, v0, v2

    const/16 v2, 0x13

    const-string v4, "modOsmium1"

    aput-object v4, v0, v2

    const/16 v2, 0x14

    const-string v4, "modOsmium2"

    aput-object v4, v0, v2

    const/16 v2, 0x15

    const-string v4, "modOsmium3"

    aput-object v4, v0, v2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->TYPES:[Ljava/lang/String;

    .line 39
    new-array v0, v8, [Ljava/lang/String;

    const-string v2, " I"

    aput-object v2, v0, v1

    const-string v2, " II"

    aput-object v2, v0, v3

    const-string v2, " III"

    aput-object v2, v0, v9

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->MK:[Ljava/lang/String;

    .line 42
    const/16 v0, 0xc

    new-array v0, v0, [[I

    new-array v2, v5, [I

    fill-array-data v2, :array_280

    aput-object v2, v0, v1

    new-array v2, v5, [I

    fill-array-data v2, :array_28c

    aput-object v2, v0, v3

    new-array v2, v5, [I

    fill-array-data v2, :array_298

    aput-object v2, v0, v9

    new-array v2, v5, [I

    fill-array-data v2, :array_2a4

    aput-object v2, v0, v8

    new-array v2, v5, [I

    fill-array-data v2, :array_2b0

    aput-object v2, v0, v5

    const/4 v2, 0x5

    new-array v4, v5, [I

    fill-array-data v4, :array_2bc

    aput-object v4, v0, v2

    const/4 v2, 0x6

    new-array v4, v5, [I

    fill-array-data v4, :array_2c8

    aput-object v4, v0, v2

    const/4 v2, 0x7

    new-array v4, v5, [I

    fill-array-data v4, :array_2d4

    aput-object v4, v0, v2

    const/16 v2, 0x8

    new-array v4, v5, [I

    fill-array-data v4, :array_2e0

    aput-object v4, v0, v2

    const/16 v2, 0x9

    new-array v4, v5, [I

    fill-array-data v4, :array_2ec

    aput-object v4, v0, v2

    const/16 v2, 0xa

    new-array v4, v5, [I

    fill-array-data v4, :array_2f8

    aput-object v4, v0, v2

    const/16 v2, 0xb

    new-array v4, v5, [I

    fill-array-data v4, :array_304

    aput-object v4, v0, v2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    .line 47
    new-array v0, v5, [[F

    new-array v2, v8, [F

    fill-array-data v2, :array_310

    aput-object v2, v0, v1

    new-array v2, v8, [F

    fill-array-data v2, :array_31a

    aput-object v2, v0, v3

    new-array v2, v8, [F

    fill-array-data v2, :array_324

    aput-object v2, v0, v9

    new-array v2, v8, [F

    fill-array-data v2, :array_32e

    aput-object v2, v0, v8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD_COLOR:[[F

    .line 51
    const/4 v0, 0x6

    new-array v0, v0, [[I

    new-array v2, v5, [I

    fill-array-data v2, :array_338

    aput-object v2, v0, v1

    new-array v2, v5, [I

    fill-array-data v2, :array_344

    aput-object v2, v0, v3

    new-array v2, v5, [I

    fill-array-data v2, :array_350

    aput-object v2, v0, v9

    new-array v2, v5, [I

    fill-array-data v2, :array_35c

    aput-object v2, v0, v8

    new-array v2, v5, [I

    fill-array-data v2, :array_368

    aput-object v2, v0, v5

    const/4 v2, 0x5

    new-array v4, v5, [I

    fill-array-data v4, :array_374

    aput-object v4, v0, v2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    .line 56
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_380

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->CLASS_MISSILE:[F

    .line 59
    const/16 v0, 0x16

    new-array v0, v0, [Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    .line 61
    new-instance v0, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->HC_TAG:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move v0, v1

    .line 64
    :goto_15e
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    array-length v2, v2

    if-ge v0, v2, :cond_1b2

    .line 65
    new-instance v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;-><init>()V

    .line 66
    const/4 v2, 0x6

    if-ge v0, v2, :cond_1a8

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    :goto_16d
    iput-object v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 67
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    aget-object v2, v2, v0

    aget v2, v2, v1

    iput v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->level:I

    .line 68
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    aget-object v2, v2, v0

    aget v2, v2, v3

    iput v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->capacity:I

    .line 69
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    aget-object v2, v2, v0

    aget v2, v2, v9

    iput v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->reloadBySec:I

    .line 70
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    aget-object v2, v2, v0

    aget v2, v2, v8

    iput v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->deadTime:I

    .line 71
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD_COLOR:[[F

    div-int/lit8 v5, v0, 0x3

    aget-object v2, v2, v5

    .line 72
    aget v5, v2, v1

    iput v5, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->r:F

    .line 73
    aget v5, v2, v3

    iput v5, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->g:F

    .line 74
    aget v2, v2, v9

    iput v2, v4, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;->b:F

    .line 75
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    aput-object v4, v2, v0

    .line 64
    add-int/lit8 v0, v0, 0x1

    goto :goto_15e

    .line 66
    :cond_1a8
    const/16 v2, 0x9

    if-ge v0, v2, :cond_1af

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_16d

    :cond_1af
    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_16d

    .line 77
    :cond_1b2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    const/16 v2, 0xc

    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    const/16 v5, 0xf

    const v6, 0x40333333    # 2.8f

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModGear;->booster(Lfr/testudo/spacecorsair/business/loot/LootRarety;IFF)Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;

    move-result-object v4

    aput-object v4, v0, v2

    .line 78
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    const/16 v2, 0xd

    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    const/16 v5, 0x1e

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModGear;->booster(Lfr/testudo/spacecorsair/business/loot/LootRarety;IFF)Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;

    move-result-object v4

    aput-object v4, v0, v2

    .line 79
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    const/16 v2, 0xe

    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    const/16 v5, 0xf

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModGear;->drive(Lfr/testudo/spacecorsair/business/loot/LootRarety;IF)Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;

    move-result-object v4

    aput-object v4, v0, v2

    .line 80
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    const/16 v2, 0xf

    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    const/16 v5, 0x1e

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModGear;->drive(Lfr/testudo/spacecorsair/business/loot/LootRarety;IF)Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;

    move-result-object v4

    aput-object v4, v0, v2

    move v0, v1

    .line 81
    :goto_1f8
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    array-length v2, v2

    if-ge v0, v2, :cond_27e

    .line 82
    if-ge v0, v8, :cond_268

    move v2, v3

    .line 83
    :goto_200
    new-instance v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;-><init>()V

    .line 84
    if-eqz v2, :cond_26a

    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    :goto_209
    iput-object v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 85
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    aget-object v4, v4, v0

    aget v4, v4, v1

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->level:I

    .line 86
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    aget-object v4, v4, v0

    aget v4, v4, v3

    int-to-float v4, v4

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->damage:F

    .line 87
    const/4 v4, 0x0

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->radiusDamage:F

    .line 88
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    aget-object v4, v4, v0

    aget v4, v4, v9

    int-to-long v6, v4

    iput-wide v6, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->reloadSpeedInMilli:J

    .line 89
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModGear;->MISSILE:[[I

    aget-object v4, v4, v0

    aget v4, v4, v8

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->maxCountInventory:I

    .line 91
    if-eqz v2, :cond_26d

    const/high16 v4, 0x42c80000    # 100.0f

    :goto_234
    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->life:F

    .line 92
    if-eqz v2, :cond_270

    const/16 v4, 0x19

    :goto_23a
    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->lifeTime:I

    .line 93
    if-eqz v2, :cond_273

    const/high16 v4, 0x40000000    # 2.0f

    :goto_240
    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->maxTurnFactor:F

    .line 94
    if-eqz v2, :cond_277

    const v4, 0x3f87ae14    # 1.06f

    :goto_247
    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->speedDeperdition:F

    .line 95
    if-eqz v2, :cond_27b

    const/16 v4, 0x5a

    :goto_24d
    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->agility:I

    .line 96
    const/high16 v4, 0x40400000    # 3.0f

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->pousseeForce:F

    .line 97
    const/16 v4, 0x258

    iput v4, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->timeAllume:I

    .line 98
    iput-boolean v1, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->sendAndForget:Z

    .line 99
    if-eqz v2, :cond_25f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->HC_TAG:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    iput-object v2, v5, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;->alteration:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 100
    :cond_25f
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    add-int/lit8 v4, v0, 0x10

    aput-object v5, v2, v4

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f8

    :cond_268
    move v2, v1

    .line 82
    goto :goto_200

    .line 84
    :cond_26a
    sget-object v4, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_209

    .line 91
    :cond_26d
    const/high16 v4, 0x41f00000    # 30.0f

    goto :goto_234

    .line 92
    :cond_270
    const/16 v4, 0xc

    goto :goto_23a

    .line 93
    :cond_273
    const v4, 0x3fa66666    # 1.3f

    goto :goto_240

    .line 94
    :cond_277
    const v4, 0x3f88f5c3    # 1.07f

    goto :goto_247

    .line 95
    :cond_27b
    const/16 v4, 0x46

    goto :goto_24d

    .line 102
    :cond_27e
    return-void

    .line 42
    nop

    :array_280
    .array-data 4
        0x16
        0x1f40
        0x87
        0xfa0
    .end array-data

    :array_28c
    .array-data 4
        0x1e
        0x2904
        0xab
        0xfa0
    .end array-data

    :array_298
    .array-data 4
        0x25
        0x32c8
        0xcf
        0xfa0
    .end array-data

    :array_2a4
    .array-data 4
        0x16
        0xdac
        0x12c
        0xc8
    .end array-data

    :array_2b0
    .array-data 4
        0x1e
        0x1194
        0x17c
        0xc8
    .end array-data

    :array_2bc
    .array-data 4
        0x25
        0x157c
        0x1cc
        0xc8
    .end array-data

    :array_2c8
    .array-data 4
        0x16
        0x12c0
        0x8c
        0x7d0
    .end array-data

    :array_2d4
    .array-data 4
        0x1e
        0x189c
        0xa5
        0x7d0
    .end array-data

    :array_2e0
    .array-data 4
        0x25
        0x1e78
        0xbe
        0x7d0
    .end array-data

    :array_2ec
    .array-data 4
        0x16
        0xe10
        0x6e
        0x7d0
    .end array-data

    :array_2f8
    .array-data 4
        0x1e
        0x125c
        0x7d
        0x7d0
    .end array-data

    :array_304
    .array-data 4
        0x25
        0x16a8
        0x8c
        0x7d0
    .end array-data

    .line 47
    :array_310
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f0ccccd    # 0.55f
        0x3f733333    # 0.95f
    .end array-data

    :array_31a
    .array-data 4
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_324
    .array-data 4
        0x3f733333    # 0.95f
        0x3f266666    # 0.65f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_32e
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f59999a    # 0.85f
        0x3f0ccccd    # 0.55f
    .end array-data

    .line 51
    :array_338
    .array-data 4
        0xa
        0x960
        0x1f40
        0x6
    .end array-data

    :array_344
    .array-data 4
        0x16
        0xfa0
        0x1f40
        0x6
    .end array-data

    :array_350
    .array-data 4
        0x23
        0x1770
        0x1f40
        0x6
    .end array-data

    :array_35c
    .array-data 4
        0x16
        0x7d0
        0xfa0
        0x1e
    .end array-data

    :array_368
    .array-data 4
        0x1e
        0x9c4
        0xfa0
        0x1e
    .end array-data

    :array_374
    .array-data 4
        0x25
        0xbb8
        0xfa0
        0x1e
    .end array-data

    .line 56
    :array_380
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f933333    # 1.15f
        0x3fa66666    # 1.3f
        0x3fc00000    # 1.5f
        0x3fd9999a    # 1.7f
        0x3ff33333    # 1.9f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static batch1(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z
    .registers 11

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 139
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->indexOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    if-ltz v0, :cond_a

    move v0, v1

    .line 142
    :goto_9
    return v0

    .line 140
    :cond_a
    if-nez p0, :cond_1f

    const/4 v0, 0x0

    .line 141
    :goto_d
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    array-length v6, v5

    move v4, v2

    :goto_11
    if-ge v4, v6, :cond_2b

    aget-object v7, v5, v4

    array-length v8, v7

    move v3, v2

    :goto_17
    if-ge v3, v8, :cond_27

    aget-object v9, v7, v3

    if-ne v9, v0, :cond_24

    move v0, v1

    goto :goto_9

    .line 140
    :cond_1f
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v0

    goto :goto_d

    .line 141
    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_27
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_11

    :cond_2b
    move v0, v2

    .line 142
    goto :goto_9
.end method

.method public static boostUse(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)F
    .registers 10

    .prologue
    .line 212
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->boosterSpec:Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;

    .line 213
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    const/16 v2, 0xd

    aget-object v1, v1, v2

    if-ne v0, v1, :cond_e

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-nez v1, :cond_11

    :cond_e
    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->shieldConsumeBySecInPourc:F

    .line 217
    :goto_10
    return v0

    .line 214
    :cond_11
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModGear;->idle:J

    .line 215
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModGear;->freeUsed:J

    const-wide/16 v4, 0x7d0

    cmp-long v1, v2, v4

    if-ltz v1, :cond_20

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->shieldConsumeBySecInPourc:F

    goto :goto_10

    .line 216
    :cond_20
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->freeUsed:J

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->freeUsed:J

    .line 217
    const/4 v0, 0x0

    goto :goto_10
.end method

.method private static booster(Lfr/testudo/spacecorsair/business/loot/LootRarety;IFF)Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;
    .registers 6

    .prologue
    .line 105
    new-instance v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;-><init>()V

    .line 106
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;->BOOSTER:Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->gearType:Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;

    .line 107
    iput-object p0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 108
    iput p1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->level:I

    .line 109
    iput p2, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->boostPower:F

    .line 110
    iput p3, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->shieldConsumeBySecInPourc:F

    .line 111
    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/booster/BoosterSpec;->boosterEnabled:Z

    .line 112
    return-object v0
.end method

.method static classMissile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 3

    .prologue
    .line 222
    if-eqz p0, :cond_6

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_14

    :cond_6
    const/4 v0, -0x1

    .line 223
    :goto_7
    if-ltz v0, :cond_11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModGear;->CLASS_MISSILE:[F

    array-length v1, v1

    if-ge v0, v1, :cond_11

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1b

    :cond_11
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_13
    return v0

    .line 222
    :cond_14
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->classOf(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v0

    goto :goto_7

    .line 223
    :cond_1b
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModGear;->CLASS_MISSILE:[F

    aget v0, v1, v0

    goto :goto_13
.end method

.method static cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F
    .registers 3

    .prologue
    .line 154
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->shieldIndex(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)I

    move-result v0

    .line 155
    if-gez v0, :cond_8

    const/4 v0, 0x0

    :goto_7
    return v0

    :cond_8
    const/4 v1, 0x6

    if-ge v0, v1, :cond_f

    const v0, 0x3f733333    # 0.95f

    goto :goto_7

    :cond_f
    const/16 v1, 0x9

    if-ge v0, v1, :cond_17

    const v0, 0x3f333333    # 0.7f

    goto :goto_7

    :cond_17
    const v0, 0x3ecccccd    # 0.4f

    goto :goto_7
.end method

.method static declaredHold(Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 196
    if-nez p0, :cond_14

    const/4 v0, 0x0

    .line 197
    :goto_5
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    if-eqz v2, :cond_1b

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGear;->cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v0

    sub-float v0, v1, v0

    div-float v0, v1, v0

    :goto_13
    return v0

    .line 196
    :cond_14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->shield:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLanCheck;->spec(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v0

    goto :goto_5

    :cond_1b
    move v0, v1

    .line 197
    goto :goto_13
.end method

.method public static desc(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;
    .registers 4

    .prologue
    const/16 v2, 0xc

    .line 276
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->indexOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    .line 277
    if-gez v1, :cond_a

    const/4 v0, 0x0

    .line 290
    :goto_9
    return-object v0

    .line 279
    :cond_a
    const/4 v0, 0x3

    if-ge v1, v0, :cond_50

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Bulkhead</b>: a heavy shield that soaks up a huge amount of fire but recharges slowly, and only after 4 s without a hit."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 280
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGear;->legendaryShield()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    :goto_28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "<br><br><font color=\'#c8c8c8\'><b>Found:</b> dropped by enemies around level "

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    aget-object v1, v2, v1

    iget v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".</font>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 281
    :cond_50
    const/4 v0, 0x6

    if-ge v1, v0, :cond_6f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Flicker</b>: a light shield that starts recharging almost at once after a hit."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGear;->legendaryShield()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    .line 282
    :cond_6f
    const/16 v0, 0x9

    if-ge v1, v0, :cond_97

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Rampart</b>: a sturdy all-round shield."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "<br><br>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Cuts all damage it takes by 70%."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    .line 283
    :cond_97
    if-ge v1, v2, :cond_be

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Patrol Shield</b>: standard issue for long patrols."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "<br><br>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Cuts all damage it takes by 40%."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 284
    :cond_be
    if-ne v1, v2, :cond_c8

    const-string v0, "<b>Slipstream</b>: a strong booster that is easy on the shield."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 285
    :cond_c8
    const/16 v0, 0xd

    if-ne v1, v0, :cond_d4

    const-string v0, "<b>Afterglow</b>: the strongest booster. The first 2 s of boost use no shield. The free time comes back after 3 s without boosting."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 286
    :cond_d4
    const/16 v0, 0xe

    if-ne v1, v0, :cond_e0

    const-string v0, "<b>Longstride</b>: a warp drive that needs only 1.5 energy cells per unit of distance."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 287
    :cond_e0
    const/16 v0, 0xf

    if-ne v1, v0, :cond_ec

    const-string v0, "<b>Farwake</b>: the most efficient warp drive, 1 energy cell per unit of distance."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 288
    :cond_ec
    const/16 v0, 0x13

    if-ge v1, v0, :cond_10d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Hullcracker</b>: a slow homing torpedo built to break big ships. 1.5x damage to battleships and bigger, half damage to frigates."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGear;->missileClass()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28

    .line 289
    :cond_10d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<b>Osmium Missile</b>: a dense warhead for steady fire at long range."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGear;->missileClass()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_28
.end method

.method private static drive(Lfr/testudo/spacecorsair/business/loot/LootRarety;IF)Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;
    .registers 5

    .prologue
    .line 116
    new-instance v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;-><init>()V

    .line 117
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;->HYPERDRIVE_ENGINE:Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;->gearType:Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec$Type;

    .line 118
    iput-object p0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 119
    iput p1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;->level:I

    .line 120
    iput p2, v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;->energyCellsPerUnit:F

    .line 121
    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/loot/stuff/Hyperdrive/HyperdriveEngineSpec;->enabled:Z

    .line 122
    return-object v0
.end method

.method static hitFor(Lfr/testudo/spacecorsair/business/player/Shield;F)F
    .registers 6

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 189
    if-nez p0, :cond_5

    .line 191
    :goto_4
    return p1

    .line 190
    :cond_5
    const/4 v0, 0x0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModGear;->cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v1

    sub-float v1, v3, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModGear;->leak(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v1

    .line 191
    mul-float v2, v0, v1

    cmpg-float v2, p1, v2

    if-gez v2, :cond_25

    div-float v0, p1, v1

    :goto_23
    move p1, v0

    goto :goto_4

    :cond_25
    sub-float v1, v3, v1

    mul-float/2addr v0, v1

    add-float/2addr v0, p1

    goto :goto_23
.end method

.method static hitIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 5

    .prologue
    .line 250
    instance-of v0, p2, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v0, :cond_a

    iget-object v0, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModGear;->HC_TAG:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    if-eq v0, v1, :cond_b

    .line 251
    :cond_a
    :goto_a
    return p1

    :cond_b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->targetClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGear;->hullcracker(I)F

    move-result v0

    mul-float/2addr p1, v0

    goto :goto_a
.end method

.method static hullLoss(Lfr/testudo/spacecorsair/business/player/Shield;F)F
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 182
    if-eqz p0, :cond_7

    cmpg-float v0, p1, v1

    if-gtz v0, :cond_c

    :cond_7
    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 184
    :goto_b
    return v0

    .line 183
    :cond_c
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModGear;->cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 184
    sub-float v1, p1, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModGear;->leak(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_b
.end method

.method static hullcracker(I)F
    .registers 2

    .prologue
    .line 244
    if-nez p0, :cond_5

    const/high16 v0, 0x3f000000    # 0.5f

    .line 245
    :goto_4
    return v0

    :cond_5
    const/4 v0, 0x4

    if-eq p0, v0, :cond_e

    const/4 v0, 0x5

    if-eq p0, v0, :cond_e

    const/4 v0, 0x6

    if-ne p0, v0, :cond_11

    :cond_e
    const/high16 v0, 0x3fc00000    # 1.5f

    goto :goto_4

    :cond_11
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_4
.end method

.method static indexOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 131
    if-nez p0, :cond_4

    .line 134
    :cond_3
    :goto_3
    return v0

    .line 132
    :cond_4
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v2

    .line 133
    const/4 v1, 0x0

    :goto_9
    const/16 v3, 0x16

    if-ge v1, v3, :cond_3

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModGear;->TYPES:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    move v0, v1

    goto :goto_3

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method

.method public static label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 262
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->indexOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    .line 263
    if-gez v1, :cond_8

    const/4 v0, 0x0

    .line 271
    :goto_7
    return-object v0

    .line 264
    :cond_8
    const/4 v0, 0x6

    if-ge v1, v0, :cond_2f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x3

    if-ge v1, v0, :cond_2c

    const-string v0, "Bulkhead"

    :goto_15
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->MK:[Ljava/lang/String;

    rem-int/lit8 v1, v1, 0x3

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_2c
    const-string v0, "Flicker"

    goto :goto_15

    .line 265
    :cond_2f
    const/16 v0, 0xc

    if-ge v1, v0, :cond_5c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v0, 0x9

    if-ge v1, v0, :cond_55

    const-string v0, "Rampart"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_42
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->MK:[Ljava/lang/String;

    rem-int/lit8 v1, v1, 0x3

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_55
    const-string v0, "Patrol Shield"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_42

    .line 266
    :cond_5c
    packed-switch v1, :pswitch_data_c0

    .line 271
    const/16 v0, 0x13

    if-ge v1, v0, :cond_a0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hullcracker"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->MK:[Ljava/lang/String;

    add-int/lit8 v1, v1, -0x10

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    .line 267
    :pswitch_81
    const-string v0, "Slipstream"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    .line 268
    :pswitch_88
    const-string v0, "Afterglow"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7

    .line 269
    :pswitch_90
    const-string v0, "Longstride"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7

    .line 270
    :pswitch_98
    const-string v0, "Farwake"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7

    .line 271
    :cond_a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Osmium Missile"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->MK:[Ljava/lang/String;

    add-int/lit8 v1, v1, -0x13

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7

    .line 266
    nop

    :pswitch_data_c0
    .packed-switch 0xc
        :pswitch_81
        :pswitch_88
        :pswitch_90
        :pswitch_98
    .end packed-switch
.end method

.method static launched(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 4

    .prologue
    .line 228
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->classMissile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v0

    .line 229
    iget v1, p1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->damage:F

    mul-float/2addr v1, v0

    iput v1, p1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->damage:F

    .line 230
    iget v1, p1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->radiusDamage:F

    mul-float/2addr v0, v1

    iput v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->radiusDamage:F

    .line 231
    return-void
.end method

.method static leak(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F
    .registers 3

    .prologue
    .line 159
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGear;->shieldIndex(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)I

    move-result v0

    .line 160
    if-ltz v0, :cond_d

    const/4 v1, 0x6

    if-ge v0, v1, :cond_d

    const v0, 0x3d4ccccd    # 0.05f

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static legendaryShield()Ljava/lang/String;
    .registers 2

    .prologue
    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Cuts all damage it takes by 95%. While it is up, another 5% of each hit reaches the hull."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static missileClass()Ljava/lang/String;
    .registers 2

    .prologue
    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Bigger ships fire stronger missiles: cruiser x1.15, battlecruiser x1.3, battleship x1.5, capital x1.7, titan x1.9."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static remoteTag(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;)Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 256
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v1, :cond_b

    if-eqz p1, :cond_b

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->missile:Ljava/lang/String;

    if-nez v1, :cond_c

    .line 257
    :cond_b
    :goto_b
    return-object v0

    :cond_c
    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->missile:Ljava/lang/String;

    const-string v2, "modHullcracker"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->HC_TAG:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    goto :goto_b
.end method

.method public static shieldHit(Lfr/testudo/spacecorsair/business/player/Shield;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 7

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 168
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGear;->cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v0

    .line 169
    cmpg-float v1, v0, v2

    if-lez v1, :cond_17

    cmpg-float v1, p1, v2

    if-lez v1, :cond_17

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1c

    :cond_17
    invoke-virtual {p0, p1, p2}, Lfr/testudo/spacecorsair/business/player/Shield;->applyDamage(FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v0

    .line 172
    :goto_1b
    return v0

    .line 170
    :cond_1c
    sub-float v1, v3, v0

    mul-float/2addr v1, p1

    invoke-virtual {p0, v1, p2}, Lfr/testudo/spacecorsair/business/player/Shield;->applyDamage(FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v1

    .line 171
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v0, v3, v0

    div-float v0, v1, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 172
    sub-float v1, p1, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModGear;->leak(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    goto :goto_1b
.end method

.method private static shieldIndex(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)I
    .registers 4

    .prologue
    const/4 v1, -0x1

    .line 147
    if-nez p0, :cond_5

    move v0, v1

    .line 149
    :cond_4
    :goto_4
    return v0

    .line 148
    :cond_5
    const/4 v0, 0x0

    :goto_6
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SHIELD:[[I

    array-length v2, v2

    if-ge v0, v2, :cond_14

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    aget-object v2, v2, v0

    if-eq v2, p0, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_14
    move v0, v1

    .line 149
    goto :goto_4
.end method

.method static shieldLoss(Lfr/testudo/spacecorsair/business/player/Shield;F)F
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 177
    if-eqz p0, :cond_7

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_8

    :cond_7
    :goto_7
    return v0

    :cond_8
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/Shield;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModGear;->cut(Lfr/testudo/spacecorsair/business/loot/stuff/shield/ShieldSpec;)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_7
.end method

.method public static spec(I)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;
    .registers 2

    .prologue
    .line 127
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGear;->SPECS:[Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    aget-object v0, v0, p0

    return-object v0
.end method

.method static targetClass(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 3

    .prologue
    const/4 v1, -0x1

    .line 235
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLan;->lastDecl:Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLanCheck;->shipClass(Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;)I

    move-result v0

    .line 240
    :goto_d
    return v0

    .line 236
    :cond_e
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_24

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_1b

    move v0, v1

    goto :goto_d

    :cond_1b
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->classOf(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v0

    goto :goto_d

    .line 237
    :cond_24
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-nez v0, :cond_30

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_32

    :cond_30
    const/4 v0, 0x6

    goto :goto_d

    .line 238
    :cond_32
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->classOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    goto :goto_d

    .line 239
    :cond_3d
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_48

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I

    move-result v1

    .line 240
    :cond_48
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_53

    const/4 v0, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_53
    move v0, v1

    goto :goto_d
.end method

.method static tick(J)V
    .registers 8

    .prologue
    const-wide/16 v4, 0x0

    .line 205
    cmp-long v0, p0, v4

    if-lez v0, :cond_c

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->freeUsed:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_d

    .line 208
    :cond_c
    :goto_c
    return-void

    .line 206
    :cond_d
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->idle:J

    add-long/2addr v0, p0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->idle:J

    .line 207
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModGear;->idle:J

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_c

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModGear;->freeUsed:J

    goto :goto_c
.end method
