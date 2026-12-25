.class public final Lfr/testudo/spacecorsair/mod/ModX0;
.super Ljava/lang/Object;
.source "ModX0.java"


# static fields
.field static final EYES:[[F

.field static final FORMS:I = 0x5

.field static final LEVEL:[I

.field static final NAME:[Ljava/lang/String;

.field static final NOSE:[F

.field static final PART:[[F

.field static final PREF:Ljava/lang/String; = "dev_x0_form"

.field static final ROMAN:[Ljava/lang/String;

.field static final SPINE:[[F

.field static final TURN_DPS:F = 600.0f

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static ang:F

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static lastMs:J

.field private static final m:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x6

    const/4 v5, 0x2

    const/4 v4, 0x4

    const/4 v3, 0x0

    .line 29
    new-array v0, v6, [I

    fill-array-data v0, :array_be

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->LEVEL:[I

    .line 30
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v7

    const/4 v1, 0x1

    const-string v2, "Genesis"

    aput-object v2, v0, v1

    const-string v1, "Awakening"

    aput-object v1, v0, v5

    const/4 v1, 0x3

    const-string v2, "Revenant"

    aput-object v2, v0, v1

    const-string v1, "Executioner"

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, "Thanatos"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->NAME:[Ljava/lang/String;

    .line 31
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v7

    const/4 v1, 0x1

    const-string v2, "I"

    aput-object v2, v0, v1

    const-string v1, "II"

    aput-object v1, v0, v5

    const/4 v1, 0x3

    const-string v2, "III"

    aput-object v2, v0, v1

    const-string v1, "IV"

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, "V"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->ROMAN:[Ljava/lang/String;

    .line 34
    new-array v0, v6, [F

    fill-array-data v0, :array_ce

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->NOSE:[F

    .line 36
    new-array v0, v6, [[F

    aput-object v3, v0, v7

    const/4 v1, 0x1

    aput-object v3, v0, v1

    aput-object v3, v0, v5

    const/4 v1, 0x3

    aput-object v3, v0, v1

    new-array v1, v4, [F

    fill-array-data v1, :array_de

    aput-object v1, v0, v4

    const/4 v1, 0x5

    new-array v2, v4, [F

    fill-array-data v2, :array_ea

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->PART:[[F

    .line 38
    new-array v0, v6, [[F

    aput-object v3, v0, v7

    const/4 v1, 0x1

    aput-object v3, v0, v1

    aput-object v3, v0, v5

    const/4 v1, 0x3

    aput-object v3, v0, v1

    new-array v1, v4, [F

    fill-array-data v1, :array_f6

    aput-object v1, v0, v4

    const/4 v1, 0x5

    new-array v2, v4, [F

    fill-array-data v2, :array_102

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->EYES:[[F

    .line 40
    new-array v0, v6, [[F

    aput-object v3, v0, v7

    const/4 v1, 0x1

    aput-object v3, v0, v1

    aput-object v3, v0, v5

    const/4 v1, 0x3

    aput-object v3, v0, v1

    new-array v1, v5, [F

    fill-array-data v1, :array_10e

    aput-object v1, v0, v4

    const/4 v1, 0x5

    new-array v2, v5, [F

    fill-array-data v2, :array_116

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->SPINE:[[F

    .line 216
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->m:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 234
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 29
    :array_be
    .array-data 4
        0x0
        0x0
        0x4
        0x6
        0x8
        0xa
    .end array-data

    .line 34
    :array_ce
    .array-data 4
        0x0
        0x3e158106    # 0.146f
        0x3e4ac083    # 0.198f
        0x3e5e353f    # 0.217f
        0x3e6872b0    # 0.227f
        0x3eb2b021    # 0.349f
    .end array-data

    .line 36
    :array_de
    .array-data 4
        0x44000000    # 512.0f
        0x440c0000    # 560.0f
        0x44000000    # 512.0f
        0x442c4000    # 689.0f
    .end array-data

    :array_ea
    .array-data 4
        0x44000000    # 512.0f
        0x440ac000    # 555.0f
        0x44000000    # 512.0f
        0x44440000    # 784.0f
    .end array-data

    .line 38
    :array_f6
    .array-data 4
        0x43e18000    # 451.0f
        0x440cc000    # 563.0f
        0x440f4000    # 573.0f
        0x440cc000    # 563.0f
    .end array-data

    :array_102
    .array-data 4
        0x43dc0000    # 440.0f
        0x43fb0000    # 502.0f
        0x4411c000    # 583.0f
        0x43fb8000    # 503.0f
    .end array-data

    .line 40
    :array_10e
    .array-data 4
        -0x42a2d0e5    # -0.054f
        -0x41cccccd    # -0.175f
    .end array-data

    :array_116
    .array-data 4
        -0x420e5604    # -0.118f
        -0x414dd2f2    # -0.348f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 23
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->chooseNow(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static choose(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ILfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
    .registers 4

    .prologue
    .line 128
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModX0$1;

    invoke-direct {v0, p0, p1}, Lfr/testudo/spacecorsair/mod/ModX0$1;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-static {v0, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    .line 134
    return-void
.end method

.method private static chooseNow(I)Ljava/lang/String;
    .registers 16

    .prologue
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v14, 0x0

    .line 146
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v5, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 147
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v6

    .line 148
    if-eqz v6, :cond_21

    if-eqz v5, :cond_21

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModX0;->isDev(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v4

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eq v0, v4, :cond_23

    :cond_21
    move-object v0, v1

    .line 190
    :cond_22
    :goto_22
    return-object v0

    .line 149
    :cond_23
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModX0;->switchBlock(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Ljava/lang/String;

    move-result-object v0

    .line 150
    if-nez v0, :cond_22

    .line 151
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v7

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModX0;->form()I

    move-result v8

    .line 152
    if-ne v7, v8, :cond_38

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModX0;->label(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    .line 153
    :cond_38
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v9

    .line 154
    if-nez v9, :cond_40

    move-object v0, v1

    goto :goto_22

    .line 156
    :cond_40
    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    cmpl-float v0, v0, v14

    if-lez v0, :cond_83

    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v4, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    div-float/2addr v0, v4

    move v4, v0

    .line 157
    :goto_4c
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v0, :cond_62

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    cmpl-float v0, v0, v14

    if-lez v0, :cond_62

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    iget-object v3, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v3, v3, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float/2addr v0, v3

    move v3, v0

    .line 158
    :cond_62
    iget-object v10, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    .line 159
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v11, "dev_x0_form"

    invoke-interface {v0, v11, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_85

    .line 160
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "dev_x0_form"

    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_81} :catch_1a1

    move-object v0, v1

    .line 161
    goto :goto_22

    :cond_83
    move v4, v3

    .line 156
    goto :goto_4c

    .line 165
    :cond_85
    :try_start_85
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModX0;->stageOf(I)I

    move-result v11

    invoke-static {v0, v11}, Lfr/testudo/spacecorsair/mod/ModV38;->setStage(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)Z

    .line 166
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->applyGear()V

    .line 168
    if-eqz v10, :cond_b6

    array-length v0, v10

    if-lez v0, :cond_b6

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v0, :cond_b6

    move v0, v2

    .line 169
    :goto_9d
    iget-object v11, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v11, v11

    if-ge v0, v11, :cond_b6

    .line 170
    array-length v11, v10

    rem-int v11, v0, v11

    aget-object v11, v10, v11

    iget-object v12, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    aget-object v12, v12, v0

    .line 171
    iget v13, v11, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->nextShootAllowed:I

    iput v13, v12, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->nextShootAllowed:I

    .line 172
    iget-boolean v11, v11, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->alreadyFireForThisFinger:Z

    iput-boolean v11, v12, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->alreadyFireForThisFinger:Z

    .line 169
    add-int/lit8 v0, v0, 0x1

    goto :goto_9d

    .line 175
    :cond_b6
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->formChanged()V
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_b9} :catch_12d
    .catchall {:try_start_85 .. :try_end_b9} :catchall_179

    .line 184
    :try_start_b9
    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    cmpl-float v0, v0, v14

    if-lez v0, :cond_ca

    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    iget v6, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v4, v6

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 185
    :cond_ca
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v0, :cond_df

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget-object v4, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v4, v4, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    iget-object v6, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v6, v6, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v3, v6

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    .line 187
    :cond_df
    const-string v3, "x0form"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "form "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " -> "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " turrets "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-nez v0, :cond_1a5

    move v0, v2

    :goto_105
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Form set: "

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModX0;->label(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_12a
    .catch Ljava/lang/Throwable; {:try_start_b9 .. :try_end_12a} :catch_1a1

    move-result-object v0

    goto/16 :goto_22

    .line 176
    :catch_12d
    move-exception v0

    .line 177
    :try_start_12e
    const-string v2, "ModX0.choose"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "dev_x0_form"

    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 179
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModX0;->stageOf(I)I

    move-result v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModV38;->setStage(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)Z

    .line 180
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->applyGear()V

    .line 181
    iput-object v10, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;
    :try_end_150
    .catchall {:try_start_12e .. :try_end_150} :catchall_179

    .line 184
    :try_start_150
    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    cmpl-float v0, v0, v14

    if-lez v0, :cond_161

    iget v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    iget v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 185
    :cond_161
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v0, :cond_176

    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget-object v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v2, v2, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    iget-object v4, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v4, v4, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    :cond_176
    move-object v0, v1

    .line 182
    goto/16 :goto_22

    .line 184
    :catchall_179
    move-exception v0

    iget v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    cmpl-float v2, v2, v14

    if-lez v2, :cond_18b

    iget v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    iget v6, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v4, v6

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 185
    :cond_18b
    iget-object v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v2, :cond_1a0

    iget-object v2, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget-object v4, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v4, v4, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    iget-object v5, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v5, v5, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, v2, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    .line 186
    :cond_1a0
    throw v0

    .line 189
    :catch_1a1
    move-exception v0

    move-object v0, v1

    .line 190
    goto/16 :goto_22

    .line 187
    :cond_1a5
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v0, v0
    :try_end_1a8
    .catch Ljava/lang/Throwable; {:try_start_150 .. :try_end_1a8} :catch_1a1

    goto/16 :goto_105
.end method

.method static clamp(I)I
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 64
    if-lt p0, v0, :cond_6

    const/4 v1, 0x5

    if-le p0, v1, :cond_7

    :cond_6
    move p0, v0

    :cond_7
    return p0
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 26

    .prologue
    .line 282
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 283
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModX0;->isDev(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 314
    :cond_e
    :goto_e
    return-void

    .line 284
    :cond_f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModX0;->form()I

    move-result v14

    .line 285
    const/4 v2, 0x4

    if-lt v14, v2, :cond_e

    .line 286
    const/4 v2, 0x5

    if-ne v14, v2, :cond_a4

    const/high16 v2, 0x3f800000    # 1.0f

    move v15, v2

    .line 287
    :goto_1c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v16

    .line 288
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v2, v2, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v0, v2

    move/from16 v17, v0

    .line 289
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 290
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, p1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v20

    .line 291
    invoke-static {v14}, Lfr/testudo/spacecorsair/mod/ModX0;->parts(I)Z

    move-result v2

    if-nez v2, :cond_a9

    .line 292
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->EYES:[[F

    aget-object v21, v2, v14

    .line 293
    const v2, 0x3d3851ec    # 0.045f

    const v3, 0x3cf5c28f    # 0.03f

    mul-float v3, v3, v20

    add-float/2addr v2, v3

    mul-float v5, v17, v2

    .line 294
    const/4 v2, 0x0

    move v13, v2

    :goto_51
    const/4 v2, 0x4

    if-ge v13, v2, :cond_a9

    .line 295
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v4, v21, v13

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v4, v6

    const/high16 v6, 0x44800000    # 1024.0f

    div-float/2addr v4, v6

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v4, v6

    mul-float v4, v4, v17

    add-int/lit8 v6, v13, 0x1

    aget v6, v21, v6

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const/high16 v7, 0x44800000    # 1024.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v6, v7

    mul-float v6, v6, v17

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 296
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const v8, 0x3e99999a    # 0.3f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ecccccd    # 0.4f

    const v6, 0x3f0ccccd    # 0.55f

    const v11, 0x3ee66666    # 0.45f

    mul-float v11, v11, v20

    add-float/2addr v6, v11

    mul-float v11, v15, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 294
    add-int/lit8 v2, v13, 0x2

    move v13, v2

    goto :goto_51

    .line 286
    :cond_a4
    const/high16 v2, 0x3f000000    # 0.5f

    move v15, v2

    goto/16 :goto_1c

    :cond_a9
    move-object/from16 v2, p0

    move v3, v14

    move v4, v15

    move/from16 v5, v16

    move/from16 v6, v17

    move/from16 v7, v20

    .line 299
    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModX0;->sparks(Lfr/testudo/spacecorsair/business/player/PlayerShip;IFIFF)V

    .line 300
    if-eqz v16, :cond_e

    .line 301
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->SPINE:[[F

    aget-object v21, v2, v14

    .line 302
    const/4 v2, 0x2

    move/from16 v0, v16

    if-ne v0, v2, :cond_138

    const/4 v2, 0x4

    move v14, v2

    .line 303
    :goto_c3
    const-wide/16 v2, 0x578

    rem-long v2, v18, v2

    long-to-float v2, v2

    const/high16 v3, 0x44af0000    # 1400.0f

    div-float v16, v2, v3

    .line 304
    const/4 v2, 0x0

    move v13, v2

    :goto_ce
    if-ge v13, v14, :cond_e

    .line 305
    int-to-float v2, v13

    int-to-float v3, v14

    div-float/2addr v2, v3

    add-float v2, v2, v16

    const/high16 v3, 0x3f800000    # 1.0f

    rem-float v11, v2, v3

    .line 306
    const/4 v2, 0x0

    aget v2, v21, v2

    const/4 v3, 0x1

    aget v3, v21, v3

    const/4 v4, 0x0

    aget v4, v21, v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    .line 307
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v5, 0x0

    mul-float v2, v2, v17

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 308
    const v2, 0x3d4ccccd    # 0.05f

    mul-float v5, v17, v2

    .line 309
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v6, v5

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3e99999a    # 0.3f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ee66666    # 0.45f

    const v12, 0x3eb33333    # 0.35f

    const/high16 v18, 0x3f000000    # 0.5f

    mul-float v18, v18, v20

    add-float v12, v12, v18

    mul-float/2addr v12, v15

    const-wide v18, 0x400921fb54442d18L    # Math.PI

    float-to-double v0, v11

    move-wide/from16 v22, v0

    mul-double v18, v18, v22

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v11, v0

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_134
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_134} :catch_13b

    .line 304
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_ce

    .line 302
    :cond_138
    const/4 v2, 0x2

    move v14, v2

    goto :goto_c3

    .line 311
    :catch_13b
    move-exception v2

    goto/16 :goto_e
.end method

.method private static eyes(IFFLfr/testudo/spacecorsair/engine/Vector2;FJ)V
    .registers 30

    .prologue
    .line 265
    const/4 v2, 0x5

    move/from16 v0, p0

    if-ne v0, v2, :cond_d7

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v17, v2

    .line 266
    :goto_9
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v20

    .line 267
    if-nez v20, :cond_dd

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v18, v2

    .line 268
    :goto_13
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, p4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v21

    .line 269
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->EYES:[[F

    aget-object v22, v2, p0

    .line 270
    const v2, 0x3d3851ec    # 0.045f

    const v3, 0x3cf5c28f    # 0.03f

    mul-float v3, v3, v21

    add-float/2addr v2, v3

    mul-float v5, p2, v2

    .line 271
    const/4 v2, 0x0

    move/from16 v19, v2

    :goto_32
    const/4 v2, 0x4

    move/from16 v0, v19

    if-ge v0, v2, :cond_f2

    .line 272
    aget v2, v22, v19

    add-int/lit8 v3, v19, 0x1

    aget v3, v22, v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, p0

    invoke-static {v0, v2, v3, v4, v6}, Lfr/testudo/spacecorsair/mod/ModX0;->turned(IFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 273
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float v3, v3, p2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v4, v4, p2

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move/from16 v0, p1

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 274
    const-string v2, "fx_glow"

    move-object/from16 v0, p3

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v3, v4

    move-object/from16 v0, p3

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v4, v6

    const/4 v7, 0x0

    const v8, 0x3e99999a    # 0.3f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ecccccd    # 0.4f

    const v6, 0x3f0ccccd    # 0.55f

    const v11, 0x3ee66666    # 0.45f

    mul-float v11, v11, v21

    add-float/2addr v6, v11

    mul-float v6, v6, v17

    mul-float v11, v6, v18

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 275
    const/4 v2, 0x2

    move/from16 v0, v20

    if-ne v0, v2, :cond_d1

    const-string v6, "fx_glow"

    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float v7, v2, v3

    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float v8, v2, v3

    const v2, 0x400ccccd    # 2.2f

    mul-float v9, v5, v2

    const v2, 0x400ccccd    # 2.2f

    mul-float v10, v5, v2

    const/4 v11, 0x0

    const v12, 0x3e4ccccd    # 0.2f

    const/high16 v13, 0x3f800000    # 1.0f

    const v14, 0x3eb33333    # 0.35f

    const v2, 0x3e3851ec    # 0.18f

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, v21

    add-float/2addr v2, v3

    mul-float v2, v2, v17

    mul-float v15, v2, v18

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 271
    :cond_d1
    add-int/lit8 v2, v19, 0x2

    move/from16 v19, v2

    goto/16 :goto_32

    .line 265
    :cond_d7
    const/high16 v2, 0x3f000000    # 0.5f

    move/from16 v17, v2

    goto/16 :goto_9

    .line 267
    :cond_dd
    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x3e800000    # 0.25f

    move-wide/from16 v0, p5

    long-to-double v4, v0

    const-wide/high16 v6, 0x4074000000000000L    # 320.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    move/from16 v18, v2

    goto/16 :goto_13

    .line 277
    :cond_f2
    return-void
.end method

.method public static form()I
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 58
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 59
    if-nez v1, :cond_c

    .line 60
    :goto_7
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v0

    return v0

    .line 59
    :cond_c
    const-string v2, "dev_x0_form"

    invoke-static {v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v0

    goto :goto_7
.end method

.method static formOfStage(I)I
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 117
    const/4 v0, 0x5

    :goto_2
    if-lt v0, v1, :cond_e

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModX0;->stageOf(I)I

    move-result v2

    if-gt v2, p0, :cond_b

    .line 118
    :goto_a
    return v0

    .line 117
    :cond_b
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_e
    move v0, v1

    .line 118
    goto :goto_a
.end method

.method static isDev(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 50
    if-eqz p0, :cond_e

    :try_start_3
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModX0;->isDev(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    .line 52
    :cond_e
    :goto_e
    return v0

    .line 51
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method static isDev(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Z
    .registers 2

    .prologue
    .line 45
    if-eqz p0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static label(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 122
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->ROMAN:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->NAME:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static levelOf(I)I
    .registers 3

    .prologue
    .line 69
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->LEVEL:[I

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v1

    aget v0, v0, v1

    return v0
.end method

.method static muzzle()F
    .registers 5

    .prologue
    .line 221
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModX0;->form()I

    move-result v0

    .line 222
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModX0;->parts(I)Z

    move-result v1

    if-nez v1, :cond_f

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModX0;->NOSE:[F

    aget v0, v1, v0

    .line 224
    :goto_e
    return v0

    .line 223
    :cond_f
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModX0;->PART:[[F

    aget-object v1, v1, v0

    .line 224
    const/4 v2, 0x2

    aget v2, v1, v2

    const/4 v3, 0x3

    aget v1, v1, v3

    sget v3, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->m:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v2, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModX0;->turned(IFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    neg-float v0, v0

    goto :goto_e
.end method

.method static over(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 17

    .prologue
    .line 239
    :try_start_0
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 240
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModX0;->isDev(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModX0;->form()I

    move-result v0

    move v11, v0

    .line 241
    :goto_11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 242
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModX0;->lastMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_39

    const/4 v0, 0x0

    move v1, v0

    .line 243
    :goto_1f
    sput-wide v12, Lfr/testudo/spacecorsair/mod/ModX0;->lastMs:J

    .line 244
    sget v2, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_43

    const/4 v0, 0x1

    :goto_29
    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModX0;->step(FZF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    .line 245
    invoke-static {v11}, Lfr/testudo/spacecorsair/mod/ModX0;->parts(I)Z

    move-result v0

    if-nez v0, :cond_45

    .line 262
    :cond_35
    :goto_35
    return-void

    .line 240
    :cond_36
    const/4 v0, 0x0

    move v11, v0

    goto :goto_11

    .line 242
    :cond_39
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModX0;->lastMs:J

    sub-long v0, v12, v0

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    move v1, v0

    goto :goto_1f

    .line 244
    :cond_43
    const/4 v0, 0x0

    goto :goto_29

    .line 246
    :cond_45
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 247
    if-eqz v0, :cond_35

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_35

    .line 248
    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 249
    sget-object v14, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 250
    const v0, 0x43ffc000    # 511.5f

    const v1, 0x43ffc000    # 511.5f

    sget v2, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v11, v0, v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModX0;->turned(IFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 251
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v3

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 252
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_7f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7f} :catch_c7

    .line 254
    :try_start_7f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dev_prototype_stage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_skull"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, v14, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v1, v2

    iget v2, v14, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v2, v4

    iget v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    sget v5, Lfr/testudo/spacecorsair/mod/ModX0;->ang:F

    add-float/2addr v5, v4

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    move v4, v3

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 255
    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    move v1, v11

    move-object v4, v14

    move/from16 v5, p1

    move-wide v6, v12

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModX0;->eyes(IFFLfr/testudo/spacecorsair/engine/Vector2;FJ)V
    :try_end_c2
    .catchall {:try_start_7f .. :try_end_c2} :catchall_cd

    .line 257
    const/4 v0, 0x0

    :try_start_c3
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_c5
    .catch Ljava/lang/Throwable; {:try_start_c3 .. :try_end_c5} :catch_c7

    goto/16 :goto_35

    .line 259
    :catch_c7
    move-exception v0

    .line 260
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_35

    .line 257
    :catchall_cd
    move-exception v0

    const/4 v1, 0x0

    :try_start_cf
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 258
    throw v0
    :try_end_d2
    .catch Ljava/lang/Throwable; {:try_start_cf .. :try_end_d2} :catch_c7
.end method

.method static parts(I)Z
    .registers 3

    .prologue
    .line 200
    const/4 v0, 0x4

    if-lt p0, v0, :cond_46

    const/4 v0, 0x5

    if-gt p0, v0, :cond_46

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dev_prototype_stage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_hull"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dev_prototype_stage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_skull"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    const/4 v0, 0x1

    :goto_45
    return v0

    :cond_46
    const/4 v0, 0x0

    goto :goto_45
.end method

.method static profile(I)[F
    .registers 7

    .prologue
    const/16 v5, 0x9

    const/4 v4, 0x2

    const/4 v3, 0x0

    const v2, 0x3f666666    # 0.9f

    .line 79
    const/16 v0, 0xa

    new-array v0, v0, [F

    .line 80
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 81
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v1

    packed-switch v1, :pswitch_data_40

    .line 101
    :goto_17
    return-object v0

    .line 83
    :pswitch_18
    const/16 v1, 0x8

    const v2, 0x3f8f5c29    # 1.12f

    aput v2, v0, v1

    .line 84
    const v1, 0x3f933333    # 1.15f

    aput v1, v0, v5

    goto :goto_17

    .line 87
    :pswitch_25
    const v1, 0x3f99999a    # 1.2f

    aput v1, v0, v4

    .line 88
    const/4 v1, 0x3

    const/high16 v2, 0x3fa00000    # 1.25f

    aput v2, v0, v1

    goto :goto_17

    .line 91
    :pswitch_30
    const v1, 0x3f8ccccd    # 1.1f

    aput v1, v0, v4

    .line 92
    aput v2, v0, v3

    goto :goto_17

    .line 95
    :pswitch_38
    aput v2, v0, v3

    .line 96
    const v1, 0x3f6147ae    # 0.88f

    aput v1, v0, v5

    goto :goto_17

    .line 81
    :pswitch_data_40
    .packed-switch 0x2
        :pswitch_18
        :pswitch_25
        :pswitch_30
        :pswitch_38
    .end packed-switch
.end method

.method static profileText(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 106
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->clamp(I)I

    move-result v0

    packed-switch v0, :pswitch_data_2a

    .line 111
    const-string v0, "Base X-0 profile"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_d
    return-object v0

    .line 107
    :pswitch_e
    const-string v0, "Thrust +12%, turning +15%"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 108
    :pswitch_15
    const-string v0, "Shield capacity +20%, shield regeneration +25%"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 109
    :pswitch_1c
    const-string v0, "7 turrets, turret damage -10%, shield capacity +10%"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 110
    :pswitch_23
    const-string v0, "8 turrets, turret damage -10%, turning -12%"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 106
    :pswitch_data_2a
    .packed-switch 0x2
        :pswitch_e
        :pswitch_15
        :pswitch_1c
        :pswitch_23
    .end packed-switch
.end method

.method static sparkRate(FIF)F
    .registers 6

    .prologue
    .line 318
    const/4 v0, 0x2

    if-ne p1, v0, :cond_f

    const v0, 0x4019999a    # 2.4f

    .line 319
    :goto_6
    mul-float/2addr v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0

    .line 318
    :cond_f
    const/4 v0, 0x1

    if-ne p1, v0, :cond_16

    const v0, 0x3fb33333    # 1.4f

    goto :goto_6

    :cond_16
    const v0, 0x3f19999a    # 0.6f

    goto :goto_6
.end method

.method private static sparks(Lfr/testudo/spacecorsair/business/player/PlayerShip;IFIFF)V
    .registers 29

    .prologue
    .line 324
    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p5

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModX0;->sparkRate(FIF)F

    move-result v4

    .line 325
    float-to-int v5, v4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    float-to-int v8, v4

    int-to-float v8, v8

    sub-float/2addr v4, v8

    float-to-double v8, v4

    cmpg-double v4, v6, v8

    if-gez v4, :cond_f5

    const/4 v4, 0x1

    :goto_18
    add-int v20, v5, v4

    .line 326
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    move-result-object v4

    .line 327
    if-eqz v4, :cond_f8

    iget v5, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v5, :cond_f8

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFxData;->LIGHTS:[[F

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v4, v5, v4

    move-object/from16 v18, v4

    .line 328
    :goto_2c
    const/4 v4, 0x0

    move/from16 v19, v4

    :goto_2f
    move/from16 v0, v19

    move/from16 v1, v20

    if-ge v0, v1, :cond_187

    .line 330
    if-eqz v18, :cond_fd

    move-object/from16 v0, v18

    array-length v4, v0

    const/4 v5, 0x5

    if-lt v4, v5, :cond_fd

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x3fe3333333333333L    # 0.6

    cmpg-double v4, v4, v6

    if-gez v4, :cond_fd

    .line 331
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    move-object/from16 v0, v18

    array-length v6, v0

    div-int/lit8 v6, v6, 0x5

    int-to-double v6, v6

    mul-double/2addr v4, v6

    double-to-int v4, v4

    mul-int/lit8 v4, v4, 0x5

    .line 332
    aget v5, v18, v4

    add-int/lit8 v4, v4, 0x1

    aget v4, v18, v4

    .line 338
    :goto_5e
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    mul-float v5, v5, p4

    mul-float v4, v4, p4

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v5, v4, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 339
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v6

    .line 340
    const v6, 0x3d4ccccd    # 0.05f

    const v7, 0x3e051eb8    # 0.13f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    mul-float v6, v6, p4

    .line 341
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v6

    add-float v21, v7, v8

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v6

    add-float v22, v7, v4

    .line 342
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e8f5c29    # 0.28f

    mul-float v13, v6, v7

    .line 343
    const/4 v6, 0x1

    move v12, v6

    :goto_af
    const/4 v6, 0x4

    if-gt v12, v6, :cond_12b

    .line 344
    int-to-float v6, v12

    const/high16 v7, 0x40800000    # 4.0f

    div-float v7, v6, v7

    .line 345
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v8, v21, v8

    mul-float/2addr v8, v7

    add-float/2addr v8, v6

    const/4 v6, 0x4

    if-ge v12, v6, :cond_127

    neg-float v6, v13

    invoke-static {v6, v13}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    :goto_cb
    add-float/2addr v6, v8

    .line 346
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v9, v22, v9

    mul-float/2addr v7, v9

    add-float/2addr v8, v7

    const/4 v7, 0x4

    if-ge v12, v7, :cond_129

    neg-float v7, v13

    invoke-static {v7, v13}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    :goto_e0
    add-float/2addr v7, v8

    .line 347
    const v8, 0x3f0ccccd    # 0.55f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f19999a    # 0.6f

    const v11, 0x3f733333    # 0.95f

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    .line 343
    add-int/lit8 v8, v12, 0x1

    move v12, v8

    move v5, v7

    move v4, v6

    goto :goto_af

    .line 325
    :cond_f5
    const/4 v4, 0x0

    goto/16 :goto_18

    .line 327
    :cond_f8
    const/4 v4, 0x0

    move-object/from16 v18, v4

    goto/16 :goto_2c

    .line 334
    :cond_fd
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v4

    .line 335
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3ee147ae    # 0.44f

    mul-float/2addr v5, v4

    .line 336
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/4 v4, 0x5

    move/from16 v0, p1

    if-ne v0, v4, :cond_123

    const v4, 0x3eae147b    # 0.34f

    :goto_120
    mul-float/2addr v4, v6

    goto/16 :goto_5e

    :cond_123
    const v4, 0x3e75c28f    # 0.24f

    goto :goto_120

    .line 345
    :cond_127
    const/4 v6, 0x0

    goto :goto_cb

    .line 346
    :cond_129
    const/4 v7, 0x0

    goto :goto_e0

    .line 351
    :cond_12b
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3d4ccccd    # 0.05f

    mul-float v7, v7, p4

    const v8, 0x3d4ccccd    # 0.05f

    mul-float v8, v8, p4

    const/4 v9, 0x0

    const v10, 0x3e99999a    # 0.3f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3ecccccd    # 0.4f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 352
    if-eqz p3, :cond_181

    const-string v4, "fx_spark"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v5, v21, v5

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v7, v5, v6

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModX0;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v5, v22, v5

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v8, v5, v6

    const/high16 v9, 0x43820000    # 260.0f

    const/high16 v10, 0x41600000    # 14.0f

    const/high16 v11, 0x40800000    # 4.0f

    const v12, 0x3ecccccd    # 0.4f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f000000    # 0.5f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, v21

    move/from16 v6, v22

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 328
    :cond_181
    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v4

    goto/16 :goto_2f

    .line 354
    :cond_187
    return-void
.end method

.method static stageOf(I)I
    .registers 2

    .prologue
    .line 74
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModX0;->levelOf(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v0

    return v0
.end method

.method static step(FZF)F
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 229
    if-eqz p1, :cond_1d

    const/high16 v0, 0x43340000    # 180.0f

    :goto_5
    const/high16 v2, 0x44160000    # 600.0f

    const v3, 0x3dcccccd    # 0.1f

    invoke-static {v3, p2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, v2

    .line 230
    cmpg-float v2, p0, v0

    if-gez v2, :cond_1f

    add-float/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_1c
    return v0

    :cond_1d
    move v0, v1

    .line 229
    goto :goto_5

    .line 230
    :cond_1f
    sub-float v1, p0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_1c
.end method

.method static switchBlock(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 138
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_b

    const-string v0, "Forms are unavailable during the prologue."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 141
    :goto_a
    return-object v0

    .line 139
    :cond_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->busy()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "Wait for the doomsday to finish firing."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 140
    :cond_18
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_27

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2e

    :cond_27
    const-string v0, "Refit failed."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 141
    :cond_2e
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static turned(IFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 13

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/high16 v5, 0x44800000    # 1024.0f

    const/high16 v4, 0x3f000000    # 0.5f

    .line 210
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModX0;->PART:[[F

    aget-object v0, v0, p0

    .line 211
    aget v1, v0, v6

    sub-float v1, p1, v1

    aget v2, v0, v7

    sub-float v2, p2, v2

    invoke-virtual {p4, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    float-to-double v2, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 212
    aget v1, v0, v6

    iget v2, p4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v1, v2

    add-float/2addr v1, v4

    div-float/2addr v1, v5

    sub-float/2addr v1, v4

    aget v0, v0, v7

    iget v2, p4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v0, v2

    add-float/2addr v0, v4

    div-float/2addr v0, v5

    sub-float/2addr v0, v4

    invoke-virtual {p4, v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 213
    return-object p4
.end method

.method static useParts(Ljava/lang/String;I)Z
    .registers 3

    .prologue
    .line 205
    const-string v0, "dev_prototype"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModX0;->parts(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method
