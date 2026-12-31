.class public final Lfr/testudo/spacecorsair/mod/ModWeapons;
.super Ljava/lang/Object;
.source "ModWeapons.java"


# static fields
.field public static final ARC:I = 0x5

.field public static final ARTY:I = 0x2

.field static final ASSAULT:I = 0x8

.field public static final AUTO:I = 0x1

.field public static final BASE:[Ljava/lang/String;

.field public static final BLAST:I = 0x3

.field static final COLOR:[[F

.field public static final COUNT:I = 0x6

.field public static final DISINT:I = 0x4

.field static final EXTRA:[Ljava/lang/String;

.field static final EXTRA_FIRST:I = 0x4

.field static final EXTRA_MULT:[F

.field static final EXTRA_NAME:[Ljava/lang/String;

.field static final EXTRA_REQ:[I

.field static final FAMILY_NAMES:[Ljava/lang/String;

.field static final GAP:[J

.field static final ICONS:[Ljava/lang/String;

.field static final LEGENDARY_RANGE:F = 1.15f

.field static final NAME:[Ljava/lang/String;

.field public static final PRICE:[I

.field public static final RAIL:I

.field public static final RESKIN_BASE:[Ljava/lang/String;

.field static final RESKIN_COLOR:[[F

.field static final RESKIN_FACTION:[Ljava/lang/String;

.field static final RESKIN_NAME:[Ljava/lang/String;

.field static final RESKIN_PARENT:[I

.field static final RESKIN_STAT:[[F

.field static final RSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

.field static final SOUND:[Ljava/lang/String;

.field static final SPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

.field static final STAT:[[F

.field static final TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

.field static final TIER_NAME:[Ljava/lang/String;

.field static final XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

.field static arcCount:I

.field static final arcs:[F

.field private static final near:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static rampLast:J

.field private static rampLastE:J

.field private static rampLevel:F

.field private static rampSinceE:J

.field private static rampTarget:Lfr/testudo/spacecorsair/business/Element;

.field private static rampTargetE:Lfr/testudo/spacecorsair/business/Element;

.field private static sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field private static final stocked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/world/station/Station;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static trail:I


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .prologue
    const/4 v13, 0x2

    const/4 v12, 0x5

    const/4 v7, 0x1

    const/4 v2, 0x0

    const/4 v11, 0x3

    .line 32
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "modRailgun"

    aput-object v1, v0, v2

    const-string v1, "modAutocannon"

    aput-object v1, v0, v7

    const-string v1, "modArtillery"

    aput-object v1, v0, v13

    const-string v1, "modBlaster"

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "modDisintegrator"

    aput-object v3, v0, v1

    const-string v1, "modArcProjector"

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->BASE:[Ljava/lang/String;

    .line 33
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Railgun"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Autocannon"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const-string v1, "Artillery"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    const-string v1, "Blaster"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "Disintegrator"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "Arc Projector"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->NAME:[Ljava/lang/String;

    .line 34
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Light"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Standard"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const-string v1, "Heavy"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    const-string v1, "Siege"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TIER_NAME:[Ljava/lang/String;

    .line 36
    const/4 v0, 0x6

    new-array v0, v0, [[F

    new-array v1, v12, [F

    fill-array-data v1, :array_418

    aput-object v1, v0, v2

    new-array v1, v12, [F

    fill-array-data v1, :array_426

    aput-object v1, v0, v7

    new-array v1, v12, [F

    fill-array-data v1, :array_434

    aput-object v1, v0, v13

    new-array v1, v12, [F

    fill-array-data v1, :array_442

    aput-object v1, v0, v11

    const/4 v1, 0x4

    new-array v3, v12, [F

    fill-array-data v3, :array_450

    aput-object v3, v0, v1

    new-array v1, v12, [F

    fill-array-data v1, :array_45e

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    .line 44
    const/4 v0, 0x6

    new-array v0, v0, [[F

    new-array v1, v11, [F

    fill-array-data v1, :array_46c

    aput-object v1, v0, v2

    new-array v1, v11, [F

    fill-array-data v1, :array_476

    aput-object v1, v0, v7

    new-array v1, v11, [F

    fill-array-data v1, :array_480

    aput-object v1, v0, v13

    new-array v1, v11, [F

    fill-array-data v1, :array_48a

    aput-object v1, v0, v11

    const/4 v1, 0x4

    new-array v3, v11, [F

    fill-array-data v3, :array_494

    aput-object v3, v0, v1

    new-array v1, v11, [F

    fill-array-data v1, :array_49e

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    .line 47
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_4a8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->PRICE:[I

    .line 49
    const/4 v0, 0x6

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-class v1, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->SPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    .line 51
    const/4 v0, 0x6

    new-array v0, v0, [Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move v3, v2

    .line 54
    :goto_fc
    const/4 v0, 0x6

    if-ge v3, v0, :cond_183

    .line 55
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;-><init>()V

    aput-object v1, v0, v3

    move v1, v2

    .line 56
    :goto_109
    const/4 v0, 0x4

    if-ge v1, v0, :cond_17e

    .line 57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_MULT:[F

    aget v4, v0, v1

    .line 58
    new-instance v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;-><init>()V

    .line 59
    if-nez v1, :cond_176

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    :goto_119
    iput-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 60
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_REQ:[I

    aget v0, v0, v1

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->level:I

    .line 61
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v2

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->damage:I

    .line 62
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v7

    float-to-int v0, v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->reload:I

    .line 63
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v13

    float-to-int v0, v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->precision:I

    .line 64
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v11

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->bulletSpeed:F

    .line 65
    iput v12, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->heatBySec:I

    .line 66
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v2

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->r:F

    .line 67
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v7

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->g:F

    .line 68
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v13

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->b:F

    .line 69
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    aget-object v0, v0, v3

    iput-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 70
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->SPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    aget-object v0, v0, v3

    aput-object v5, v0, v1

    .line 56
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_109

    .line 59
    :cond_176
    if-ne v1, v11, :cond_17b

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_119

    :cond_17b
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_119

    .line 54
    :cond_17e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_fc

    .line 77
    :cond_183
    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "modFlak"

    aput-object v1, v0, v2

    const-string v1, "modLance"

    aput-object v1, v0, v7

    const-string v1, "modBioSpine"

    aput-object v1, v0, v13

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_BASE:[Ljava/lang/String;

    .line 78
    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "Shrapnel Flak"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Solar Lance"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const-string v1, "Brood Spines"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_NAME:[Ljava/lang/String;

    .line 79
    new-array v0, v11, [I

    fill-array-data v0, :array_4b4

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_PARENT:[I

    .line 80
    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "reaver"

    aput-object v1, v0, v2

    const-string v1, "helion"

    aput-object v1, v0, v7

    const-string v1, "kretari"

    aput-object v1, v0, v13

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_FACTION:[Ljava/lang/String;

    .line 81
    new-array v0, v11, [[F

    new-array v1, v12, [F

    fill-array-data v1, :array_4be

    aput-object v1, v0, v2

    new-array v1, v12, [F

    fill-array-data v1, :array_4cc

    aput-object v1, v0, v7

    new-array v1, v12, [F

    fill-array-data v1, :array_4da

    aput-object v1, v0, v13

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    .line 86
    new-array v0, v11, [[F

    new-array v1, v11, [F

    fill-array-data v1, :array_4e8

    aput-object v1, v0, v2

    new-array v1, v11, [F

    fill-array-data v1, :array_4f2

    aput-object v1, v0, v7

    new-array v1, v11, [F

    fill-array-data v1, :array_4fc

    aput-object v1, v0, v13

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    .line 87
    const/4 v0, 0x4

    filled-new-array {v11, v0}, [I

    move-result-object v0

    const-class v1, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    move v3, v2

    .line 90
    :goto_208
    if-ge v3, v11, :cond_288

    move v1, v2

    .line 91
    :goto_20b
    const/4 v0, 0x4

    if-ge v1, v0, :cond_284

    .line 92
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_MULT:[F

    aget v4, v0, v1

    .line 93
    new-instance v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;-><init>()V

    .line 94
    if-nez v1, :cond_27c

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    :goto_21b
    iput-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 95
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_REQ:[I

    aget v0, v0, v1

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->level:I

    .line 96
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v2

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->damage:I

    .line 97
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v7

    float-to-int v0, v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->reload:I

    .line 98
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v13

    float-to-int v0, v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->precision:I

    .line 99
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    aget-object v0, v0, v3

    aget v0, v0, v11

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->bulletSpeed:F

    .line 100
    iput v12, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->heatBySec:I

    .line 101
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v2

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->r:F

    .line 102
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v7

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->g:F

    .line 103
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    aget-object v0, v0, v3

    aget v0, v0, v13

    iput v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->b:F

    .line 104
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_PARENT:[I

    aget v4, v4, v3

    aget-object v0, v0, v4

    iput-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 105
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    aget-object v0, v0, v3

    aput-object v5, v0, v1

    .line 91
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_20b

    .line 94
    :cond_27c
    if-ne v1, v11, :cond_281

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_21b

    :cond_281
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_21b

    .line 90
    :cond_284
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_208

    .line 115
    :cond_288
    new-array v0, v12, [Ljava/lang/String;

    const-string v1, "Van"

    aput-object v1, v0, v2

    const-string v1, "Par"

    aput-object v1, v0, v7

    const-string v1, "Fld"

    aput-object v1, v0, v13

    const-string v1, "Vet"

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "Ast"

    aput-object v3, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    .line 117
    new-array v0, v12, [Ljava/lang/String;

    const-string v1, "Vanguard"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Paragon"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const-string v1, "Field"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    const-string v1, "Veteran"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "Assault"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_NAME:[Ljava/lang/String;

    .line 118
    new-array v0, v12, [I

    fill-array-data v0, :array_506

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_REQ:[I

    .line 119
    new-array v0, v12, [F

    fill-array-data v0, :array_514

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_MULT:[F

    .line 121
    const/16 v0, 0x9

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    array-length v1, v1

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-class v1, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    move v4, v2

    .line 124
    :goto_2f0
    const/16 v0, 0x9

    if-ge v4, v0, :cond_389

    .line 125
    const/4 v0, 0x6

    if-lt v4, v0, :cond_36d

    move v6, v7

    .line 126
    :goto_2f8
    if-eqz v6, :cond_36f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_STAT:[[F

    add-int/lit8 v1, v4, -0x6

    aget-object v0, v0, v1

    move-object v5, v0

    :goto_301
    if-eqz v6, :cond_375

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    add-int/lit8 v1, v4, -0x6

    aget-object v0, v0, v1

    :goto_309
    move v1, v2

    .line 127
    :goto_30a
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_385

    .line 128
    new-instance v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-direct {v8}, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;-><init>()V

    .line 129
    if-ge v1, v13, :cond_37a

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    :goto_318
    iput-object v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->rarety:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 130
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_REQ:[I

    aget v3, v3, v1

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->level:I

    .line 131
    aget v3, v5, v2

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_MULT:[F

    aget v9, v9, v1

    mul-float/2addr v3, v9

    .line 132
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    iput v9, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->damage:I

    .line 133
    aget v9, v5, v7

    iget v10, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->damage:I

    int-to-float v10, v10

    mul-float/2addr v9, v10

    div-float v3, v9, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->reload:I

    .line 134
    aget v3, v5, v13

    float-to-int v3, v3

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->precision:I

    .line 135
    aget v3, v5, v11

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->bulletSpeed:F

    .line 136
    iput v12, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->heatBySec:I

    .line 137
    aget v3, v0, v2

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->r:F

    .line 138
    aget v3, v0, v7

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->g:F

    .line 139
    aget v3, v0, v13

    iput v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->b:F

    .line 140
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    if-eqz v6, :cond_383

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_PARENT:[I

    add-int/lit8 v10, v4, -0x6

    aget v3, v3, v10

    :goto_360
    aget-object v3, v9, v3

    iput-object v3, v8, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 141
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    aget-object v3, v3, v4

    aput-object v8, v3, v1

    .line 127
    add-int/lit8 v1, v1, 0x1

    goto :goto_30a

    :cond_36d
    move v6, v2

    .line 125
    goto :goto_2f8

    .line 126
    :cond_36f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v0, v0, v4

    move-object v5, v0

    goto :goto_301

    :cond_375
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v0, v0, v4

    goto :goto_309

    .line 129
    :cond_37a
    const/4 v3, 0x4

    if-ge v1, v3, :cond_380

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_318

    :cond_380
    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_318

    :cond_383
    move v3, v4

    .line 140
    goto :goto_360

    .line 124
    :cond_385
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2f0

    .line 197
    :cond_389
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Railgun"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "Autocannon"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const-string v1, "Artillery"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    const-string v1, "Blaster"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "Disintegrator"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "Arc Projector"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->FAMILY_NAMES:[Ljava/lang/String;

    .line 198
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "icon_railgun"

    aput-object v1, v0, v2

    const-string v1, "icon_autocannon"

    aput-object v1, v0, v7

    const-string v1, "icon_artillery"

    aput-object v1, v0, v13

    const-string v1, "icon_blaster"

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v3, "icon_disintegrator"

    aput-object v3, v0, v1

    const-string v1, "icon_arc"

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->ICONS:[Ljava/lang/String;

    .line 286
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->stocked:Ljava/util/Map;

    .line 342
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "wpn_rail"

    aput-object v1, v0, v2

    const-string v1, "wpn_auto"

    aput-object v1, v0, v7

    const-string v1, "wpn_arty"

    aput-object v1, v0, v13

    const-string v1, "wpn_blast"

    aput-object v1, v0, v11

    const/4 v1, 0x4

    const-string v2, "wpn_disint"

    aput-object v2, v0, v1

    const-string v1, "wpn_arc"

    aput-object v1, v0, v12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->SOUND:[Ljava/lang/String;

    .line 343
    const/4 v0, 0x6

    new-array v0, v0, [J

    fill-array-data v0, :array_522

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->GAP:[J

    .line 408
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    .line 409
    const/16 v0, 0x30

    new-array v0, v0, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    return-void

    .line 36
    :array_418
    .array-data 4
        0x43660000    # 230.0f
        0x449c4000    # 1250.0f
        0x42c80000    # 100.0f
        -0x3e300000    # -26.0f
        0x3fe66666    # 1.8f
    .end array-data

    :array_426
    .array-data 4
        0x41980000    # 19.0f
        0x42c80000    # 100.0f
        0x42a80000    # 84.0f
        -0x3ec00000    # -12.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_434
    .array-data 4
        0x43d20000    # 420.0f
        0x45160000    # 2400.0f
        0x42c20000    # 97.0f
        -0x3ed00000    # -11.0f
        0x3fcccccd    # 1.6f
    .end array-data

    :array_442
    .array-data 4
        0x42780000    # 62.0f
        0x438c0000    # 280.0f
        0x42b80000    # 92.0f
        -0x3f200000    # -7.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_450
    .array-data 4
        0x42080000    # 34.0f
        0x43480000    # 200.0f
        0x42c80000    # 100.0f
        -0x3ee00000    # -10.0f
        0x3f666666    # 0.9f
    .end array-data

    :array_45e
    .array-data 4
        0x42be0000    # 95.0f
        0x44020000    # 520.0f
        0x42c80000    # 100.0f
        -0x3ea00000    # -14.0f
        0x3f800000    # 1.0f
    .end array-data

    .line 44
    :array_46c
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f733333    # 0.95f
        0x3f800000    # 1.0f
    .end array-data

    :array_476
    .array-data 4
        0x3f800000    # 1.0f
        0x3f51eb85    # 0.82f
        0x3eb33333    # 0.35f
    .end array-data

    :array_480
    .array-data 4
        0x3f800000    # 1.0f
        0x3f0ccccd    # 0.55f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_48a
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
        0x3f266666    # 0.65f
    .end array-data

    :array_494
    .array-data 4
        0x3f800000    # 1.0f
        0x3e800000    # 0.25f
        0x3e99999a    # 0.3f
    .end array-data

    :array_49e
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data

    .line 47
    :array_4a8
    .array-data 4
        0x7530
        0x15f90
        0x3d090
        0x927c0
    .end array-data

    .line 79
    :array_4b4
    .array-data 4
        0x1
        0x3
        0x1
    .end array-data

    .line 81
    :array_4be
    .array-data 4
        0x41d00000    # 26.0f
        0x430c0000    # 140.0f
        0x428c0000    # 70.0f
        -0x3ed00000    # -11.0f
        0x3f19999a    # 0.6f
    .end array-data

    :array_4cc
    .array-data 4
        0x43160000    # 150.0f
        0x442f0000    # 700.0f
        0x42c40000    # 98.0f
        -0x3e800000    # -16.0f
        0x3f99999a    # 1.2f
    .end array-data

    :array_4da
    .array-data 4
        0x41c00000    # 24.0f
        0x42f00000    # 120.0f
        0x42b00000    # 88.0f
        -0x3ee00000    # -10.0f
        0x3f8ccccd    # 1.1f
    .end array-data

    .line 86
    :array_4e8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e800000    # 0.25f
    .end array-data

    :array_4f2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f733333    # 0.95f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_4fc
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
    .end array-data

    .line 118
    :array_506
    .array-data 4
        0x7
        0x16
        0xf
        0x1e
        0x1e
    .end array-data

    .line 119
    :array_514
    .array-data 4
        0x3f3851ec    # 0.72f
        0x3f6b851f    # 0.92f
        0x3f28f5c3    # 0.66f
        0x3f570a3d    # 0.84f
        0x3f666666    # 0.9f
    .end array-data

    .line 343
    :array_522
    .array-data 8
        0x78
        0x46
        0xc8
        0x5a
        0x5a
        0x78
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static SHOP_RULES(II)[[Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 277
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 278
    if-nez p1, :cond_19

    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "replex laser inc"

    aput-object v2, v1, v5

    const-string v2, "Replex laser inc (Ventohigh)"

    aput-object v2, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    :cond_19
    if-ne p1, v3, :cond_2e

    if-eq p0, v3, :cond_21

    if-eq p0, v6, :cond_21

    if-nez p0, :cond_2e

    :cond_21
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "replex laser inc"

    aput-object v2, v1, v5

    const-string v2, "Replex laser inc (Ventohigh)"

    aput-object v2, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    :cond_2e
    if-eq p1, v3, :cond_32

    if-ne p1, v4, :cond_49

    :cond_32
    if-eq p0, v3, :cond_38

    if-eq p0, v4, :cond_38

    if-ne p0, v7, :cond_49

    :cond_38
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "smuggler"

    aput-object v2, v1, v5

    const-string v2, "Smuggler stations (Pirate Bay, Solar Field)"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_49
    if-eq p1, v3, :cond_4d

    if-ne p1, v4, :cond_63

    :cond_4d
    if-eqz p0, :cond_56

    if-eq p0, v6, :cond_56

    if-eq p0, v4, :cond_56

    const/4 v1, 0x5

    if-ne p0, v1, :cond_63

    :cond_56
    new-array v1, v4, [Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/business/world/UniverseName;->SPARTAN_LASER_FACTORY:Ljava/lang/String;

    aput-object v2, v1, v5

    const-string v2, "Laser shop (Spartan HQ)"

    aput-object v2, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    :cond_63
    if-eq p1, v6, :cond_70

    const/16 v1, 0x8

    if-eq p1, v1, :cond_70

    if-ne p1, v4, :cond_7d

    if-eq p0, v7, :cond_70

    const/4 v1, 0x5

    if-ne p0, v1, :cond_7d

    :cond_70
    new-array v1, v4, [Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/business/world/UniverseName;->STATION_OMICRON_PRIME_GOODS:Ljava/lang/String;

    aput-object v2, v1, v5

    const-string v2, "Omicron goods station (Omicron Prime)"

    aput-object v2, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    :cond_7d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [[Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    return-object v0
.end method

.method static addArc(FFFF)V
    .registers 7

    .prologue
    .line 519
    sget v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcCount:I

    rem-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x6

    .line 520
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    aput p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x1

    aput p1, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x2

    aput p2, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x3

    aput p3, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v0, v0, 0x4

    const/high16 v2, 0x43200000    # 160.0f

    aput v2, v1, v0

    .line 521
    sget v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcCount:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcCount:I

    .line 522
    return-void
.end method

.method public static bullet(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Z)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 3

    .prologue
    .line 368
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->bullet(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;ZZ)Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    return-object v0
.end method

.method static bullet(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;ZZ)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 13

    .prologue
    .line 373
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v2

    .line 374
    if-gez v2, :cond_8

    const/4 v0, 0x0

    .line 387
    :goto_7
    return-object v0

    .line 375
    :cond_8
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-nez v0, :cond_a7

    .line 376
    const/16 v0, 0xc

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 377
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "fx_bolt"

    aput-object v3, v1, v0

    const/4 v0, 0x1

    const-string v3, "fx_bolt"

    aput-object v3, v1, v0

    const/4 v0, 0x2

    const-string v3, "fx_core"

    aput-object v3, v1, v0

    const/4 v0, 0x3

    const-string v3, "fx_glow"

    aput-object v3, v1, v0

    const/4 v0, 0x4

    const-string v3, "fx_bolt"

    aput-object v3, v1, v0

    const/4 v0, 0x5

    const-string v3, "fx_spark"

    aput-object v3, v1, v0

    .line 378
    const/4 v0, 0x6

    new-array v3, v0, [[F

    const/4 v0, 0x0

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_dc

    aput-object v4, v3, v0

    const/4 v0, 0x1

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_e4

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_ec

    aput-object v4, v3, v0

    const/4 v0, 0x3

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_f4

    aput-object v4, v3, v0

    const/4 v0, 0x4

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_fc

    aput-object v4, v3, v0

    const/4 v0, 0x5

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_104

    aput-object v4, v3, v0

    .line 379
    const/4 v0, 0x0

    :goto_6d
    const/4 v4, 0x6

    if-ge v0, v4, :cond_a7

    .line 380
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v5, v1, v0

    aget-object v6, v3, v0

    const/4 v7, 0x0

    aget v6, v6, v7

    aget-object v7, v3, v0

    const/4 v8, 0x1

    aget v7, v7, v8

    const/4 v8, 0x1

    invoke-static {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->fixed(Ljava/lang/String;FFZ)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-result-object v5

    aput-object v5, v4, v0

    .line 381
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    add-int/lit8 v5, v0, 0x6

    aget-object v6, v1, v0

    aget-object v7, v3, v0

    const/4 v8, 0x0

    aget v7, v7, v8

    const v8, 0x3fe66666    # 1.8f

    mul-float/2addr v7, v8

    aget-object v8, v3, v0

    const/4 v9, 0x1

    aget v8, v8, v9

    const v9, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v9

    const/4 v9, 0x1

    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->fixed(Ljava/lang/String;FFZ)Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-result-object v6

    aput-object v6, v4, v5

    .line 379
    add-int/lit8 v0, v0, 0x1

    goto :goto_6d

    .line 384
    :cond_a7
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->sprites:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz p1, :cond_c7

    const/4 v0, 0x6

    :goto_ac
    add-int/2addr v0, v2

    aget-object v1, v1, v0

    .line 385
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-nez v0, :cond_bb

    const/4 v0, 0x2

    if-ne v2, v0, :cond_c9

    const-string v0, "fx_core"

    :goto_b8
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->rebind(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;)V

    .line 386
    :cond_bb
    if-eqz p2, :cond_c0

    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->trail(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;I)V

    .line 387
    :cond_c0
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-nez v0, :cond_d8

    const/4 v0, 0x0

    goto/16 :goto_7

    .line 384
    :cond_c7
    const/4 v0, 0x0

    goto :goto_ac

    .line 385
    :cond_c9
    const/4 v0, 0x3

    if-ne v2, v0, :cond_cf

    const-string v0, "fx_glow"

    goto :goto_b8

    :cond_cf
    const/4 v0, 0x5

    if-ne v2, v0, :cond_d5

    const-string v0, "fx_spark"

    goto :goto_b8

    :cond_d5
    const-string v0, "fx_bolt"

    goto :goto_b8

    :cond_d8
    move-object v0, v1

    .line 387
    goto/16 :goto_7

    .line 378
    nop

    :array_dc
    .array-data 4
        0x41c00000    # 24.0f
        0x433e0000    # 190.0f
    .end array-data

    :array_e4
    .array-data 4
        0x41200000    # 10.0f
        0x42100000    # 36.0f
    .end array-data

    :array_ec
    .array-data 4
        0x42800000    # 64.0f
        0x42800000    # 64.0f
    .end array-data

    :array_f4
    .array-data 4
        0x42300000    # 44.0f
        0x42300000    # 44.0f
    .end array-data

    :array_fc
    .array-data 4
        0x41900000    # 18.0f
        0x42800000    # 64.0f
    .end array-data

    :array_104
    .array-data 4
        0x42300000    # 44.0f
        0x42300000    # 44.0f
    .end array-data
.end method

.method public static desc(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x2

    const/4 v5, 0x0

    .line 238
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->desc(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v0

    .line 239
    if-eqz v0, :cond_a

    .line 256
    :goto_9
    return-object v0

    .line 240
    :cond_a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->parse(Ljava/lang/String;)[I

    move-result-object v1

    .line 241
    if-nez v1, :cond_16

    const/4 v0, 0x0

    goto :goto_9

    .line 243
    :cond_16
    array-length v0, v1

    if-le v0, v6, :cond_6c

    .line 244
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "A Reaver shell scatters jagged metal across the target\'s path."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v5

    const-string v2, "A Helion focusing array channels its charge into a narrow, brilliant lance."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v7

    const-string v2, "Living Kre\'tari weapons shed hardened spines grown within their own bodies."

    .line 245
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v6

    .line 246
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<b>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_NAME:[Ljava/lang/String;

    aget v4, v1, v6

    aget-object v3, v3, v4

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "</b>: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, v1, v6

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, v1, v5

    aget v1, v1, v7

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->source(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 248
    :cond_6c
    aget v0, v1, v5

    packed-switch v0, :pswitch_data_b6

    .line 254
    const-string v0, "<b>Arc Projector</b>: lightning bolts that jump from the target to 2 more enemies within 450 (60% damage each)."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 256
    :goto_77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, v1, v5

    aget v1, v1, v7

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->source(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_9

    .line 249
    :pswitch_92
    const-string v0, "<b>Railgun</b>: magnetic slug thrower. Very long range, near-instant slugs, heavy damage per shot, slow reload."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 250
    :pswitch_99
    const-string v0, "<b>Autocannon</b>: rapid-fire projectile gun. Small shells, huge rate of fire, spread at range."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 251
    :pswitch_a0
    const-string v0, "<b>Artillery</b>: siege gun. Very slow reload, enormous shells that also hit everything within 180 of the impact (50%)."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 252
    :pswitch_a7
    const-string v0, "<b>Blaster</b>: short-range plasma brawler. The highest damage per second, but the bolts fizzle out quickly."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 253
    :pswitch_ae
    const-string v0, "<b>Disintegrator</b>: entropic beam pulses. Damage ramps up to +100% while you keep hitting the same target, resets when you switch."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 248
    nop

    :pswitch_data_b6
    .packed-switch 0x0
        :pswitch_92
        :pswitch_99
        :pswitch_a0
        :pswitch_a7
        :pswitch_ae
    .end packed-switch
.end method

.method static drawArcs(J)V
    .registers 16

    .prologue
    .line 526
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModShots;->draw(J)V

    .line 527
    const/4 v0, 0x0

    move v11, v0

    :goto_5
    const/16 v0, 0x8

    if-ge v11, v0, :cond_96

    .line 528
    mul-int/lit8 v0, v11, 0x6

    .line 529
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x4

    aget v1, v1, v2

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1a

    .line 527
    :goto_16
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_5

    .line 530
    :cond_1a
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x4

    aget v3, v1, v2

    long-to-float v4, p0

    sub-float/2addr v3, v4

    aput v3, v1, v2

    .line 531
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    aget v10, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x1

    aget v9, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v2, v0, 0x2

    aget v12, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->arcs:[F

    add-int/lit8 v0, v0, 0x3

    aget v13, v1, v0

    .line 533
    const/4 v2, 0x1

    move v8, v2

    move v1, v9

    move v0, v10

    :goto_3e
    const/4 v2, 0x7

    if-gt v8, v2, :cond_7e

    .line 534
    int-to-float v2, v8

    const/high16 v3, 0x40e00000    # 7.0f

    div-float v3, v2, v3

    .line 535
    sub-float v2, v12, v10

    mul-float/2addr v2, v3

    add-float v4, v10, v2

    const/4 v2, 0x7

    if-ge v8, v2, :cond_7a

    const/high16 v2, -0x3e500000    # -22.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    :goto_56
    add-float/2addr v2, v4

    .line 536
    sub-float v4, v13, v9

    mul-float/2addr v3, v4

    add-float v4, v9, v3

    const/4 v3, 0x7

    if-ge v8, v3, :cond_7c

    const/high16 v3, -0x3e500000    # -22.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v3, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    :goto_67
    add-float/2addr v3, v4

    .line 537
    const/high16 v4, 0x3f400000    # 0.75f

    const v5, 0x3f59999a    # 0.85f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    .line 533
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    move v1, v3

    move v0, v2

    goto :goto_3e

    .line 535
    :cond_7a
    const/4 v2, 0x0

    goto :goto_56

    .line 536
    :cond_7c
    const/4 v3, 0x0

    goto :goto_67

    .line 541
    :cond_7e
    const-string v0, "fx_glow"

    const/high16 v3, 0x428c0000    # 70.0f

    const/high16 v4, 0x428c0000    # 70.0f

    const/4 v5, 0x0

    const v6, 0x3f0ccccd    # 0.55f

    const/high16 v7, 0x3f400000    # 0.75f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f4ccccd    # 0.8f

    const/4 v10, 0x1

    move v1, v12

    move v2, v13

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_16

    .line 543
    :cond_96
    return-void
.end method

.method static enemyRamp()F
    .registers 6

    .prologue
    .line 513
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 514
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampTargetE:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_12

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLastE:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_14

    :cond_12
    const/4 v0, 0x0

    .line 515
    :goto_13
    return v0

    :cond_14
    const/high16 v2, 0x3f800000    # 1.0f

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampSinceE:J

    sub-long/2addr v0, v4

    long-to-float v0, v0

    const v1, 0x453b8000    # 3000.0f

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_13
.end method

.method static extraRange(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)F
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 153
    if-nez p0, :cond_6

    .line 155
    :cond_5
    :goto_5
    return v0

    .line 154
    :cond_6
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    array-length v4, v3

    move v1, v2

    :goto_a
    if-ge v1, v4, :cond_5

    aget-object v5, v3, v1

    aget-object v6, v5, v2

    if-eq v6, p0, :cond_17

    const/4 v6, 0x1

    aget-object v5, v5, v6

    if-ne v5, p0, :cond_1b

    :cond_17
    const v0, 0x3f933333    # 1.15f

    goto :goto_5

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_a
.end method

.method public static extraSpec(I)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;
    .registers 3

    .prologue
    .line 148
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    array-length v1, v1

    div-int v1, p0, v1

    aget-object v0, v0, v1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    array-length v1, v1

    rem-int v1, p0, v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method static factionShop(Lfr/testudo/spacecorsair/business/world/station/Station;)Z
    .registers 3

    .prologue
    .line 288
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->stocked:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static family(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I
    .registers 7

    .prologue
    const/4 v5, 0x6

    const/4 v0, -0x1

    const/4 v2, 0x0

    .line 191
    if-nez p0, :cond_6

    .line 194
    :cond_5
    :goto_5
    return v0

    :cond_6
    move v1, v2

    .line 192
    :goto_7
    if-ge v1, v5, :cond_1d

    move v3, v2

    :goto_a
    const/4 v4, 0x4

    if-ge v3, v4, :cond_1a

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->SPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    if-ne v4, p0, :cond_17

    move v0, v1

    goto :goto_5

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1d
    move v1, v2

    .line 193
    :goto_1e
    if-ge v1, v5, :cond_5

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    aget-object v3, v3, v1

    if-ne v2, v3, :cond_2a

    move v0, v1

    goto :goto_5

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e
.end method

.method static familyName(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 201
    if-ltz p0, :cond_e

    const/4 v0, 0x6

    if-ge p0, v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->FAMILY_NAMES:[Ljava/lang/String;

    aget-object v0, v0, p0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_d
    return-object v0

    :cond_e
    const-string v0, ""

    goto :goto_d
.end method

.method static familyOf(Ljava/lang/Object;)I
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 205
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    if-nez v1, :cond_6

    .line 208
    :cond_5
    :goto_5
    return v0

    .line 206
    :cond_6
    check-cast p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 207
    const/4 v1, 0x0

    :goto_b
    const/4 v3, 0x6

    if-ge v1, v3, :cond_5

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    aget-object v3, v3, v1

    if-ne v3, v2, :cond_16

    move v0, v1

    goto :goto_5

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_b
.end method

.method public static label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x1

    .line 230
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v0

    .line 231
    if-eqz v0, :cond_9

    .line 234
    :goto_8
    return-object v0

    .line 232
    :cond_9
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->parse(Ljava/lang/String;)[I

    move-result-object v0

    .line 233
    if-eqz v0, :cond_3e

    array-length v1, v0

    if-le v1, v3, :cond_3e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget v2, v0, v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->tierName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_NAME:[Ljava/lang/String;

    aget v0, v0, v3

    aget-object v0, v2, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 234
    :cond_3e
    if-nez v0, :cond_42

    const/4 v0, 0x0

    goto :goto_8

    :cond_42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget v2, v0, v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->tierName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->NAME:[Ljava/lang/String;

    const/4 v3, 0x0

    aget v0, v0, v3

    aget-object v0, v2, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method public static onBullet(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/Object;)V
    .registers 8

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 326
    :try_start_2
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v2

    .line 327
    if-gez v2, :cond_9

    .line 340
    :goto_8
    return-void

    .line 328
    :cond_9
    check-cast p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    .line 329
    if-nez p0, :cond_3b

    const/4 v1, -0x1

    .line 330
    :goto_e
    if-ltz v1, :cond_42

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_COLOR:[[F

    aget-object v1, v3, v1

    .line 331
    :goto_14
    const/4 v3, 0x0

    aget v3, v1, v3

    iput v3, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->r:F

    .line 332
    const/4 v3, 0x1

    aget v3, v1, v3

    iput v3, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->g:F

    .line 333
    const/4 v3, 0x2

    aget v1, v1, v3

    iput v1, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->b:F

    .line 334
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->a:F

    .line 335
    iget-wide v4, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    long-to-float v1, v4

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->STAT:[[F

    aget-object v2, v3, v2

    const/4 v3, 0x4

    aget v2, v2, v3

    mul-float/2addr v1, v2

    if-nez p0, :cond_47

    :goto_34
    mul-float/2addr v0, v1

    float-to-long v0, v0

    iput-wide v0, p1, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    goto :goto_8

    .line 337
    :catch_39
    move-exception v0

    goto :goto_8

    .line 329
    :cond_3b
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v1

    goto :goto_e

    .line 330
    :cond_42
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v1, v1, v2

    goto :goto_14

    .line 335
    :cond_47
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->extraRange(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)F
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_4c} :catch_39

    move-result v0

    goto :goto_34
.end method

.method public static onImpact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;)V
    .registers 19

    .prologue
    .line 415
    :try_start_0
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModLance;->onImpact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 502
    :cond_6
    :goto_6
    return-void

    .line 416
    :cond_7
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->lanceRepeat(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 417
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v3

    .line 418
    if-eqz p1, :cond_6

    .line 419
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModShots;->impact(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    .line 420
    if-ltz v3, :cond_6

    .line 421
    if-nez v2, :cond_22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModVfx;->impact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;I)V

    .line 422
    :cond_22
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v5, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 423
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v12, v2, v3

    .line 424
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-ne v2, v5, :cond_68

    const/4 v2, 0x1

    move v4, v2

    .line 425
    :goto_32
    if-nez v4, :cond_3b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->onImpact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;I)V

    .line 426
    :cond_3b
    packed-switch v3, :pswitch_data_346

    .line 496
    :pswitch_3e
    const-string v2, "fx_core"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x430c0000    # 140.0f

    const/high16 v8, 0x41c00000    # 24.0f

    const/high16 v9, 0x42700000    # 60.0f

    const/4 v10, 0x0

    aget v10, v12, v10

    const/4 v11, 0x1

    aget v11, v12, v11

    const/4 v13, 0x2

    aget v12, v12, v13

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto :goto_6

    .line 499
    :catch_66
    move-exception v2

    goto :goto_6

    .line 424
    :cond_68
    const/4 v2, 0x0

    move v4, v2

    goto :goto_32

    .line 428
    :pswitch_6b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 429
    if-nez v4, :cond_c9

    .line 430
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampTargetE:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p1

    if-ne v0, v2, :cond_81

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLastE:J

    sub-long v2, v6, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_85

    :cond_81
    sput-object p1, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampTargetE:Lfr/testudo/spacecorsair/business/Element;

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampSinceE:J

    .line 431
    :cond_85
    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLastE:J

    .line 432
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampSinceE:J

    sub-long/2addr v6, v8

    long-to-float v5, v6

    const v6, 0x453b8000    # 3000.0f

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    .line 433
    const-string v2, "fx_core"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43200000    # 160.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x42b40000    # 90.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3eb33333    # 0.35f

    const v12, 0x3e99999a    # 0.3f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_6

    .line 438
    :cond_c9
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLast:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_11e

    const-wide/16 v2, 0x0

    .line 439
    :goto_d3
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampTarget:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p1

    if-eq v0, v4, :cond_123

    sput-object p1, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampTarget:Lfr/testudo/spacecorsair/business/Element;

    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    .line 442
    :goto_de
    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLast:J

    .line 443
    sget v11, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    .line 444
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v3, v11

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    .line 445
    const-string v2, "fx_core"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43200000    # 160.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x42700000    # 60.0f

    const/high16 v10, 0x42a00000    # 80.0f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v12, 0x3e800000    # 0.25f

    const v13, 0x3e4ccccd    # 0.2f

    mul-float/2addr v11, v13

    add-float/2addr v11, v12

    const v12, 0x3e99999a    # 0.3f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_6

    .line 438
    :cond_11e
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLast:J

    sub-long v2, v6, v2

    goto :goto_d3

    .line 440
    :cond_123
    const-wide/16 v4, 0x3e8

    cmp-long v4, v2, v4

    if-gtz v4, :cond_13a

    const/high16 v4, 0x3f800000    # 1.0f

    sget v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    long-to-float v2, v2

    const v3, 0x453b8000    # 3000.0f

    div-float/2addr v2, v3

    add-float/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    goto :goto_de

    .line 441
    :cond_13a
    const/4 v4, 0x0

    sget v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    const-wide/16 v8, 0x3e8

    sub-long/2addr v2, v8

    long-to-float v2, v2

    const v3, 0x453b8000    # 3000.0f

    div-float/2addr v2, v3

    sub-float v2, v5, v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    goto :goto_de

    .line 449
    :pswitch_14e
    if-eqz v4, :cond_173

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 451
    :goto_155
    const/4 v2, 0x0

    move v3, v2

    :goto_157
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v3, v2, :cond_19a

    .line 452
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 453
    move-object/from16 v0, p1

    if-eq v2, v0, :cond_16f

    iget-boolean v6, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v6, :cond_179

    .line 451
    :cond_16f
    :goto_16f
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_157

    .line 450
    :cond_173
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto :goto_155

    .line 454
    :cond_179
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    const/high16 v7, 0x43340000    # 180.0f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_16f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p0

    invoke-virtual {v2, v6, v7, v0}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    goto :goto_16f

    .line 456
    :cond_19a
    if-nez v4, :cond_1d6

    if-eqz v5, :cond_1d6

    move-object/from16 v0, p1

    if-eq v0, v5, :cond_1d6

    iget-object v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const/high16 v3, 0x435c0000    # 220.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1d6

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    instance-of v2, v2, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v2, :cond_1c0

    .line 457
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->playerWanted()Z

    move-result v2

    if-eqz v2, :cond_1d6

    .line 458
    :cond_1c0
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    invoke-static {v5, v2, v0}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p0

    invoke-virtual {v5, v2, v3, v0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 459
    :cond_1d6
    const-string v2, "fx_core"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43820000    # 260.0f

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x43820000    # 260.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3ecccccd    # 0.4f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 460
    const-string v2, "fx_shock"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43be0000    # 380.0f

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x43be0000    # 380.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const v12, 0x3e4ccccd    # 0.2f

    const v13, 0x3f4ccccd    # 0.8f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 461
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_223
    const/4 v2, 0x4

    move/from16 v0, v16

    if-ge v0, v2, :cond_268

    .line 462
    const-string v2, "fx_smoke"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, -0x3d900000    # -60.0f

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    const/high16 v6, -0x3d900000    # -60.0f

    const/high16 v7, 0x42700000    # 60.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    const/high16 v7, 0x44960000    # 1200.0f

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x42f00000    # 120.0f

    const v10, 0x3eb33333    # 0.35f

    const v11, 0x3ea8f5c3    # 0.33f

    const v12, 0x3e99999a    # 0.3f

    const v13, 0x3f19999a    # 0.6f

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 463
    const v2, 0x3f99999a    # 1.2f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 461
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_223

    .line 465
    :cond_268
    const-string v2, "titan_blast"

    const v3, 0x3ee66666    # 0.45f

    const/high16 v4, 0x3fa00000    # 1.25f

    const-wide/16 v6, 0x96

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_6

    .line 469
    :pswitch_276
    if-eqz v4, :cond_2ab

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 472
    :goto_27d
    const/4 v3, 0x0

    .line 473
    const/4 v2, 0x0

    move v7, v2

    move v8, v3

    move-object/from16 v9, p1

    :goto_283
    const/4 v2, 0x2

    if-ge v7, v2, :cond_2c1

    .line 474
    const/4 v5, 0x0

    .line 475
    const/high16 v3, 0x43e10000    # 450.0f

    .line 476
    const/4 v2, 0x0

    move v6, v2

    :goto_28b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v6, v2, :cond_2bf

    .line 477
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 478
    move-object/from16 v0, p1

    if-eq v2, v0, :cond_343

    if-eq v2, v9, :cond_343

    iget-boolean v4, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v4, :cond_2b1

    move-object v2, v5

    .line 476
    :goto_2a6
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    move-object v5, v2

    goto :goto_28b

    .line 470
    :cond_2ab
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto :goto_27d

    .line 479
    :cond_2b1
    iget-object v4, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v10, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v10}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v4

    .line 480
    cmpg-float v10, v4, v3

    if-gez v10, :cond_343

    move v3, v4

    goto :goto_2a6

    .line 482
    :cond_2bf
    if-nez v5, :cond_2e9

    .line 489
    :cond_2c1
    const-string v2, "fx_spark"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43480000    # 200.0f

    const/high16 v8, 0x42700000    # 60.0f

    const/high16 v9, 0x41a00000    # 20.0f

    const/4 v10, 0x0

    aget v10, v12, v10

    const/4 v11, 0x1

    aget v11, v12, v11

    const/4 v13, 0x2

    aget v12, v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_6

    .line 483
    :cond_2e9
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->damage:F

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, p0

    invoke-virtual {v5, v2, v3, v0}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 484
    iget-object v2, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v3, v4, v6}, Lfr/testudo/spacecorsair/mod/ModWeapons;->addArc(FFFF)V

    .line 485
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->near:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 487
    add-int/lit8 v3, v8, 0x1

    .line 473
    add-int/lit8 v2, v7, 0x1

    move v7, v2

    move v8, v3

    move-object v9, v5

    goto/16 :goto_283

    .line 493
    :pswitch_31b
    const-string v2, "fx_streak"

    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43480000    # 200.0f

    const/high16 v8, 0x42f00000    # 120.0f

    const/high16 v9, 0x42700000    # 60.0f

    const/4 v10, 0x0

    aget v10, v12, v10

    const/4 v11, 0x1

    aget v11, v12, v11

    const/4 v13, 0x2

    aget v12, v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_341
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_341} :catch_66

    goto/16 :goto_6

    :cond_343
    move-object v2, v5

    goto/16 :goto_2a6

    .line 426
    :pswitch_data_346
    .packed-switch 0x0
        :pswitch_31b
        :pswitch_3e
        :pswitch_14e
        :pswitch_3e
        :pswitch_6b
        :pswitch_276
    .end packed-switch
.end method

.method private static parse(Ljava/lang/String;)[I
    .registers 8

    .prologue
    const/4 v4, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 216
    move v1, v2

    :goto_5
    if-ge v1, v4, :cond_34

    .line 217
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_BASE:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 216
    :cond_11
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 218
    :cond_15
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_BASE:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->tierOf(Ljava/lang/String;)I

    move-result v3

    .line 219
    if-ltz v3, :cond_11

    new-array v0, v4, [I

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_PARENT:[I

    aget v4, v4, v1

    aput v4, v0, v2

    aput v3, v0, v5

    aput v1, v0, v6

    .line 226
    :goto_33
    return-object v0

    :cond_34
    move v1, v2

    .line 221
    :goto_35
    const/4 v0, 0x6

    if-ge v1, v0, :cond_5f

    .line 222
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->BASE:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_46

    .line 221
    :cond_42
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_35

    .line 223
    :cond_46
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->BASE:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->tierOf(Ljava/lang/String;)I

    move-result v3

    .line 224
    if-ltz v3, :cond_42

    new-array v0, v6, [I

    aput v1, v0, v2

    aput v3, v0, v5

    goto :goto_33

    .line 226
    :cond_5f
    const/4 v0, 0x0

    goto :goto_33
.end method

.method public static playFire(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z
    .registers 8

    .prologue
    const/4 v5, 0x6

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 348
    :try_start_4
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->family(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v4

    .line 349
    if-gez v4, :cond_d

    .line 358
    :goto_c
    return v0

    .line 350
    :cond_d
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 351
    if-nez v2, :cond_36

    const/4 v2, -0x1

    move v3, v2

    .line 352
    :goto_17
    if-ne v3, v5, :cond_3a

    const v2, 0x3f3851ec    # 0.72f

    .line 354
    :goto_1c
    if-ne v3, v5, :cond_50

    .line 355
    :goto_1e
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->SOUND:[Ljava/lang/String;

    aget-object v3, v3, v4

    const v5, 0x3f75c28f    # 0.96f

    const v6, 0x3f851eb8    # 1.04f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    mul-float/2addr v2, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->GAP:[J

    aget-wide v4, v5, v4

    invoke-static {v3, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 356
    const/4 v0, 0x1

    goto :goto_c

    .line 351
    :cond_36
    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_38} :catch_53

    move v3, v2

    goto :goto_17

    .line 352
    :cond_3a
    const/4 v2, 0x4

    if-eq v3, v2, :cond_40

    const/4 v2, 0x5

    if-ne v3, v2, :cond_44

    :cond_40
    const v2, 0x3f570a3d    # 0.84f

    goto :goto_1c

    .line 353
    :cond_44
    const/4 v2, 0x2

    if-eq v3, v2, :cond_4a

    const/4 v2, 0x3

    if-ne v3, v2, :cond_4e

    :cond_4a
    const v2, 0x3f6e147b    # 0.93f

    goto :goto_1c

    :cond_4e
    move v2, v1

    goto :goto_1c

    .line 354
    :cond_50
    const/high16 v1, 0x3f400000    # 0.75f

    goto :goto_1e

    .line 357
    :catch_53
    move-exception v1

    goto :goto_c
.end method

.method static playerRamp()F
    .registers 6

    .prologue
    const-wide/16 v4, 0x3e8

    .line 507
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLast:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_16

    const-wide v0, 0x7fffffffffffffffL

    .line 508
    :goto_f
    cmp-long v2, v0, v4

    if-gtz v2, :cond_1e

    sget v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    .line 509
    :goto_15
    return v0

    .line 507
    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLast:J

    sub-long/2addr v0, v2

    goto :goto_f

    .line 509
    :cond_1e
    const/4 v2, 0x0

    sget v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->rampLevel:F

    sub-long/2addr v0, v4

    long-to-float v0, v0

    const v1, 0x453b8000    # 3000.0f

    div-float/2addr v0, v1

    sub-float v0, v3, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_15
.end method

.method static reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I
    .registers 9

    .prologue
    const/4 v7, 0x3

    const/4 v0, -0x1

    const/4 v3, 0x0

    .line 179
    if-nez p0, :cond_6

    .line 182
    :cond_5
    :goto_5
    return v0

    :cond_6
    move v1, v3

    .line 180
    :goto_7
    if-ge v1, v7, :cond_1d

    move v2, v3

    :goto_a
    const/4 v4, 0x4

    if-ge v2, v4, :cond_1a

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->RSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    aget-object v4, v4, v1

    aget-object v4, v4, v2

    if-ne v4, p0, :cond_17

    move v0, v1

    goto :goto_5

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1d
    move v1, v3

    .line 181
    :goto_1e
    if-ge v1, v7, :cond_5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->XSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    add-int/lit8 v4, v1, 0x6

    aget-object v4, v2, v4

    array-length v5, v4

    move v2, v3

    :goto_28
    if-ge v2, v5, :cond_33

    aget-object v6, v4, v2

    if-ne v6, p0, :cond_30

    move v0, v1

    goto :goto_5

    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e
.end method

.method public static reskinSpec(I)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;
    .registers 3

    .prologue
    .line 174
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->RSPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    div-int/lit8 v1, p0, 0x4

    aget-object v0, v0, v1

    rem-int/lit8 v1, p0, 0x4

    aget-object v0, v0, v1

    return-object v0
.end method

.method private static soldAt(II)Ljava/lang/String;
    .registers 8

    .prologue
    .line 270
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 271
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->SHOP_RULES(II)[[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_b
    if-ge v0, v3, :cond_18

    aget-object v4, v2, v0

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 272
    :cond_18
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "rare drop"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_24
    return-object v0

    :cond_25
    const-string v0, ", "

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_24
.end method

.method private static source(II)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v2, 0x4

    .line 261
    if-eq p1, v2, :cond_6

    const/4 v0, 0x5

    if-ne p1, v0, :cond_4d

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "15% longer range than other guns of its kind."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 262
    :goto_1f
    if-lt p1, v2, :cond_50

    const/16 v1, 0x8

    if-eq p1, v1, :cond_50

    .line 263
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "<br><br><font color=\'#c8c8c8\'><b>Found:</b> dropped by enemies around level "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_REQ:[I

    add-int/lit8 v2, p1, -0x4

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".</font>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 265
    :goto_4c
    return-object v0

    .line 261
    :cond_4d
    const-string v0, ""

    goto :goto_1f

    .line 265
    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<br><br><font color=\'#6ad0ff\'><b>Sold at:</b> "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->soldAt(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</font>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4c
.end method

.method public static spec(I)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;
    .registers 3

    .prologue
    .line 187
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->SPECS:[[Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    div-int/lit8 v1, p0, 0x4

    aget-object v0, v0, v1

    rem-int/lit8 v1, p0, 0x4

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static stockShops()V
    .registers 14

    .prologue
    const/4 v2, 0x0

    .line 293
    :try_start_1
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v7, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v6, v2

    .line 294
    :goto_a
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_9e

    .line 295
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 296
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v1, :cond_22

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->stocked:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 294
    :cond_22
    :goto_22
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_a

    .line 297
    :cond_26
    check-cast v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    .line 298
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->name:Ljava/lang/String;

    if-eqz v1, :cond_22

    .line 299
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    move v5, v2

    move v1, v2

    .line 301
    :goto_34
    const/4 v3, 0x6

    if-ge v5, v3, :cond_ab

    move v4, v2

    .line 302
    :goto_38
    const/16 v3, 0x8

    if-gt v4, v3, :cond_a7

    .line 303
    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModWeapons;->SHOP_RULES(II)[[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    move v3, v2

    :goto_42
    if-ge v3, v10, :cond_a3

    aget-object v11, v9, v3

    .line 304
    const/4 v12, 0x0

    aget-object v12, v11, v12

    if-eqz v12, :cond_a0

    const/4 v12, 0x0

    aget-object v11, v11, v12

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_a0

    .line 305
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModWeapons;->typeName(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v11

    invoke-static {v11}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->ofInfinite(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v11

    invoke-virtual {v1, v11}, Lfr/testudo/spacecorsair/business/player/Inventory;->addObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)Z

    move v1, v2

    .line 306
    :goto_6a
    const/4 v11, 0x3

    if-ge v1, v11, :cond_9f

    .line 307
    sget-object v11, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_PARENT:[I

    aget v11, v11, v1

    if-eq v11, v5, :cond_76

    .line 306
    :goto_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_6a

    .line 308
    :cond_76
    iget-object v11, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lfr/testudo/spacecorsair/mod/ModWeapons;->RESKIN_BASE:[Ljava/lang/String;

    aget-object v13, v13, v1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModWeapons;->suffix(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v12

    invoke-static {v12}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->ofInfinite(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v12

    invoke-virtual {v11, v12}, Lfr/testudo/spacecorsair/business/player/Inventory;->addObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)Z

    goto :goto_73

    .line 317
    :catch_9d
    move-exception v0

    .line 320
    :cond_9e
    return-void

    .line 310
    :cond_9f
    const/4 v1, 0x1

    .line 303
    :cond_a0
    add-int/lit8 v3, v3, 0x1

    goto :goto_42

    .line 302
    :cond_a3
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_38

    .line 301
    :cond_a7
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_34

    .line 315
    :cond_ab
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWeapons;->stocked:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_b4} :catch_9d

    goto/16 :goto_22
.end method

.method static suffix(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 164
    if-nez p0, :cond_5

    const-string v0, ""

    :goto_4
    return-object v0

    :cond_5
    const/4 v0, 0x4

    if-ge p0, v0, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_LEVELS:[I

    aget v1, v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_20
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x4

    aget-object v0, v0, v1

    goto :goto_4
.end method

.method static tierName(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 159
    const/4 v0, 0x4

    if-ge p0, v0, :cond_c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->TIER_NAME:[Ljava/lang/String;

    aget-object v0, v0, p0

    :goto_7
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->re(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA_NAME:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x4

    aget-object v0, v0, v1

    goto :goto_7
.end method

.method private static tierOf(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 168
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->EXTRA:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, 0x4

    if-ge v0, v1, :cond_16

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->suffix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 169
    :goto_12
    return v0

    .line 168
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 169
    :cond_16
    const/4 v0, -0x1

    goto :goto_12
.end method

.method static trail(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;I)V
    .registers 16

    .prologue
    .line 392
    if-nez p1, :cond_61

    .line 393
    const-string v0, "fx_beam"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43a00000    # 320.0f

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v7, 0x40c00000    # 6.0f

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v8, v8, p1

    const/4 v9, 0x0

    aget v8, v8, v9

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v9, v9, p1

    const/4 v10, 0x1

    aget v9, v9, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v10, v10, p1

    const/4 v11, 0x2

    aget v10, v10, v11

    const v11, 0x3f59999a    # 0.85f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 394
    const-string v0, "fx_glow"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43340000    # 180.0f

    const/high16 v6, 0x428c0000    # 70.0f

    const/high16 v7, 0x41a00000    # 20.0f

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v8, v8, p1

    const/4 v9, 0x0

    aget v8, v8, v9

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v9, v9, p1

    const/4 v10, 0x1

    aget v9, v9, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModWeapons;->COLOR:[[F

    aget-object v10, v10, p1

    const/4 v11, 0x2

    aget v10, v10, v11

    const v11, 0x3f19999a    # 0.6f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 402
    :cond_60
    :goto_60
    return-void

    .line 395
    :cond_61
    const/4 v0, 0x2

    if-ne p1, v0, :cond_b1

    .line 396
    const-string v0, "fx_glow"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43200000    # 160.0f

    const/high16 v6, 0x42dc0000    # 110.0f

    const/high16 v7, 0x42480000    # 50.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x3e800000    # 0.25f

    const/high16 v11, 0x3f400000    # 0.75f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 397
    sget v0, Lfr/testudo/spacecorsair/mod/ModWeapons;->trail:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->trail:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_60

    .line 398
    const-string v0, "fx_smoke"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x44610000    # 900.0f

    const/high16 v6, 0x41f00000    # 30.0f

    const/high16 v7, 0x42a00000    # 80.0f

    const/high16 v8, 0x3f000000    # 0.5f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3ecccccd    # 0.4f

    const v11, 0x3f19999a    # 0.6f

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto :goto_60

    .line 399
    :cond_b1
    const/4 v0, 0x5

    if-ne p1, v0, :cond_60

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_60

    .line 400
    const-string v0, "fx_spark"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v2, -0x3ea00000    # -14.0f

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    add-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, -0x3ea00000    # -14.0f

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    add-float/2addr v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x42f00000    # 120.0f

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x41000000    # 8.0f

    const v8, 0x3f333333    # 0.7f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_60
.end method

.method static typeName(II)Ljava/lang/String;
    .registers 4

    .prologue
    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->BASE:[Ljava/lang/String;

    aget-object v1, v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->suffix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
