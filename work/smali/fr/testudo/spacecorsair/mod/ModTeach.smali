.class final Lfr/testudo/spacecorsair/mod/ModTeach;
.super Ljava/lang/Object;
.source "ModTeach.java"


# static fields
.field static final PREF:Ljava/lang/String; = "teach_auto_"

.field static final SETTLE_MS:I = 0xfa0

.field private static last:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

.field private static lastSector:Ljava/lang/Object;

.field private static settle:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static due(Lfr/testudo/spacecorsair/mod/ModShips$Hull;Ljava/lang/Object;J)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 29
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTeach;->last:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-ne p0, v1, :cond_9

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTeach;->lastSector:Ljava/lang/Object;

    if-eq p1, v1, :cond_12

    .line 30
    :cond_9
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModTeach;->last:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    .line 31
    sput-object p1, Lfr/testudo/spacecorsair/mod/ModTeach;->lastSector:Ljava/lang/Object;

    .line 32
    const/16 v1, 0xfa0

    sput v1, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I

    .line 37
    :cond_11
    :goto_11
    return v0

    .line 35
    :cond_12
    sget v1, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I

    if-lez v1, :cond_11

    .line 36
    sget v1, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I

    long-to-int v2, p2

    sub-int/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I

    .line 37
    sget v1, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I

    if-gtz v1, :cond_11

    const/4 v0, 0x1

    goto :goto_11
.end method

.method static line(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 65
    const-string v0, "Automatic on this hull: %s. They work on their own in combat; the full rules are in the hull info."

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLang;->trf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static names(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 70
    if-nez p0, :cond_5

    const-string v0, ""

    .line 84
    :goto_4
    return-object v0

    .line 71
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 72
    const/4 v0, 0x0

    .line 74
    :goto_b
    const-string v2, "<b>"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 75
    if-gez v0, :cond_37

    .line 82
    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_33

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_33
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c

    .line 76
    :cond_37
    const-string v2, "</b>"

    add-int/lit8 v3, v0, 0x3

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 77
    if-ltz v2, :cond_13

    .line 78
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v3, "<[^>]*>"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x28

    if-gt v3, v4, :cond_6a

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_6a
    add-int/lit8 v0, v2, 0x4

    .line 81
    goto :goto_b

    .line 84
    :cond_6d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method static tick(Lfr/testudo/spacecorsair/mod/ModShips$Hull;J)V
    .registers 8

    .prologue
    .line 42
    if-eqz p0, :cond_6

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_7

    .line 62
    :cond_6
    :goto_6
    return-void

    .line 44
    :cond_7
    :try_start_7
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 45
    invoke-static {p0, v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModTeach;->due(Lfr/testudo/spacecorsair/mod/ModShips$Hull;Ljava/lang/Object;J)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 47
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTeach;->unlocked(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_48

    .line 48
    const/16 v0, 0xfa0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTeach;->settle:I
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_2d} :catch_2e

    goto :goto_6

    .line 59
    :catch_2e
    move-exception v0

    .line 60
    const-string v1, "teach"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "skipped "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 51
    :cond_48
    :try_start_48
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->passiveText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTeach;->names(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_6

    .line 53
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "teach_auto_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 55
    if-eqz v1, :cond_6

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_6

    .line 56
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 57
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTeach;->line(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 58
    const-string v1, "teach"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "auto abilities named: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_48 .. :try_end_a9} :catch_2e

    goto/16 :goto_6
.end method

.method static unlocked(Ljava/lang/String;I)Z
    .registers 4

    .prologue
    .line 24
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I

    move-result v0

    .line 25
    const/4 v1, -0x1

    if-eq v0, v1, :cond_d

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v0

    if-lez v0, :cond_f

    :cond_d
    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method
