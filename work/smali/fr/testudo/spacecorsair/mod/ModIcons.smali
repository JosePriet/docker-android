.class public final Lfr/testudo/spacecorsair/mod/ModIcons;
.super Ljava/lang/Object;
.source "ModIcons.java"


# static fields
.field private static last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyBackground(Landroid/widget/ImageView;)V
    .registers 4

    .prologue
    .line 23
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIcons;->icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 24
    if-eqz v0, :cond_12

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 25
    :cond_12
    return-void
.end method

.method public static applyImage(Landroid/widget/ImageView;)V
    .registers 2

    .prologue
    .line 28
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIcons;->icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 29
    if-eqz v0, :cond_9

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 30
    :cond_9
    return-void
.end method

.method private static icon(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 34
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 35
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 36
    if-eqz v1, :cond_a

    if-nez p0, :cond_b

    .line 43
    :cond_a
    :goto_a
    return-object v3

    .line 37
    :cond_b
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v2

    .line 38
    instance-of v1, v2, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    if-eqz v1, :cond_a

    .line 39
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    move-object v1, v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "icon_phoenix_lance"

    const/16 v4, 0x100

    invoke-static {v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModComms;->asset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_a

    .line 40
    :cond_2a
    check-cast v2, Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->family(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v1

    .line 41
    if-gez v1, :cond_35

    move-object v1, v3

    :goto_33
    move-object v3, v1

    goto :goto_a

    :cond_35
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->ICONS:[Ljava/lang/String;

    aget-object v1, v4, v1

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModComms;->asset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_40} :catch_42

    move-result-object v1

    goto :goto_33

    .line 42
    :catch_42
    move-exception v1

    goto :goto_a
.end method

.method public static id(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I
    .registers 2

    .prologue
    .line 18
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModIcons;->last:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 19
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getDrawableId()I

    move-result v0

    return v0
.end method
