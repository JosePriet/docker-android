.class public final Lfr/testudo/spacecorsair/mod/ModIcons;
.super Ljava/lang/Object;
.source "ModIcons.java"


# static fields
.field private static final GOLD:[Landroid/graphics/Bitmap;

.field private static last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 35
    const/4 v0, 0x6

    new-array v0, v0, [Landroid/graphics/Bitmap;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIcons;->GOLD:[Landroid/graphics/Bitmap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyBackground(Landroid/widget/ImageView;)V
    .registers 4

    .prologue
    .line 26
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIcons;->icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 27
    if-eqz v0, :cond_12

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 28
    :cond_12
    return-void
.end method

.method public static applyImage(Landroid/widget/ImageView;)V
    .registers 2

    .prologue
    .line 31
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIcons;->icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 32
    if-eqz v0, :cond_9

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 33
    :cond_9
    return-void
.end method

.method private static gold(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 10

    .prologue
    const/4 v3, 0x1

    const/high16 v7, 0x40000000    # 2.0f

    .line 39
    if-eqz p1, :cond_b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIcons;->GOLD:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p0

    if-eqz v0, :cond_14

    :cond_b
    if-nez p1, :cond_f

    const/4 v0, 0x0

    .line 48
    :goto_e
    return-object v0

    .line 39
    :cond_f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIcons;->GOLD:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p0

    goto :goto_e

    .line 40
    :cond_14
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d0f5c29    # 0.035f

    mul-float/2addr v1, v2

    .line 42
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 43
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 44
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 45
    const/16 v3, -0x37c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v1

    invoke-direct {v4, v1, v1, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v5, v1, v7

    mul-float/2addr v1, v7

    invoke-virtual {v3, v4, v5, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 47
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIcons;->GOLD:[Landroid/graphics/Bitmap;

    aput-object v0, v1, p0

    goto :goto_e
.end method

.method private static icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 53
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 54
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 55
    if-eqz v1, :cond_a

    if-nez p0, :cond_c

    :cond_a
    move-object v1, v3

    .line 64
    :cond_b
    :goto_b
    return-object v1

    .line 56
    :cond_c
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v2

    .line 57
    instance-of v1, v2, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    if-nez v1, :cond_16

    move-object v1, v3

    goto :goto_b

    .line 58
    :cond_16
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    move-object v1, v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "icon_phoenix_lance"

    const/16 v4, 0x100

    invoke-static {v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModComms;->asset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_b

    .line 59
    :cond_2d
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    move-object v1, v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->family(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v4

    .line 60
    if-gez v4, :cond_39

    move-object v1, v3

    goto :goto_b

    .line 61
    :cond_39
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWeapons;->ICONS:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-static {v1, v5}, Lfr/testudo/spacecorsair/mod/ModComms;->asset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 62
    check-cast v2, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->extraRange(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v5

    if-lez v2, :cond_b

    invoke-static {v4, v1}, Lfr/testudo/spacecorsair/mod/ModIcons;->gold(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_54} :catch_56

    move-result-object v1

    goto :goto_b

    .line 63
    :catch_56
    move-exception v1

    move-object v1, v3

    .line 64
    goto :goto_b
.end method

.method public static id(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I
    .registers 2

    .prologue
    .line 21
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 22
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getDrawableId()I

    move-result v0

    return v0
.end method
