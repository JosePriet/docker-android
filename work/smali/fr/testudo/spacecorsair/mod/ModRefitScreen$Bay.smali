.class final Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;
.super Landroid/view/View;
.source "ModRefitScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModRefitScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Bay"
.end annotation


# instance fields
.field final act:Landroid/app/Activity;

.field animLevel:I

.field animMs:J

.field animStage:I

.field animStart:J

.field final born:J

.field final bp:Landroid/graphics/Paint;

.field final closeBtn:Landroid/graphics/RectF;

.field crest:Landroid/graphics/Bitmap;

.field cur:Landroid/graphics/Bitmap;

.field curArt:Ljava/lang/String;

.field final dlg:Landroid/app/Dialog;

.field final dp:F

.field final edge:[[F

.field emblem:Landroid/graphics/Bitmap;

.field form:I

.field history:Z

.field final historyBtn:Landroid/graphics/RectF;

.field hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

.field lastFrame:J

.field name:Ljava/lang/String;

.field next:Landroid/graphics/Bitmap;

.field nextArt:Ljava/lang/String;

.field nextAt:I

.field nextForm:I

.field old:Landroid/graphics/Bitmap;

.field final p:Landroid/graphics/Paint;

.field final refitBtn:Landroid/graphics/RectF;

.field final resCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field rf:[Ljava/lang/String;

.field final rnd:Ljava/util/Random;

.field private rowsCache:[[F

.field private rowsFor:[Ljava/lang/String;

.field ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

.field final spark:[[F

.field stageAnim:Z

.field status:Ljava/lang/String;

.field statusUntil:J

.field final tp:Landroid/text/TextPaint;

.field final weld:[[F

.field weldN:I


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;)V
    .registers 7

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x3

    .line 90
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 58
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    .line 59
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    .line 60
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    .line 61
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->refitBtn:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    .line 76
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->historyBtn:Landroid/graphics/RectF;

    .line 81
    const/16 v0, 0x30

    filled-new-array {v0, v3}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weld:[[F

    .line 83
    filled-new-array {v2, v3}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    .line 85
    const/16 v0, 0xa0

    const/4 v1, 0x6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->spark:[[F

    .line 87
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    .line 879
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bp:Landroid/graphics/Paint;

    .line 880
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->resCache:Ljava/util/HashMap;

    .line 91
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->act:Landroid/app/Activity;

    .line 92
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dlg:Landroid/app/Dialog;

    .line 93
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    .line 94
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 95
    const v0, -0xfaf4ea

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->setBackgroundColor(I)V

    .line 96
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->reload()V

    .line 97
    return-void
.end method

.method static compact(J)Ljava/lang/String;
    .registers 14

    .prologue
    const/4 v10, 0x1

    const-wide v8, 0x408f400000000000L    # 1000.0

    const/4 v1, 0x0

    .line 937
    const/4 v0, 0x5

    new-array v4, v0, [Ljava/lang/String;

    const-string v0, ""

    aput-object v0, v4, v1

    const-string v0, "K"

    aput-object v0, v4, v10

    const/4 v0, 0x2

    const-string v2, "M"

    aput-object v2, v4, v0

    const/4 v0, 0x3

    const-string v2, "B"

    aput-object v2, v4, v0

    const/4 v0, 0x4

    const-string v2, "T"

    aput-object v2, v4, v0

    .line 938
    long-to-double v2, p0

    move v0, v1

    .line 940
    :goto_23
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double v5, v6, v8

    if-ltz v5, :cond_34

    array-length v5, v4

    add-int/lit8 v5, v5, -0x1

    if-ge v0, v5, :cond_34

    div-double/2addr v2, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 941
    :cond_34
    if-nez v0, :cond_3b

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 942
    :goto_3a
    return-object v0

    :cond_3b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    cmpg-double v6, v6, v8

    if-gez v6, :cond_71

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%.1f"

    new-array v8, v10, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v8, v1

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".0"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_62
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v0, v4, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    :cond_71
    double-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_62
.end method

.method static grow(Landroid/graphics/RectF;F)Landroid/graphics/RectF;
    .registers 8

    .prologue
    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 449
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    sub-float v1, p1, v2

    mul-float/2addr v0, v1

    div-float/2addr v0, v3

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float v2, p1, v2

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    .line 450
    new-instance v2, Landroid/graphics/RectF;

    iget v3, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v0

    iget v4, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v1

    iget v5, p0, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v5

    iget v5, p0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v5

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method


# virtual methods
.method accent()I
    .registers 8

    .prologue
    const/high16 v6, 0x437f0000    # 255.0f

    .line 485
    :try_start_2
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Ljava/lang/String;

    move-result-object v1

    .line 486
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_c
    if-ge v0, v3, :cond_2d

    aget-object v4, v2, v0

    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    mul-float/2addr v0, v6

    float-to-int v0, v0

    iget v1, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    mul-float/2addr v1, v6

    float-to-int v1, v1

    iget v2, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    mul-float/2addr v2, v6

    float-to-int v2, v2

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_27} :catch_2c

    move-result v0

    .line 488
    :goto_28
    return v0

    .line 486
    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 487
    :catch_2c
    move-exception v0

    .line 488
    :cond_2d
    const v0, -0x952f01

    goto :goto_28
.end method

.method animating()Z
    .registers 5

    .prologue
    .line 172
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStart:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animMs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    const/4 v0, 0x1

    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 4

    .prologue
    .line 139
    if-nez p1, :cond_4

    const/4 v0, 0x0

    :goto_3
    return-object v0

    :cond_4
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x200

    invoke-static {v0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3
.end method

.method button(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;II)V
    .registers 10

    .prologue
    .line 995
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v1

    .line 996
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 997
    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v0

    iget v3, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget v2, p2, Landroid/graphics/RectF;->right:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget v2, p2, Landroid/graphics/RectF;->right:F

    sub-float v0, v2, v0

    iget v2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 998
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 999
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1000
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v1, 0x41400000    # 12.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1001
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1002
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1003
    return-void
.end method

.method card(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;I)F
    .registers 16

    .prologue
    const/high16 v10, 0x40a00000    # 5.0f

    const/high16 v9, 0x40c00000    # 6.0f

    .line 493
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v6, v0, v1

    const/high16 v0, 0x41900000    # 18.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v7, v0, v1

    .line 494
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 495
    iget v0, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v6

    iget v1, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget v0, p2, Landroid/graphics/RectF;->right:F

    iget v1, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget v0, p2, Landroid/graphics/RectF;->right:F

    iget v1, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget v1, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget v1, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v6

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 496
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 497
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0x1ff4e5d2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 498
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 499
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 500
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 501
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0xefdcc6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float v4, v0, v7

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 503
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0x146ad0ff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 504
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 505
    iget v0, p2, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x428c0000    # 70.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    sub-float v1, v0, v1

    :goto_87
    iget v0, p2, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v1, v0

    if-gez v0, :cond_a0

    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float v2, v0, v7

    add-float v3, v1, v7

    iget v4, p2, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v9

    add-float/2addr v1, v0

    goto :goto_87

    .line 506
    :cond_a0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 507
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 508
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 509
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0xdbc7b1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 511
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 512
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 513
    iget v0, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v6

    const/high16 v1, 0x40000000    # 2.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v0

    iget v0, p2, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v10

    add-float/2addr v2, v0

    iget v0, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v6

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v9

    add-float/2addr v3, v0

    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v7

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v10

    sub-float v4, v0, v4

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 514
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v1, 0x41180000    # 9.5f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 515
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 516
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    sub-float/2addr v1, v6

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p3, v0, v1, v2}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v6

    const/high16 v2, 0x41300000    # 11.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v7

    const/high16 v3, 0x40b00000    # 5.5f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 517
    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v7

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v9

    add-float/2addr v0, v1

    return v0
.end method

.method coreIcon(Landroid/graphics/Canvas;FFFI)V
    .registers 10

    .prologue
    const v3, 0x3e19999a    # 0.15f

    .line 866
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr v1, p5

    const/high16 v2, 0x50000000

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 867
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 868
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 869
    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, p4

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 870
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 871
    mul-float v0, p4, v3

    sub-float v0, p2, v0

    mul-float v1, p4, v3

    sub-float v1, p3, v1

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, p4

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 872
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 873
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 874
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 875
    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr v0, p4

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 876
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 877
    return-void
.end method

.method drawArms(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 17

    .prologue
    .line 347
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 348
    const/4 v0, -0x1

    move v8, v0

    :goto_9
    const/4 v0, 0x1

    if-gt v8, v0, :cond_117

    .line 349
    const/4 v0, 0x0

    move v7, v0

    :goto_e
    const/4 v0, 0x3

    if-ge v7, v0, :cond_112

    .line 350
    iget v0, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v3, 0x3e800000    # 0.25f

    int-to-float v4, v7

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    add-float v9, v0, v1

    .line 351
    if-gez v8, :cond_f0

    iget v0, p2, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    move v6, v0

    .line 352
    :goto_2c
    if-gez v8, :cond_fb

    iget v0, p3, Landroid/graphics/RectF;->left:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v2, v2, v7

    const/4 v3, 0x0

    aget v2, v2, v3

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 353
    :goto_43
    sub-float/2addr v0, v6

    mul-float v0, v0, p4

    add-float v10, v6, v0

    .line 354
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0xe4d5c4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    const/high16 v0, 0x40e00000    # 7.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v11, v0, v1

    .line 356
    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v11, v0

    sub-float v2, v9, v0

    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v11, v0

    add-float v4, v9, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 357
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0xc5af98

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 358
    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v11, v0

    sub-float v2, v9, v0

    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v11, v0

    sub-float v0, v9, v0

    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 360
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0xd5c3ae

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 361
    const/high16 v0, 0x40c00000    # 6.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v1

    sub-float v1, v10, v0

    const/high16 v0, 0x41100000    # 9.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v2

    sub-float v2, v9, v0

    const/high16 v0, 0x40c00000    # 6.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v3

    add-float v3, v10, v0

    const/high16 v0, 0x41100000    # 9.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v4

    add-float v4, v9, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 362
    const v0, 0x3f733333    # 0.95f

    cmpl-float v0, p4, v0

    if-lez v0, :cond_eb

    .line 363
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v1, -0x1960

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 364
    mul-int/lit8 v0, v8, -0x7

    int-to-float v0, v0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v1

    add-float/2addr v0, v10

    const/high16 v1, 0x40200000    # 2.5f

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 349
    :cond_eb
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto/16 :goto_e

    .line 351
    :cond_f0
    iget v0, p2, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    move v6, v0

    goto/16 :goto_2c

    .line 352
    :cond_fb
    iget v0, p3, Landroid/graphics/RectF;->left:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v2, v2, v7

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    goto/16 :goto_43

    .line 348
    :cond_112
    add-int/lit8 v0, v8, 0x2

    move v8, v0

    goto/16 :goto_9

    .line 368
    :cond_117
    return-void
.end method

.method drawBay(Landroid/graphics/Canvas;Landroid/graphics/RectF;JF)V
    .registers 23

    .prologue
    .line 242
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 243
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 244
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 245
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, 0x1a6ad0ff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    const/high16 v4, 0x42000000    # 32.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v10, v4, v5

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v4, p3, v4

    long-to-float v4, v4

    const/high16 v5, 0x42200000    # 40.0f

    div-float/2addr v4, v5

    rem-float v11, v4, v10

    .line 247
    move-object/from16 v0, p2

    iget v5, v0, Landroid/graphics/RectF;->left:F

    :goto_3c
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v4, v5, v4

    if-gez v4, :cond_58

    move-object/from16 v0, p2

    iget v6, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p2

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v5, v10

    goto :goto_3c

    .line 248
    :cond_58
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v10

    add-float v6, v4, v11

    :goto_5f
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v4, v6, v4

    if-gez v4, :cond_7b

    move-object/from16 v0, p2

    iget v5, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p2

    iget v7, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v8, v6

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v6, v10

    goto :goto_5f

    .line 249
    :cond_7b
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 250
    move-object/from16 v0, p0

    iget-object v11, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RadialGradient;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v8

    const v9, 0x3f0ccccd    # 0.55f

    mul-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3a2a6a9a

    const v9, 0x50b16

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 251
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 252
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 254
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 255
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 256
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, -0x7f952f01

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v10, v4, v5

    const/high16 v4, 0x41e00000    # 28.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v11, v4, v5

    .line 258
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v10

    add-float v7, v4, v11

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v7, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v10

    add-float v8, v4, v11

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 259
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v10

    sub-float v7, v4, v11

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v7, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v10

    add-float v8, v4, v11

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 260
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v10

    add-float v7, v4, v11

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v7, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v10

    sub-float v8, v4, v11

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 261
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v10

    sub-float v7, v4, v11

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float v7, v4, v10

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v10

    sub-float v8, v4, v11

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 262
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 264
    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v6, p3, v6

    long-to-double v6, v6

    const-wide v8, 0x409c200000000000L    # 1800.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float v11, v4, v5

    .line 265
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->crest:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_28e

    .line 266
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v5

    .line 267
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    float-to-int v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 268
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->crest:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    new-instance v7, Landroid/graphics/RectF;

    move-object/from16 v0, p2

    iget v8, v0, Landroid/graphics/RectF;->left:F

    const/high16 v9, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    move-object/from16 v0, p2

    iget v9, v0, Landroid/graphics/RectF;->top:F

    const/high16 v10, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v10, v12

    add-float/2addr v9, v10

    move-object/from16 v0, p2

    iget v10, v0, Landroid/graphics/RectF;->left:F

    const/high16 v12, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v12, v13

    add-float/2addr v10, v12

    add-float/2addr v10, v4

    move-object/from16 v0, p2

    iget v12, v0, Landroid/graphics/RectF;->top:F

    const/high16 v13, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    add-float/2addr v4, v12

    invoke-direct {v7, v8, v9, v10, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v7, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 269
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 271
    :cond_28e
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3ae

    .line 272
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3f47ae14    # 0.78f

    mul-float v12, v4, v5

    .line 273
    new-instance v13, Landroid/graphics/RectF;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v12, v5

    sub-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v12, v6

    sub-float/2addr v5, v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v12, v7

    add-float/2addr v6, v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v12, v8

    add-float/2addr v7, v8

    invoke-direct {v13, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 274
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 275
    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v4, p3, v4

    long-to-float v4, v4

    const/high16 v5, 0x43c80000    # 400.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x43b40000    # 360.0f

    rem-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 276
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 277
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 278
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, 0x306ad0ff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 279
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const v6, 0x3f0f5c29    # 0.56f

    mul-float/2addr v6, v12

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 280
    const/4 v4, 0x0

    move v10, v4

    :goto_323
    const/16 v4, 0x18

    if-ge v10, v4, :cond_37d

    .line 281
    int-to-double v4, v10

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4028000000000000L    # 12.0

    div-double v8, v4, v6

    .line 282
    const v4, 0x3f0f5c29    # 0.56f

    mul-float v6, v12, v4

    rem-int/lit8 v4, v10, 0x3

    if-nez v4, :cond_379

    const v4, 0x3f19999a    # 0.6f

    :goto_33e
    mul-float/2addr v4, v12

    .line 283
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v7, v14

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v6, v14

    add-float/2addr v6, v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v14, v4

    add-float/2addr v7, v14

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v4, v8

    add-float v8, v14, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 280
    add-int/lit8 v4, v10, 0x1

    move v10, v4

    goto :goto_323

    .line 282
    :cond_379
    const v4, 0x3f147ae1    # 0.58f

    goto :goto_33e

    .line 285
    :cond_37d
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 286
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 287
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x42080000    # 34.0f

    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 288
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v13, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 289
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 291
    :cond_3ae
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    if-nez v4, :cond_3b5

    .line 344
    :cond_3b4
    :goto_3b4
    return-void

    .line 292
    :cond_3b5
    invoke-virtual/range {p0 .. p4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hexPad(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V

    .line 294
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animating()Z

    move-result v4

    if-eqz v4, :cond_4ff

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStart:J

    sub-long v4, p3, v4

    long-to-float v4, v4

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animMs:J

    long-to-float v5, v6

    div-float/2addr v4, v5

    move v10, v4

    .line 295
    :goto_3cc
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v5, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    const v6, 0x3f5c28f6    # 0.86f

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 296
    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v6, p3, v6

    long-to-double v6, v6

    const-wide v8, 0x408c200000000000L    # 900.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    .line 297
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v4, v7

    .line 298
    new-instance v11, Landroid/graphics/RectF;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v6, v8

    sub-float/2addr v7, v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v4, v9

    sub-float/2addr v8, v9

    add-float/2addr v8, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v6, v12

    add-float/2addr v6, v9

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v4, v12

    add-float/2addr v4, v9

    add-float/2addr v4, v5

    invoke-direct {v11, v7, v8, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 301
    const/4 v4, 0x0

    cmpg-float v4, v10, v4

    if-gez v4, :cond_504

    const/4 v4, 0x0

    .line 302
    :goto_451
    mul-float v5, v4, v4

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v4, v7

    sub-float v4, v6, v4

    mul-float/2addr v4, v5

    .line 303
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2, v11, v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawArms(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 306
    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v6, p3, v6

    long-to-double v6, v6

    const-wide v8, 0x4082c00000000000L    # 600.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 307
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const v5, 0x3f847ae1    # 1.035f

    invoke-static {v11, v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->grow(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v7

    const v8, -0x952f01

    const/high16 v5, 0x42200000    # 40.0f

    const/high16 v9, 0x41f00000    # 30.0f

    mul-float/2addr v4, v9

    add-float/2addr v4, v5

    float-to-int v9, v4

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v9}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 309
    const/4 v4, 0x0

    cmpl-float v4, v10, v4

    if-ltz v4, :cond_52b

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v4, :cond_52b

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_52b

    .line 310
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v11, v2, v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawStageMorph(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 320
    :goto_4b2
    const/4 v4, 0x0

    cmpl-float v4, v10, v4

    if-ltz v4, :cond_566

    const v4, 0x3f59999a    # 0.85f

    cmpg-float v4, v10, v4

    if-gez v4, :cond_566

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    if-lez v4, :cond_566

    .line 321
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v4, :cond_563

    const/4 v4, 0x6

    .line 322
    :goto_4cb
    const/4 v5, 0x0

    :goto_4cc
    if-ge v5, v4, :cond_566

    .line 323
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weld:[[F

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    invoke-virtual {v7, v8}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    aget-object v6, v6, v7

    .line 324
    iget v7, v11, Landroid/graphics/RectF;->left:F

    const/4 v8, 0x0

    aget v8, v6, v8

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v9

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    iget v8, v11, Landroid/graphics/RectF;->top:F

    const/4 v9, 0x1

    aget v6, v6, v9

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v9

    mul-float/2addr v6, v9

    add-float/2addr v6, v8

    const/4 v8, 0x3

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v6, v8}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emit(FFI)V

    .line 322
    add-int/lit8 v5, v5, 0x1

    goto :goto_4cc

    .line 294
    :cond_4ff
    const/high16 v4, -0x40800000    # -1.0f

    move v10, v4

    goto/16 :goto_3cc

    .line 301
    :cond_504
    const v4, 0x3e19999a    # 0.15f

    cmpg-float v4, v10, v4

    if-gez v4, :cond_512

    const v4, 0x3e19999a    # 0.15f

    div-float v4, v10, v4

    goto/16 :goto_451

    :cond_512
    const v4, 0x3f6147ae    # 0.88f

    cmpl-float v4, v10, v4

    if-lez v4, :cond_527

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v10

    const v6, 0x3df5c28f    # 0.12f

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto/16 :goto_451

    :cond_527
    const/high16 v4, 0x3f800000    # 1.0f

    goto/16 :goto_451

    .line 312
    :cond_52b
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 313
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 314
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v11, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 315
    const/4 v4, 0x0

    cmpl-float v4, v10, v4

    if-ltz v4, :cond_558

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v11, v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawLevelPulse(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    goto/16 :goto_4b2

    .line 316
    :cond_558
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p3

    invoke-virtual {v0, v1, v11, v2, v3}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawIdleScan(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V

    goto/16 :goto_4b2

    .line 321
    :cond_563
    const/4 v4, 0x4

    goto/16 :goto_4cb

    .line 327
    :cond_566
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawSparks(Landroid/graphics/Canvas;F)V

    .line 330
    const/4 v4, 0x0

    cmpl-float v4, v10, v4

    if-ltz v4, :cond_3b4

    .line 331
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v4, :cond_642

    const v4, 0x3f3851ec    # 0.72f

    sub-float v4, v10, v4

    const v5, 0x3e8f5c29    # 0.28f

    div-float/2addr v4, v5

    .line 332
    :goto_583
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_3b4

    .line 333
    const v5, 0x3e4ccccd    # 0.2f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_64d

    const v5, 0x3e4ccccd    # 0.2f

    div-float/2addr v4, v5

    .line 334
    :goto_593
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v5, :cond_662

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NEW FORM: STAGE "

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->ROMAN:[Ljava/lang/String;

    const/4 v7, 0x5

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStage:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 335
    :goto_5bd
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v6, :cond_67f

    const/high16 v6, 0x41d00000    # 26.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v8

    :goto_5ce
    invoke-virtual {v7, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 336
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v6, :cond_688

    const v6, -0x1747b6

    :goto_5de
    invoke-virtual {v7, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 337
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v7, 0x437f0000    # 255.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v7

    float-to-int v4, v4

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 338
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v4, :cond_68d

    const/16 v4, -0x65d6

    :goto_60c
    invoke-virtual {v6, v7, v8, v9, v4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 339
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 340
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    sub-float v4, v6, v4

    move-object/from16 v0, p2

    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x42100000    # 36.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 341
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    goto/16 :goto_3b4

    .line 331
    :cond_642
    const v4, 0x3ee66666    # 0.45f

    sub-float v4, v10, v4

    const v5, 0x3f0ccccd    # 0.55f

    div-float/2addr v4, v5

    goto/16 :goto_583

    .line 333
    :cond_64d
    const v5, 0x3f4ccccd    # 0.8f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_65e

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v4, v5, v4

    const v5, 0x3e4ccccd    # 0.2f

    div-float/2addr v4, v5

    goto/16 :goto_593

    :cond_65e
    const/high16 v4, 0x3f800000    # 1.0f

    goto/16 :goto_593

    .line 334
    :cond_662
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "REFIT LEVEL "

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animLevel:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_5bd

    .line 335
    :cond_67f
    const/high16 v6, 0x41a00000    # 20.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v8

    goto/16 :goto_5ce

    .line 336
    :cond_688
    const v6, -0x952f01

    goto/16 :goto_5de

    .line 338
    :cond_68d
    const v4, -0xd56501

    goto/16 :goto_60c
.end method

.method drawHistory(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 20

    .prologue
    .line 719
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-nez v1, :cond_7

    .line 750
    :goto_6
    return-void

    .line 720
    :cond_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v11

    .line 721
    new-instance v12, Landroid/graphics/RectF;

    move-object/from16 v0, p2

    iget v1, v0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    move-object/from16 v0, p2

    iget v2, v0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    move-object/from16 v0, p2

    iget v3, v0, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-direct {v12, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 722
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 723
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v2, -0xdfaf4ea

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 724
    const/high16 v1, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 725
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 726
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v2, 0x3f99999a    # 1.2f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 727
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v2, -0x952f01

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 728
    const/high16 v1, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 729
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 730
    iget v1, v12, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float v4, v1, v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float v13, v1, v2

    iget v1, v12, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x41d00000    # 26.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float v5, v1, v2

    .line 731
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "STAGE HISTORY"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    if-eqz v1, :cond_194

    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    :goto_ee
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xb

    const v7, -0x1747b6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 732
    const/high16 v1, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float v3, v5, v1

    .line 733
    const/4 v2, -0x1

    .line 734
    move-object/from16 v0, p0

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    add-int/lit8 v1, v1, -0x1

    :goto_112
    if-ltz v1, :cond_24c

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-lez v5, :cond_24c

    if-eqz v1, :cond_128

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v5, v1}, Lfr/testudo/spacecorsair/mod/ModV35;->form(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v1, :cond_198

    .line 735
    :cond_128
    :goto_128
    const/4 v2, 0x3

    new-array v14, v2, [I

    const/4 v2, 0x0

    aput v1, v14, v2

    const/4 v1, 0x1

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    aput v2, v14, v1

    const/4 v2, 0x2

    move-object/from16 v0, p0

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextForm:I

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-le v1, v5, :cond_19c

    move-object/from16 v0, p0

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextForm:I

    :goto_144
    aput v1, v14, v2

    .line 736
    const/4 v1, 0x3

    new-array v15, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "earlier"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v1

    const/4 v1, 0x1

    const-string v2, "now"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v1

    const/4 v1, 0x2

    const-string v2, "next"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v1

    .line 737
    const/4 v1, 0x3

    new-array v0, v1, [I

    move-object/from16 v16, v0

    fill-array-data v16, :array_250

    .line 738
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 739
    iget v1, v12, Landroid/graphics/RectF;->left:F

    iget v2, v12, Landroid/graphics/RectF;->top:F

    iget v5, v12, Landroid/graphics/RectF;->right:F

    iget v6, v12, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x41c00000    # 24.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 740
    const/4 v1, 0x0

    move v10, v1

    move v2, v3

    :goto_187
    const/4 v1, 0x3

    if-ge v10, v1, :cond_227

    .line 741
    aget v1, v14, v10

    if-gez v1, :cond_19e

    move v1, v2

    .line 740
    :goto_18f
    add-int/lit8 v3, v10, 0x1

    move v10, v3

    move v2, v1

    goto :goto_187

    .line 731
    :cond_194
    const-string v1, ""

    goto/16 :goto_ee

    .line 734
    :cond_198
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_112

    .line 735
    :cond_19c
    const/4 v1, -0x1

    goto :goto_144

    .line 742
    :cond_19e
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    aget v3, v14, v10

    invoke-static {v1, v3, v11}, Lfr/testudo/spacecorsair/mod/ModStageLore;->line(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v1

    .line 743
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_249

    const-string v1, "No record for this form yet."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v9, v1

    .line 744
    :goto_1b7
    const/high16 v1, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v3

    add-float v5, v2, v1

    .line 745
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Form"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->ROMAN:[Ljava/lang/String;

    aget v3, v14, v10

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v15, v10

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v1, 0x1

    if-ne v10, v1, :cond_224

    const v7, -0x1747b6

    :goto_1fd
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 746
    const/high16 v1, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    const/16 v7, 0xa

    aget v8, v16, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v9

    move v6, v13

    invoke-virtual/range {v1 .. v8}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    goto/16 :goto_18f

    .line 745
    :cond_224
    aget v7, v16, v10

    goto :goto_1fd

    .line 748
    :cond_227
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 749
    const-string v1, "Tap to close"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v1, v12, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v5

    sub-float v5, v1, v2

    const/16 v6, 0x8

    const v7, -0x807160

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto/16 :goto_6

    :cond_249
    move-object v9, v1

    goto/16 :goto_1b7

    :cond_24c
    move v1, v2

    goto/16 :goto_128

    .line 737
    nop

    :array_250
    .array-data 4
        -0x807160
        -0x1
        -0x952f01
    .end array-data
.end method

.method drawIdleScan(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V
    .registers 16

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/4 v1, 0x0

    .line 371
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v2, p3, v2

    const-wide/16 v4, 0xfa0

    rem-long/2addr v2, v4

    long-to-float v0, v2

    const/high16 v2, 0x457a0000    # 4000.0f

    div-float/2addr v0, v2

    .line 372
    iget v2, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v0, v3

    add-float v4, v2, v0

    .line 373
    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v9

    sub-float v2, v4, v2

    const v5, 0x6ad0ff

    const v6, 0x406ad0ff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 374
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v9

    sub-float v2, v4, v0

    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 375
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 376
    return-void
.end method

.method drawInfo(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V
    .registers 42

    .prologue
    .line 521
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 522
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, -0x33f5e9da    # -3.619855E7f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 523
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 525
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 526
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 527
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, 0xe6ad0ff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 528
    const/high16 v4, 0x41b00000    # 22.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v6, v4, v5

    .line 529
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    :goto_45
    move-object/from16 v0, p2

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v6

    cmpg-float v5, v4, v5

    if-gez v5, :cond_84

    .line 530
    move-object/from16 v0, p2

    iget v5, v0, Landroid/graphics/RectF;->top:F

    sub-float v5, v4, v5

    const v7, 0x3f5db22d    # 0.866f

    mul-float/2addr v7, v6

    div-float/2addr v5, v7

    float-to-int v5, v5

    .line 531
    move-object/from16 v0, p2

    iget v7, v0, Landroid/graphics/RectF;->left:F

    rem-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    mul-float/2addr v5, v6

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v5, v8

    add-float/2addr v5, v7

    :goto_66
    move-object/from16 v0, p2

    iget v7, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v7, v6

    cmpg-float v7, v5, v7

    if-gez v7, :cond_7e

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v6

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v5, v6

    goto :goto_66

    .line 529
    :cond_7e
    const v5, 0x3f5db22d    # 0.866f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    goto :goto_45

    .line 533
    :cond_84
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 534
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, -0xdbc7b1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 535
    move-object/from16 v0, p2

    iget v5, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p2

    iget v6, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v4

    move-object/from16 v0, p2

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 536
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    if-nez v4, :cond_bf

    .line 715
    :goto_be
    return-void

    .line 537
    :cond_bf
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->accent()I

    move-result v16

    .line 538
    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v35, v4, v5

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float v21, v4, v35

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, v35

    sub-float v23, v4, v5

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float v4, v4, v35

    .line 539
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->num(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->num(Ljava/lang/String;)I

    move-result v12

    .line 540
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_305

    const/16 v18, 0x1

    .line 543
    :goto_106
    new-instance v13, Landroid/graphics/RectF;

    add-float v5, v21, v23

    const/high16 v6, 0x42380000    # 46.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    move/from16 v0, v21

    invoke-direct {v13, v0, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 544
    move-object/from16 v0, p0

    iget-object v14, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v5, v13, Landroid/graphics/RectF;->left:F

    const/4 v6, 0x0

    iget v7, v13, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x0

    const v9, 0xffffff

    and-int v9, v9, v16

    const/high16 v10, 0x50000000

    or-int/2addr v9, v10

    const v10, 0x100b1a2e

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 545
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 546
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 547
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move/from16 v0, v16

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    iget v5, v13, Landroid/graphics/RectF;->left:F

    iget v6, v13, Landroid/graphics/RectF;->top:F

    iget v4, v13, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v4

    iget v8, v13, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 549
    iget v4, v13, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float v7, v4, v5

    .line 550
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1b1

    .line 551
    const/high16 v4, 0x42180000    # 38.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    .line 552
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    new-instance v8, Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v4, v10

    sub-float/2addr v9, v10

    add-float v10, v7, v4

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    const/high16 v14, 0x40000000    # 2.0f

    div-float v14, v4, v14

    add-float/2addr v11, v14

    invoke-direct {v8, v7, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 553
    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    add-float/2addr v7, v4

    .line 555
    :cond_1b1
    const-string v4, "RETROFIT BAY"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget v4, v13, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float v8, v4, v5

    const/16 v9, 0x9

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v10, v16

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 556
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    if-nez v4, :cond_309

    const-string v6, ""

    :goto_1d5
    iget v4, v13, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42140000    # 37.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float v8, v4, v5

    const/16 v9, 0x11

    const/4 v10, -0x1

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 557
    iget v4, v13, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float v11, v4, v5

    .line 560
    const-string v4, "PROGRESS TO ELITE"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v4, 0x41100000    # 9.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float v8, v11, v4

    const/16 v9, 0x9

    const v10, -0x807160

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v21

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 561
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v0, v17

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 562
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 563
    add-float v5, v21, v23

    const/high16 v6, 0x42680000    # 58.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    sub-float/2addr v5, v6

    const/high16 v6, 0x41100000    # 9.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v11

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 564
    const/high16 v4, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float v13, v11, v4

    .line 565
    const/high16 v4, 0x42500000    # 52.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v14, v4, v5

    sub-float v4, v23, v14

    const/high16 v5, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v15, v5, v6

    .line 566
    const/high16 v5, 0x41200000    # 10.0f

    div-float v19, v4, v5

    .line 567
    const/4 v4, 0x0

    move v6, v4

    :goto_288
    const/16 v4, 0xa

    if-ge v6, v4, :cond_32f

    .line 568
    int-to-float v4, v6

    mul-float v4, v4, v19

    add-float v4, v4, v21

    .line 569
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 570
    invoke-virtual {v7, v4, v13}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v5, v4, v19

    const/high16 v8, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    sub-float/2addr v5, v8

    invoke-virtual {v7, v5, v13}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v5, v4, v19

    const/high16 v8, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v15, v8

    add-float/2addr v8, v13

    invoke-virtual {v7, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v5, v4, v19

    const/high16 v8, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    sub-float/2addr v5, v8

    add-float v8, v13, v15

    invoke-virtual {v7, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 571
    add-float v5, v13, v15

    invoke-virtual {v7, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v5, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v15, v5

    add-float/2addr v5, v13

    invoke-virtual {v7, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    .line 572
    move/from16 v0, v17

    if-ge v6, v0, :cond_313

    const/4 v4, 0x1

    move v5, v4

    :goto_2e5
    move/from16 v0, v17

    if-ne v6, v0, :cond_316

    if-nez v18, :cond_316

    const/4 v4, 0x1

    .line 573
    :goto_2ec
    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-eqz v5, :cond_318

    const v4, -0x1747b6

    :goto_2f5
    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 574
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 567
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_288

    .line 540
    :cond_305
    const/16 v18, 0x0

    goto/16 :goto_106

    .line 556
    :cond_309
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_1d5

    .line 572
    :cond_313
    const/4 v4, 0x0

    move v5, v4

    goto :goto_2e5

    :cond_316
    const/4 v4, 0x0

    goto :goto_2ec

    .line 573
    :cond_318
    if-eqz v4, :cond_32b

    const-wide/16 v4, 0x1c2

    div-long v4, p3, v4

    const-wide/16 v10, 0x1

    and-long/2addr v4, v10

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    if-nez v4, :cond_32b

    const v4, -0x5f952f01

    goto :goto_2f5

    :cond_32b
    const v4, -0xe4d5c4

    goto :goto_2f5

    .line 576
    :cond_32f
    if-lez v17, :cond_3a0

    .line 577
    move/from16 v0, v17

    int-to-float v4, v0

    mul-float v4, v4, v19

    add-float v20, v21, v4

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v4, p3, v4

    const-wide/16 v6, 0x898

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const v5, 0x45098000    # 2200.0f

    div-float/2addr v4, v5

    .line 578
    sub-float v5, v20, v21

    mul-float/2addr v4, v5

    add-float v7, v21, v4

    .line 579
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 580
    add-float v4, v13, v15

    move-object/from16 v0, p1

    move/from16 v1, v21

    move/from16 v2, v20

    invoke-virtual {v0, v1, v13, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 581
    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v22, v0

    new-instance v4, Landroid/graphics/LinearGradient;

    const/high16 v5, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    sub-float v5, v7, v5

    const/4 v6, 0x0

    const/high16 v8, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    const/4 v8, 0x0

    const/4 v9, 0x3

    new-array v9, v9, [I

    fill-array-data v9, :array_dd4

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 582
    add-float v8, v13, v15

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v5, v21

    move v6, v13

    move/from16 v7, v20

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 583
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 584
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 586
    :cond_3a0
    const/4 v4, 0x1

    move v10, v4

    :goto_3a2
    const/4 v4, 0x5

    if-gt v10, v4, :cond_483

    .line 587
    mul-int/lit8 v4, v10, 0x2

    int-to-float v4, v4

    mul-float v4, v4, v19

    add-float v4, v4, v21

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v19, v5

    sub-float v11, v4, v5

    add-float v4, v13, v15

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float v20, v4, v5

    .line 588
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 589
    const/high16 v4, 0x42340000    # 45.0f

    move-object/from16 v0, p1

    move/from16 v1, v20

    invoke-virtual {v0, v4, v11, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 590
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-gt v10, v12, :cond_46d

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    :goto_3d1
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 591
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 592
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-gt v10, v12, :cond_471

    const v4, -0x1747b6

    :goto_3eb
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 593
    const/high16 v4, 0x40e00000    # 7.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float v5, v11, v4

    const/high16 v4, 0x40e00000    # 7.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v6

    sub-float v6, v20, v4

    const/high16 v4, 0x40e00000    # 7.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v7

    add-float v7, v11, v4

    const/high16 v4, 0x40e00000    # 7.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v8

    add-float v8, v20, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 594
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 595
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 596
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 597
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    if-gt v10, v12, :cond_47f

    const v4, -0xfaf4ea

    :goto_43e
    invoke-virtual {v5, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 598
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->ROMAN:[Ljava/lang/String;

    aget-object v4, v4, v10

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->ROMAN:[Ljava/lang/String;

    aget-object v6, v6, v10

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float v5, v11, v5

    const/high16 v6, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float v6, v6, v20

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 586
    add-int/lit8 v4, v10, 0x1

    move v10, v4

    goto/16 :goto_3a2

    .line 590
    :cond_46d
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    goto/16 :goto_3d1

    .line 592
    :cond_471
    add-int/lit8 v4, v12, 0x1

    if-ne v10, v4, :cond_47a

    const v4, -0x952f01

    goto/16 :goto_3eb

    :cond_47a
    const v4, -0xdbc7b1

    goto/16 :goto_3eb

    .line 597
    :cond_47f
    const v4, -0x4f3b26

    goto :goto_43e

    .line 600
    :cond_483
    new-instance v5, Landroid/graphics/RectF;

    add-float v4, v21, v23

    sub-float/2addr v4, v14

    const/high16 v6, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    sub-float v6, v13, v6

    add-float v7, v21, v23

    add-float v8, v13, v15

    const/high16 v9, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    invoke-direct {v5, v4, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 601
    if-eqz v18, :cond_73e

    const v4, 0x3f19999a    # 0.6f

    const v6, 0x3ecccccd    # 0.4f

    move-object/from16 v0, p0

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v8, p3, v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4079000000000000L    # 400.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    add-float/2addr v4, v6

    .line 602
    :goto_4b9
    if-eqz v18, :cond_4f6

    .line 603
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v7, -0x1747b6

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 604
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x42b40000    # 90.0f

    mul-float/2addr v4, v7

    float-to-int v4, v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 605
    const/high16 v4, 0x3fa00000    # 1.25f

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->grow(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v4

    const/high16 v6, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    const/high16 v7, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 606
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 608
    :cond_4f6
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-eqz v18, :cond_741

    const v4, -0x1747b6

    :goto_4ff
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 609
    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 610
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 611
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-eqz v18, :cond_746

    const/4 v4, -0x1

    :goto_529
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 612
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v6, 0x3f99999a    # 1.2f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 613
    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 614
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 615
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 616
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    if-eqz v18, :cond_74b

    const v4, -0xfaf4ea

    :goto_572
    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 617
    const-string v4, "ELITE"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 618
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    sub-float/2addr v6, v7

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v7, 0x40600000    # 3.5f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 619
    const/high16 v4, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v15

    add-float v5, v13, v4

    .line 623
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModV38;->turretPlan(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)[I

    move-result-object v29

    .line 624
    if-eqz v29, :cond_750

    const/4 v4, 0x5

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget v4, v29, v4

    move/from16 v25, v4

    .line 625
    :goto_5bd
    if-eqz v18, :cond_758

    move/from16 v24, v12

    .line 626
    :goto_5c1
    if-eqz v29, :cond_762

    if-nez v18, :cond_762

    const/4 v4, 0x5

    move/from16 v0, v24

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget v4, v29, v4

    move/from16 v0, v25

    if-le v4, v0, :cond_762

    const/4 v4, 0x1

    move/from16 v22, v4

    .line 627
    :goto_5d5
    if-nez v18, :cond_767

    move/from16 v0, v24

    if-le v0, v12, :cond_767

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_767

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextAt:I

    add-int/lit8 v6, v17, 0x1

    if-ne v4, v6, :cond_767

    const/4 v4, 0x1

    move/from16 v34, v4

    .line 630
    :goto_5ec
    if-eqz v18, :cond_76c

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-lez v4, :cond_76c

    const-string v4, "This hull has reached ELITE: every refit and form is unlocked."

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 634
    :goto_5fa
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsFor:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    if-ne v4, v7, :cond_60a

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsCache:[[F

    if-nez v4, :cond_61a

    :cond_60a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->preview()[[F

    move-result-object v4

    move-object/from16 v0, p0

    iput-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsCache:[[F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    move-object/from16 v0, p0

    iput-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsFor:[Ljava/lang/String;

    .line 635
    :cond_61a
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsCache:[[F

    if-eqz v4, :cond_770

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rowsCache:[[F

    move-object/from16 v19, v4

    .line 636
    :goto_626
    move-object/from16 v0, v19

    array-length v7, v0

    if-eqz v22, :cond_777

    const/4 v4, 0x1

    :goto_62c
    add-int v13, v7, v4

    .line 637
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_77a

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    if-nez v4, :cond_642

    if-eqz v18, :cond_77a

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-lez v4, :cond_77a

    :cond_642
    const/high16 v4, 0x42300000    # 44.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v7

    move v12, v4

    .line 638
    :goto_64a
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v4, v35

    const/high16 v7, 0x42180000    # 38.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    sub-float/2addr v4, v7

    const/high16 v7, 0x41c00000    # 24.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    sub-float v14, v4, v7

    .line 639
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_dd1

    const/high16 v4, 0x42080000    # 34.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v7

    add-float/2addr v4, v5

    mul-int/lit8 v7, v13, 0x22

    int-to-float v7, v7

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    add-float/2addr v4, v12

    cmpg-float v4, v4, v14

    if-gtz v4, :cond_dd1

    const/high16 v4, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v7

    add-float v8, v5, v4

    const/16 v10, 0x9

    const v11, -0x807160

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v21

    move/from16 v9, v23

    invoke-virtual/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 641
    :goto_69f
    const/high16 v5, 0x41e00000    # 28.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    const/high16 v6, 0x42080000    # 34.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    sub-float v7, v14, v4

    sub-float/2addr v7, v12

    const/4 v8, 0x1

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/high16 v5, 0x41c00000    # 24.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v10, v5, v6

    .line 642
    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v26, v0

    const/4 v5, 0x0

    move/from16 v20, v5

    move v7, v4

    :goto_6d0
    move/from16 v0, v20

    move/from16 v1, v26

    if-ge v0, v1, :cond_7cd

    aget-object v5, v19, v20

    .line 643
    const/4 v4, 0x0

    aget v4, v5, v4

    float-to-int v11, v4

    const/4 v4, 0x3

    aget v4, v5, v4

    float-to-int v6, v4

    .line 644
    const/4 v4, 0x1

    if-ne v6, v4, :cond_77e

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "-"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "%.2f s"

    const/4 v13, 0x1

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    const/4 v15, 0x1

    aget v15, v5, v15

    const/16 v27, 0x2

    aget v27, v5, v27

    sub-float v15, v15, v27

    const/high16 v27, 0x447a0000    # 1000.0f

    div-float v15, v15, v27

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v8, v12, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 646
    :goto_715
    const/4 v8, 0x1

    aget v5, v5, v8

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->value(FI)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11}, Lfr/testudo/spacecorsair/mod/ModV35;->statName(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v18, :cond_7ca

    const-string v14, ""

    :goto_72a
    const v15, -0x830074

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v6, v21

    move/from16 v8, v23

    invoke-virtual/range {v4 .. v18}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statRow(Landroid/graphics/Canvas;FFFFFILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V

    .line 647
    add-float/2addr v7, v9

    .line 642
    add-int/lit8 v4, v20, 0x1

    move/from16 v20, v4

    goto :goto_6d0

    .line 601
    :cond_73e
    const/4 v4, 0x0

    goto/16 :goto_4b9

    .line 608
    :cond_741
    const v4, -0xe4d5c4

    goto/16 :goto_4ff

    .line 611
    :cond_746
    const v4, -0x1747b6

    goto/16 :goto_529

    .line 616
    :cond_74b
    const v4, -0x1747b6

    goto/16 :goto_572

    .line 624
    :cond_750
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->guns()I

    move-result v4

    move/from16 v25, v4

    goto/16 :goto_5bd

    .line 625
    :cond_758
    add-int/lit8 v4, v17, 0x1

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v4

    move/from16 v24, v4

    goto/16 :goto_5c1

    .line 626
    :cond_762
    const/4 v4, 0x0

    move/from16 v22, v4

    goto/16 :goto_5d5

    .line 627
    :cond_767
    const/4 v4, 0x0

    move/from16 v34, v4

    goto/16 :goto_5ec

    .line 631
    :cond_76c
    const-string v6, ""

    goto/16 :goto_5fa

    .line 635
    :cond_770
    const/4 v4, 0x0

    new-array v4, v4, [[F

    move-object/from16 v19, v4

    goto/16 :goto_626

    .line 636
    :cond_777
    const/4 v4, 0x0

    goto/16 :goto_62c

    .line 637
    :cond_77a
    const/4 v4, 0x0

    move v12, v4

    goto/16 :goto_64a

    .line 645
    :cond_77e
    const/4 v4, 0x2

    if-ne v6, v4, :cond_7a7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "+"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v8, 0x2

    aget v8, v5, v8

    const/4 v12, 0x1

    aget v12, v5, v12

    sub-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "%"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_715

    :cond_7a7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "+"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v8, 0x2

    aget v8, v5, v8

    const/4 v12, 0x1

    aget v12, v5, v12

    sub-float/2addr v8, v12

    const/4 v12, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->value(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_715

    :cond_7ca
    move-object v14, v4

    .line 646
    goto/16 :goto_72a

    .line 649
    :cond_7cd
    if-eqz v22, :cond_dce

    .line 650
    const v4, 0x3f19999a    # 0.6f

    const v5, 0x3ecccccd    # 0.4f

    move-object/from16 v0, p0

    iget-wide v12, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v12, p3, v12

    long-to-double v12, v12

    const-wide v14, 0x4072c00000000000L    # 300.0

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v6, v12

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 651
    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    const v5, -0x1747b6

    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v5

    const v6, -0x1747b6

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v6

    const v8, -0x1747b6

    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    invoke-static {v4, v5, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v30

    .line 652
    const/16 v26, -0x1

    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v27

    const-string v4, "Turrets"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "+"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x5

    move/from16 v0, v24

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    aget v5, v29, v5

    sub-int v5, v5, v25

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "NEW"

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    const v31, -0x1747b6

    const/16 v32, -0x1

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move/from16 v22, v7

    move/from16 v24, v9

    move/from16 v25, v10

    move/from16 v33, v18

    invoke-virtual/range {v19 .. v33}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statRow(Landroid/graphics/Canvas;FFFFFILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V

    .line 653
    add-float/2addr v7, v9

    move v13, v7

    .line 655
    :goto_856
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_d3d

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    if-nez v4, :cond_86a

    if-eqz v18, :cond_d3d

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-lez v4, :cond_d3d

    .line 656
    :cond_86a
    const/high16 v4, 0x42300000    # 44.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v14, v4, v5

    const/high16 v4, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float v5, v14, v4

    .line 657
    sub-float v4, v14, v10

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float v9, v13, v4

    const/4 v11, -0x2

    if-eqz v34, :cond_cd9

    const v12, -0x1747b6

    :goto_888
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, v21

    invoke-virtual/range {v6 .. v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statIcon(Landroid/graphics/Canvas;FFFII)V

    .line 658
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Form"

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    if-lez v4, :cond_cdd

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->ROMAN:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    aget-object v4, v4, v7

    :goto_8b4
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 659
    add-float v4, v21, v10

    const/high16 v6, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float v27, v4, v6

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v14, v4

    add-float/2addr v4, v13

    const/high16 v6, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float v28, v4, v6

    const/16 v29, 0xc

    const/16 v30, -0x1

    move-object/from16 v24, p0

    move-object/from16 v25, p1

    invoke-virtual/range {v24 .. v30}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 660
    add-float v6, v21, v23

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_ce1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    const/high16 v7, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    :goto_8f3
    sub-float/2addr v6, v4

    .line 661
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v4, :cond_986

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModStageLore;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_986

    .line 662
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v7, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 663
    add-float v4, v21, v10

    const/high16 v7, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, v26

    invoke-virtual {v7, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    add-float/2addr v4, v7

    const/high16 v7, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float v27, v4, v7

    .line 664
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HISTORY"

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " \u203a"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v14, v4

    add-float/2addr v4, v13

    const/high16 v7, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float v28, v4, v7

    const/16 v29, 0x9

    const v30, -0x952f01

    move-object/from16 v24, p0

    move-object/from16 v25, p1

    invoke-virtual/range {v24 .. v30}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 665
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->historyBtn:Landroid/graphics/RectF;

    const/high16 v7, 0x42200000    # 40.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float v7, v7, v27

    const/high16 v8, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    sub-float v8, v6, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    add-float v8, v13, v14

    move/from16 v0, v21

    invoke-virtual {v4, v0, v13, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 667
    :cond_986
    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    move-object/from16 v27, v0

    new-instance v28, Landroid/graphics/RectF;

    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v7

    add-float/2addr v4, v13

    add-float v7, v6, v5

    const/high16 v8, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    add-float/2addr v8, v13

    add-float/2addr v8, v5

    move-object/from16 v0, v28

    invoke-direct {v0, v6, v4, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v29, -0x807160

    const/16 v32, 0x0

    move-object/from16 v25, p0

    move-object/from16 v26, p1

    move-wide/from16 v30, p3

    invoke-virtual/range {v25 .. v32}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->holo(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;IJZ)V

    .line 668
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_d10

    .line 669
    add-float v4, v6, v5

    const/high16 v7, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/high16 v7, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v13

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v5, v8

    add-float/2addr v7, v8

    .line 670
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 671
    const/high16 v9, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v11

    sub-float v9, v4, v9

    const/high16 v11, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v11, v12

    sub-float v11, v7, v11

    invoke-virtual {v8, v9, v11}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v9, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v11

    add-float/2addr v9, v4

    invoke-virtual {v8, v9, v7}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v9, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v11

    sub-float/2addr v4, v9

    const/high16 v9, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v9, v11

    add-float/2addr v7, v9

    invoke-virtual {v8, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 672
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-eqz v34, :cond_ce4

    const v4, -0x1747b6

    :goto_a15
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 673
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v8, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 674
    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    move-object/from16 v27, v0

    new-instance v28, Landroid/graphics/RectF;

    add-float v4, v6, v5

    const/high16 v7, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/high16 v7, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v13

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v8, v5

    add-float/2addr v6, v8

    const/high16 v8, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    add-float/2addr v6, v8

    const/high16 v8, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v8, v9

    add-float/2addr v8, v13

    add-float/2addr v5, v8

    move-object/from16 v0, v28

    invoke-direct {v0, v4, v7, v6, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz v34, :cond_ce9

    const v29, -0x1747b6

    :goto_a5a
    const/16 v32, 0x1

    move-object/from16 v25, p0

    move-object/from16 v26, p1

    move-wide/from16 v30, p3

    invoke-virtual/range {v25 .. v32}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->holo(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;IJZ)V

    .line 675
    if-eqz v34, :cond_cee

    const-string v4, "Evolves at the next refit"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 676
    :goto_a6d
    add-float v4, v21, v10

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v7

    add-float v7, v4, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v14, v4

    add-float/2addr v4, v13

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float v8, v4, v5

    const/16 v9, 0x8

    if-eqz v34, :cond_d0b

    const v10, -0x1747b6

    :goto_a8d
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 680
    :goto_a94
    add-float v4, v13, v14

    .line 686
    :cond_a96
    :goto_a96
    const/high16 v4, 0x42180000    # 38.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v15, v4, v5

    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v15

    sub-float v19, v4, v35

    .line 687
    if-nez v18, :cond_bbc

    .line 688
    const-wide/16 v4, 0x0

    .line 689
    :try_start_aa9
    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v6, v6, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_ab2
    .catch Ljava/lang/Throwable; {:try_start_aa9 .. :try_end_ab2} :catch_d6e

    move-result-wide v4

    move-wide v12, v4

    .line 690
    :goto_ab4
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v4, v4, v5

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->numL(Ljava/lang/String;)J

    move-result-wide v24

    .line 691
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v5, 0x3

    aget-object v4, v4, v5

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->num(Ljava/lang/String;)I

    move-result v20

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v5, 0x4

    aget-object v4, v4, v5

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->num(Ljava/lang/String;)I

    move-result v22

    add-int/lit8 v4, v17, 0x1

    const/16 v5, 0xa

    if-ne v4, v5, :cond_d72

    const/4 v4, 0x1

    move v14, v4

    :goto_add
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v5, 0x7

    aget-object v4, v4, v5

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->num(Ljava/lang/String;)I

    move-result v17

    .line 692
    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float v8, v19, v4

    .line 693
    const-string v4, "REQUIRED"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x8

    const v10, -0x807160

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v21

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 694
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 695
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const-string v5, "REQUIRED"

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    add-float v7, v21, v4

    .line 696
    const/4 v9, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->compact(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->compact(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    cmp-long v4, v12, v24

    if-ltz v4, :cond_d76

    const/4 v11, 0x1

    :goto_b50
    const v12, -0x1747b6

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->need(Landroid/graphics/Canvas;FFILjava/lang/String;ZI)F

    move-result v7

    .line 697
    if-lez v20, :cond_b8b

    const/4 v9, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v0, v22

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, v20

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move/from16 v0, v22

    move/from16 v1, v20

    if-lt v0, v1, :cond_d79

    const/4 v11, 0x1

    :goto_b80
    const v12, -0x952f01

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->need(Landroid/graphics/Canvas;FFILjava/lang/String;ZI)F

    move-result v7

    .line 698
    :cond_b8b
    if-lez v14, :cond_bbc

    const/4 v9, 0x2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v0, v17

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / 1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v6, 0x6

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move/from16 v0, v17

    if-lt v0, v14, :cond_d7c

    const/4 v11, 0x1

    :goto_bb3
    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move/from16 v12, v16

    invoke-virtual/range {v5 .. v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->need(Landroid/graphics/Canvas;FFILjava/lang/String;ZI)F

    .line 700
    :cond_bbc
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->status:Ljava/lang/String;

    if-eqz v4, :cond_be7

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statusUntil:J

    cmp-long v4, p3, v4

    if-gez v4, :cond_be7

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->status:Ljava/lang/String;

    const/high16 v4, 0x41d00000    # 26.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float v8, v19, v4

    const/16 v10, 0xa

    const v11, -0x9495

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v21

    move/from16 v9, v23

    invoke-virtual/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F

    .line 701
    :cond_be7
    const v4, 0x3f333333    # 0.7f

    mul-float v4, v4, v23

    .line 702
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->refitBtn:Landroid/graphics/RectF;

    sub-float v6, v23, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float v6, v6, v21

    add-float v4, v4, v23

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    add-float v4, v4, v21

    add-float v7, v19, v15

    move/from16 v0, v19

    invoke-virtual {v5, v6, v0, v4, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 703
    if-nez v18, :cond_d7f

    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animating()Z

    move-result v4

    if-nez v4, :cond_d7f

    const/4 v4, 0x1

    .line 704
    :goto_c0e
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->refitBtn:Landroid/graphics/RectF;

    if-eqz v18, :cond_d82

    const-string v5, "ELITE"

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_c1a
    if-eqz v4, :cond_dc4

    const v8, -0x1747b6

    :goto_c1f
    if-eqz v4, :cond_dc9

    const v9, -0xfaf4ea

    :goto_c24
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v9}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->button(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;II)V

    .line 706
    const/high16 v4, 0x41d00000    # 26.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    .line 707
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    move-object/from16 v0, p2

    iget v6, v0, Landroid/graphics/RectF;->right:F

    sub-float v6, v6, v35

    sub-float/2addr v6, v4

    move-object/from16 v0, p2

    iget v7, v0, Landroid/graphics/RectF;->top:F

    add-float v7, v7, v35

    move-object/from16 v0, p2

    iget v8, v0, Landroid/graphics/RectF;->right:F

    sub-float v8, v8, v35

    move-object/from16 v0, p2

    iget v9, v0, Landroid/graphics/RectF;->top:F

    add-float v9, v9, v35

    add-float/2addr v4, v9

    invoke-virtual {v5, v6, v7, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 708
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 709
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 710
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v5, -0x4f3b26

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 711
    const/high16 v4, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v10, v4, v5

    .line 712
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float v5, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float v7, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 713
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float v5, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float v6, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float v7, v4, v10

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float v8, v4, v10

    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 714
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto/16 :goto_be

    :cond_cd9
    move/from16 v12, v16

    .line 657
    goto/16 :goto_888

    .line 658
    :cond_cdd
    const-string v4, "0"

    goto/16 :goto_8b4

    :cond_ce1
    move v4, v5

    .line 660
    goto/16 :goto_8f3

    .line 672
    :cond_ce4
    const v4, -0x952f01

    goto/16 :goto_a15

    .line 674
    :cond_ce9
    const v29, -0x952f01

    goto/16 :goto_a5a

    .line 675
    :cond_cee
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Evolves at refit "

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextAt:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_a6d

    .line 676
    :cond_d0b
    const v10, -0x952f01

    goto/16 :goto_a8d

    .line 678
    :cond_d10
    const-string v4, "Final form reached"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    add-float v4, v21, v10

    const/high16 v5, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v7

    add-float v7, v4, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v14, v4

    add-float/2addr v4, v13

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float v8, v4, v5

    const/16 v9, 0x8

    const v10, -0x1747b6

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto/16 :goto_a94

    .line 681
    :cond_d3d
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x42f00000    # 120.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    cmpg-float v4, v13, v4

    if-gez v4, :cond_a96

    .line 682
    const-string v4, "This hull keeps its shape (no new form art yet)"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float v8, v13, v4

    const/16 v10, 0x9

    const v11, -0x807160

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v21

    move/from16 v9, v23

    invoke-virtual/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F

    goto/16 :goto_a96

    .line 689
    :catch_d6e
    move-exception v6

    move-wide v12, v4

    goto/16 :goto_ab4

    .line 691
    :cond_d72
    const/4 v4, 0x0

    move v14, v4

    goto/16 :goto_add

    .line 696
    :cond_d76
    const/4 v11, 0x0

    goto/16 :goto_b50

    .line 697
    :cond_d79
    const/4 v11, 0x0

    goto/16 :goto_b80

    .line 698
    :cond_d7c
    const/4 v11, 0x0

    goto/16 :goto_bb3

    .line 703
    :cond_d7f
    const/4 v4, 0x0

    goto/16 :goto_c0e

    .line 704
    :cond_d82
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animating()Z

    move-result v5

    if-eqz v5, :cond_d90

    const-string v5, "Refitting..."

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_c1a

    :cond_d90
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "REFIT"

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "   "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen;->numL(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->compact(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " cr"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_c1a

    :cond_dc4
    const v8, -0xc5b9aa

    goto/16 :goto_c1f

    :cond_dc9
    const v9, -0x807160

    goto/16 :goto_c24

    :cond_dce
    move v13, v7

    goto/16 :goto_856

    :cond_dd1
    move v4, v5

    goto/16 :goto_69f

    .line 581
    :array_dd4
    .array-data 4
        0xffffff
        -0x6f000001
        0xffffff
    .end array-data
.end method

.method drawLevelPulse(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 13

    .prologue
    const/high16 v8, 0x41d00000    # 26.0f

    const v7, 0x3f3851ec    # 0.72f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 380
    const/high16 v0, 0x3f400000    # 0.75f

    div-float v0, p3, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 381
    iget v1, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    .line 382
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 383
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v8

    sub-float v3, v1, v3

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v8

    add-float/2addr v1, v5

    invoke-virtual {p1, v2, v3, v4, v1}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 384
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const v4, -0x952f01

    const/high16 v1, 0x43160000    # 150.0f

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float v0, v6, v0

    mul-float/2addr v0, v1

    float-to-int v5, v0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 385
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 386
    cmpl-float v0, p3, v7

    if-lez v0, :cond_67

    const v0, 0x3f733333    # 0.95f

    cmpg-float v0, p3, v0

    if-gez v0, :cond_67

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const v4, -0x1747b6

    const/high16 v0, 0x42f00000    # 120.0f

    sub-float v1, p3, v7

    const v3, 0x3e6b851f    # 0.23f

    div-float/2addr v1, v3

    sub-float v1, v6, v1

    mul-float/2addr v0, v1

    float-to-int v5, v0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 387
    :cond_67
    return-void
.end method

.method drawSparks(Landroid/graphics/Canvas;F)V
    .registers 12

    .prologue
    .line 466
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0x3fcccccd    # 1.6f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 467
    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->spark:[[F

    array-length v8, v7

    const/4 v0, 0x0

    move v6, v0

    :goto_10
    if-ge v6, v8, :cond_7f

    aget-object v4, v7, v6

    .line 468
    const/4 v0, 0x4

    aget v0, v4, v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_20

    .line 467
    :goto_1c
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_10

    .line 469
    :cond_20
    const/4 v0, 0x4

    aget v1, v4, v0

    sub-float/2addr v1, p2

    aput v1, v4, v0

    .line 470
    const/4 v0, 0x3

    aget v1, v4, v0

    const/high16 v2, 0x43820000    # 260.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    aput v1, v4, v0

    .line 471
    const/4 v0, 0x0

    aget v1, v4, v0

    const/4 v0, 0x1

    aget v2, v4, v0

    .line 472
    const/4 v0, 0x0

    aget v3, v4, v0

    const/4 v5, 0x2

    aget v5, v4, v5

    mul-float/2addr v5, p2

    add-float/2addr v3, v5

    aput v3, v4, v0

    .line 473
    const/4 v0, 0x1

    aget v3, v4, v0

    const/4 v5, 0x3

    aget v5, v4, v5

    mul-float/2addr v5, p2

    add-float/2addr v3, v5

    aput v3, v4, v0

    .line 474
    const/4 v0, 0x0

    const/4 v3, 0x4

    aget v3, v4, v3

    const/4 v5, 0x5

    aget v5, v4, v5

    div-float/2addr v3, v5

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 475
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v0, 0x3f19999a    # 0.6f

    cmpl-float v0, v3, v0

    if-lez v0, :cond_7c

    const/16 v0, -0xb40

    :goto_63
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 476
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 477
    const/4 v0, 0x0

    aget v3, v4, v0

    const/4 v0, 0x1

    aget v4, v4, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1c

    .line 475
    :cond_7c
    const/16 v0, -0x4fc0

    goto :goto_63

    .line 479
    :cond_7f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 480
    return-void
.end method

.method drawStageMorph(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 15

    .prologue
    .line 390
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 391
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 392
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 393
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    .line 394
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v1, v4

    sub-float/2addr v2, v4

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v0, v5

    sub-float/2addr v4, v5

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    add-float/2addr v1, v5

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v0, v6

    add-float/2addr v0, v5

    invoke-direct {v3, v2, v4, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 395
    const v0, 0x3e3851ec    # 0.18f

    cmpg-float v0, p4, v0

    if-gez v0, :cond_8a

    .line 396
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 397
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    const v4, -0x952f01

    const/high16 v0, 0x430c0000    # 140.0f

    mul-float/2addr v0, p4

    const v1, 0x3e3851ec    # 0.18f

    div-float/2addr v0, v1

    float-to-int v5, v0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 437
    :cond_89
    :goto_89
    return-void

    .line 400
    :cond_8a
    const v0, 0x3f3851ec    # 0.72f

    cmpg-float v0, p4, v0

    if-gez v0, :cond_197

    .line 402
    const v0, 0x3e3851ec    # 0.18f

    sub-float v0, p4, v0

    const v1, 0x3f0a3d71    # 0.54f

    div-float/2addr v0, v1

    .line 403
    iget v1, p2, Landroid/graphics/RectF;->top:F

    iget v2, v3, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p2, Landroid/graphics/RectF;->bottom:F

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 404
    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    add-float v8, v1, v0

    .line 405
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 406
    iget v0, p3, Landroid/graphics/RectF;->left:F

    iget v1, p3, Landroid/graphics/RectF;->right:F

    iget v2, p3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v8, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 407
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 408
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    const v4, -0x952f01

    const/16 v5, 0x46

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 409
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 410
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 411
    iget v0, p3, Landroid/graphics/RectF;->left:F

    iget v1, p3, Landroid/graphics/RectF;->top:F

    iget v2, p3, Landroid/graphics/RectF;->right:F

    invoke-virtual {p1, v0, v1, v2, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 412
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 413
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 414
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 415
    iget v0, p3, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x42200000    # 40.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    sub-float v1, v8, v1

    iget v2, p3, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x40c00000    # 6.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v8

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 416
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const/4 v4, -0x1

    const/16 v5, 0xc8

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 417
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 418
    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/high16 v2, 0x41f00000    # 30.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float v2, v8, v2

    const/4 v3, 0x0

    const/high16 v4, 0x40800000    # 4.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v8

    const v5, 0x6ad0ff

    const v6, -0x6f952f01

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 419
    iget v0, p3, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v0

    const/high16 v0, 0x41f00000    # 30.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v2

    sub-float v2, v8, v0

    iget v0, p3, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x41a00000    # 20.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v4

    sub-float v3, v0, v3

    const/high16 v0, 0x40000000    # 2.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v4

    add-float v4, v8, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 420
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 421
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 422
    iget v0, p3, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v0

    iget v0, p3, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41a00000    # 20.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float v3, v0, v2

    const/high16 v0, 0x40000000    # 2.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v2

    add-float v4, v8, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 423
    const/4 v0, 0x0

    :goto_17f
    const/4 v1, 0x3

    if-ge v0, v1, :cond_89

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v8, v2}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emit(FFI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_17f

    .line 427
    :cond_197
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 428
    const v0, 0x3f3851ec    # 0.72f

    sub-float v0, p4, v0

    const v1, 0x3e8f5c29    # 0.28f

    div-float v6, v0, v1

    .line 429
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_1c3

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    const/4 v4, -0x1

    const/high16 v0, 0x43660000    # 230.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f000000    # 0.5f

    div-float v3, v6, v3

    sub-float/2addr v1, v3

    mul-float/2addr v0, v1

    float-to-int v5, v0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 430
    :cond_1c3
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 431
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v6

    sub-float/2addr v1, v2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 432
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, -0x1747b6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 433
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x43480000    # 200.0f

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 434
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 435
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 436
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    goto/16 :goto_89
.end method

.method drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    const/16 v3, 0xff

    .line 440
    if-eqz p2, :cond_7

    if-gtz p5, :cond_8

    .line 446
    :cond_7
    :goto_7
    return-void

    .line 441
    :cond_8
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p4, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 442
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-static {v3, p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 443
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 444
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 445
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_7
.end method

.method emit(FFI)V
    .registers 16

    .prologue
    const/4 v11, 0x4

    const/4 v1, 0x0

    const/high16 v10, 0x42200000    # 40.0f

    .line 454
    move v0, v1

    :goto_5
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->spark:[[F

    array-length v2, v2

    if-ge v0, v2, :cond_66

    if-lez p3, :cond_66

    .line 455
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->spark:[[F

    aget-object v2, v2, v0

    .line 456
    aget v3, v2, v11

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1a

    .line 454
    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 457
    :cond_1a
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextDouble()D

    move-result-wide v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v6

    .line 458
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v6, 0x43200000    # 160.0f

    mul-float/2addr v3, v6

    add-float/2addr v3, v10

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v6

    .line 459
    aput p1, v2, v1

    const/4 v6, 0x1

    aput p2, v2, v6

    const/4 v6, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v7, v3

    aput v7, v2, v6

    const/4 v6, 0x3

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v10

    sub-float/2addr v3, v4

    aput v3, v2, v6

    .line 460
    const/4 v3, 0x5

    const v4, 0x3e99999a    # 0.3f

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    aput v4, v2, v11

    aput v4, v2, v3

    .line 461
    add-int/lit8 p3, p3, -0x1

    goto :goto_17

    .line 463
    :cond_66
    return-void
.end method

.method finishRefit(IILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .prologue
    const/4 v1, 0x0

    const v4, 0x3f4ccccd    # 0.8f

    .line 189
    const-string v0, "refitscreen"

    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    :try_start_d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->act:Landroid/app/Activity;

    instance-of v0, v0, Lfr/testudo/spacecorsair/activity/StationActivity;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->act:Landroid/app/Activity;

    check-cast v0, Lfr/testudo/spacecorsair/activity/StationActivity;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/StationActivity;->updateTexts()V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_1a} :catch_90

    .line 193
    :cond_1a
    :goto_1a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->level()I

    move-result v0

    .line 194
    if-eqz p5, :cond_22

    if-gt v0, p1, :cond_3a

    .line 195
    :cond_22
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->reload()V

    .line 196
    if-eqz p5, :cond_33

    :goto_27
    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->status:Ljava/lang/String;

    .line 197
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xdac

    add-long/2addr v0, v2

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statusUntil:J

    .line 209
    :goto_32
    return-void

    .line 196
    :cond_33
    const-string v0, "Refit failed."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    goto :goto_27

    .line 200
    :cond_3a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->reload()V

    .line 201
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animLevel:I

    .line 202
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStage:I

    .line 203
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStage:I

    if-le v0, p2, :cond_83

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->curArt:Ljava/lang/String;

    if-eqz v0, :cond_83

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->curArt:Ljava/lang/String;

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_83

    if-eqz p3, :cond_83

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_83

    const/4 v0, 0x1

    :goto_5a
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    .line 204
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v0, :cond_85

    :goto_60
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->old:Landroid/graphics/Bitmap;

    .line 205
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v0, :cond_87

    const-wide/16 v2, 0x11f8

    :goto_68
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animMs:J

    .line 206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animStart:J

    .line 207
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v0, :cond_8a

    const-string v0, "warp_in"

    :goto_76
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stageAnim:Z

    if-eqz v2, :cond_8d

    move v2, v4

    :goto_7b
    const-wide/16 v6, 0x12c

    invoke-static {v0, v4, v2, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 208
    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->status:Ljava/lang/String;

    goto :goto_32

    .line 203
    :cond_83
    const/4 v0, 0x0

    goto :goto_5a

    :cond_85
    move-object p3, v1

    .line 204
    goto :goto_60

    .line 205
    :cond_87
    const-wide/16 v2, 0x960

    goto :goto_68

    .line 207
    :cond_8a
    const-string v0, "repair"

    goto :goto_76

    :cond_8d
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_7b

    .line 192
    :catch_90
    move-exception v0

    goto :goto_1a
.end method

.method fit(JF)Ljava/lang/String;
    .registers 7

    .prologue
    .line 947
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    .line 948
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpg-float v1, v1, p3

    if-gtz v1, :cond_17

    :goto_16
    return-object v0

    :cond_17
    invoke-static {p1, p2}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->compact(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_16
.end method

.method guns()I
    .registers 3

    .prologue
    const/4 v0, 0x2

    .line 929
    :try_start_1
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v0, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonCount:I
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_11} :catch_12

    .line 931
    :cond_11
    :goto_11
    return v0

    .line 930
    :catch_12
    move-exception v1

    goto :goto_11
.end method

.method hex(FFF)Landroid/graphics/Path;
    .registers 12

    .prologue
    .line 793
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 794
    const/4 v0, 0x0

    :goto_6
    const/4 v2, 0x6

    if-ge v0, v2, :cond_33

    .line 795
    const-wide v2, 0x3fe0c152382d7365L    # 0.5235987755982988

    int-to-double v4, v0

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    div-double/2addr v4, v6

    add-double/2addr v2, v4

    .line 796
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v4, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    .line 797
    if-nez v0, :cond_2f

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 794
    :goto_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 797
    :cond_2f
    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2c

    .line 799
    :cond_33
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 800
    return-object v1
.end method

.method hexPad(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V
    .registers 16

    .prologue
    const/high16 v6, 0x3f000000    # 0.5f

    const v10, 0xffffff

    .line 776
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->accent()I

    move-result v7

    .line 777
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    .line 778
    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->born:J

    sub-long v4, p3, v4

    long-to-double v4, v4

    const-wide v8, 0x4091300000000000L    # 1100.0

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v0, v6

    add-float v8, v6, v0

    .line 779
    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    and-int v4, v7, v10

    const/high16 v5, 0x30000000

    or-int/2addr v4, v5

    and-int v5, v7, v10

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 780
    invoke-virtual {p0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hex(FFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 781
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 782
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 783
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40400000    # 3.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 784
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    and-int v4, v7, v10

    const/high16 v5, 0x42f00000    # 120.0f

    const/high16 v6, 0x42a00000    # 80.0f

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    float-to-int v5, v5

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 785
    invoke-virtual {p0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hex(FFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 786
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3fc00000    # 1.5f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 787
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    and-int v4, v7, v10

    const/high16 v5, 0x50000000

    or-int/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 788
    const v0, 0x3f51eb85    # 0.82f

    mul-float/2addr v0, v3

    invoke-virtual {p0, v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hex(FFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 789
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 790
    return-void
.end method

.method holo(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;IJZ)V
    .registers 23

    .prologue
    .line 911
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v3, -0xf8efe4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 912
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 913
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v3, 0x206ad0ff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 914
    move-object/from16 v0, p3

    iget v4, v0, Landroid/graphics/RectF;->top:F

    :goto_1d
    move-object/from16 v0, p3

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v4, v2

    if-gez v2, :cond_3f

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p3

    iget v5, v0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x3f800000    # 1.0f

    add-float v6, v4, v2

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40400000    # 3.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v4, v2

    goto :goto_1d

    .line 915
    :cond_3f
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v2, v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v3, v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 916
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    .line 917
    new-instance v8, Landroid/graphics/RectF;

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v3, v5

    sub-float/2addr v4, v5

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v2, v6

    sub-float/2addr v5, v6

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v3, v7

    add-float/2addr v3, v6

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v2, v7

    add-float/2addr v2, v6

    invoke-direct {v8, v4, v5, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 918
    const v2, 0x3f87ae14    # 1.06f

    invoke-static {v8, v2}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->grow(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v5

    if-eqz p7, :cond_f1

    const-wide v2, 0x4056800000000000L    # 90.0

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    move-wide/from16 v0, p5

    long-to-double v10, v0

    const-wide v12, 0x407f400000000000L    # 500.0

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v6, v10

    add-double/2addr v2, v6

    double-to-int v7, v2

    :goto_b2
    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v6, p4

    invoke-virtual/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 919
    const v6, -0xebcdb6

    const/16 v7, 0xff

    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawTinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;II)V

    .line 920
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 921
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 922
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v3, -0xdbc7b1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 923
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 924
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 925
    return-void

    .line 918
    :cond_f1
    const/16 v7, 0x50

    goto :goto_b2
.end method

.method hullPlate(Landroid/graphics/Canvas;FFFI)V
    .registers 16

    .prologue
    .line 848
    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, p4

    const v1, 0x3e23d70a    # 0.16f

    mul-float v6, p4, v1

    add-float v1, p2, v0

    add-float v7, p3, v0

    add-float v2, p2, p4

    sub-float v3, v2, v0

    add-float v2, p3, p4

    sub-float v8, v2, v0

    .line 849
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 850
    add-float v2, v1, v6

    invoke-virtual {v0, v2, v7}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v2, v3, v6

    invoke-virtual {v0, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v7, v6

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v8, v6

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v3, v6

    invoke-virtual {v0, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 851
    add-float v2, v1, v6

    invoke-virtual {v0, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v8, v6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v7, v6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 852
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 853
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 854
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x66000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 855
    add-float v0, v7, v8

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 856
    const v2, 0x3f19999a    # 0.6f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v4

    sub-float v2, v0, v2

    const v4, 0x3f19999a    # 0.6f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 857
    const v0, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, p4

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, v6

    .line 858
    add-float v4, v1, v2

    add-float v5, v7, v2

    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v0, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v4, v3, v2

    add-float v5, v7, v2

    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v0, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 859
    add-float v4, v1, v2

    sub-float v5, v8, v2

    iget-object v9, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v0, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v4, v3, v2

    sub-float v2, v8, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v0, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 860
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v2, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 861
    add-float/2addr v1, v6

    const/high16 v0, 0x3f800000    # 1.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v2

    add-float v2, v7, v0

    sub-float/2addr v3, v6

    const/high16 v0, 0x40000000    # 2.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v0, v4

    add-float v4, v7, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 862
    return-void
.end method

.method level()I
    .registers 2

    .prologue
    .line 135
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    return v0
.end method

.method matRow(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLjava/lang/String;JJZI)F
    .registers 24

    .prologue
    .line 953
    const-string v12, ""

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v12}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->matRow(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLjava/lang/String;JJZILjava/lang/String;)F

    move-result v0

    return v0
.end method

.method matRow(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLjava/lang/String;JJZILjava/lang/String;)F
    .registers 21

    .prologue
    .line 957
    const/high16 v2, 0x41200000    # 10.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v3, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v4, 0x42100000    # 36.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    sub-float v4, v2, v4

    .line 958
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 959
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move/from16 v0, p10

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 960
    iget v2, p2, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x41000000    # 8.0f

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    const/high16 v5, 0x41200000    # 10.0f

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    add-float/2addr v5, p3

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p4, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 961
    const/4 v2, 0x0

    .line 962
    const-wide/16 v6, 0x0

    cmp-long v5, p7, v6

    if-ltz v5, :cond_92

    .line 963
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41100000    # 9.0f

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v5, v6

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 964
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v4

    move-wide/from16 v0, p7

    invoke-virtual {p0, v0, v1, v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->fit(JF)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 965
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    if-eqz p9, :cond_e5

    const v2, -0x730074

    :goto_64
    invoke-virtual {v6, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 966
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v6, 0x41000000    # 8.0f

    iget v7, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v6, v7

    add-float/2addr v2, v6

    .line 967
    iget v6, p2, Landroid/graphics/RectF;->right:F

    const/high16 v7, 0x41000000    # 8.0f

    iget v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    sub-float/2addr v6, v7

    const/high16 v7, 0x41200000    # 10.0f

    iget v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v7, v8

    add-float/2addr v7, p3

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v5, v6, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 968
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 970
    :cond_92
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 971
    sub-float v3, v4, v2

    invoke-virtual {p0, p5, p6, v3}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->fit(JF)Ljava/lang/String;

    move-result-object v3

    .line 972
    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_ea

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p11

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    sub-float v2, v4, v2

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v2, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 973
    :goto_cb
    iget v3, p2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41e00000    # 28.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, p3

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 974
    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float/2addr v2, p3

    return v2

    .line 965
    :cond_e5
    const v2, -0x9495

    goto/16 :goto_64

    :cond_ea
    move-object v2, v3

    goto :goto_cb
.end method

.method need(Landroid/graphics/Canvas;FFILjava/lang/String;ZI)F
    .registers 16

    .prologue
    .line 895
    const/high16 v0, 0x41500000    # 13.0f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float v7, v0, v1

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v7

    sub-float v3, p3, v0

    .line 896
    if-nez p4, :cond_5a

    const-string v0, "ic_credits"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->res(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v1, v0

    .line 897
    :goto_15
    const/4 v0, 0x2

    if-ne p4, v0, :cond_68

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v7, v0

    add-float v2, p2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v7, v0

    add-float/2addr v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v4, v7, v0

    move-object v0, p0

    move-object v1, p1

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->coreIcon(Landroid/graphics/Canvas;FFFI)V

    .line 903
    :goto_2d
    add-float v0, p2, v7

    const/high16 v1, 0x40800000    # 4.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float v3, v0, v1

    .line 904
    const/16 v5, 0x9

    if-eqz p6, :cond_b1

    const/4 v6, -0x1

    :goto_3b
    move-object v0, p0

    move-object v1, p1

    move-object v2, p5

    move v4, p3

    invoke-virtual/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 905
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v1, 0x41100000    # 9.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 906
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v3

    const/high16 v1, 0x41400000    # 12.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0

    .line 896
    :cond_5a
    const/4 v0, 0x1

    if-ne p4, v0, :cond_65

    const-string v0, "loot_engine_block"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->res(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v1, v0

    goto :goto_15

    :cond_65
    const/4 v0, 0x0

    move-object v1, v0

    goto :goto_15

    .line 898
    :cond_68
    if-eqz v1, :cond_9f

    .line 900
    const/4 v0, 0x1

    if-ne p4, v0, :cond_9d

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    mul-int/lit8 v5, v5, 0x3

    div-int/lit8 v5, v5, 0x4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x4

    invoke-direct {v0, v2, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 901
    :goto_8e
    new-instance v2, Landroid/graphics/RectF;

    add-float v4, p2, v7

    add-float v5, v3, v7

    invoke-direct {v2, p2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bp:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2d

    .line 900
    :cond_9d
    const/4 v0, 0x0

    goto :goto_8e

    .line 902
    :cond_9f
    if-nez p4, :cond_ae

    const-string v2, "cr"

    :goto_a3
    const/16 v5, 0x9

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v6, p7

    invoke-virtual/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_2d

    :cond_ae
    const-string v2, "\u2b21"

    goto :goto_a3

    .line 904
    :cond_b1
    const v6, -0x9495

    goto :goto_3b
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const v11, 0x3f0f5c29    # 0.56f

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v9, 0x0

    .line 226
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 227
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->lastFrame:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_51

    const v6, 0x3c83126f    # 0.016f

    .line 228
    :goto_15
    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->lastFrame:J

    .line 229
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getHeight()I

    move-result v2

    .line 230
    if-le v1, v2, :cond_61

    const/4 v0, 0x1

    .line 231
    :goto_22
    if-eqz v0, :cond_63

    new-instance v3, Landroid/graphics/RectF;

    int-to-float v7, v1

    mul-float/2addr v7, v11

    int-to-float v8, v2

    invoke-direct {v3, v9, v9, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 232
    :goto_2c
    if-eqz v0, :cond_6c

    new-instance v0, Landroid/graphics/RectF;

    int-to-float v7, v1

    mul-float/2addr v7, v11

    int-to-float v1, v1

    int-to-float v2, v2

    invoke-direct {v0, v7, v9, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_37
    move-object v1, p0

    move-object v2, p1

    .line 233
    invoke-virtual/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawBay(Landroid/graphics/Canvas;Landroid/graphics/RectF;JF)V

    .line 234
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->historyBtn:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 235
    invoke-virtual {p0, p1, v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawInfo(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V

    .line 236
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->history:Z

    if-eqz v0, :cond_4b

    invoke-virtual {p0, p1, v3}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->drawHistory(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    .line 237
    :cond_4b
    const-wide/16 v0, 0x10

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->postInvalidateDelayed(J)V

    .line 238
    return-void

    .line 227
    :cond_51
    const v0, 0x3d4ccccd    # 0.05f

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->lastFrame:J

    sub-long v2, v4, v2

    long-to-float v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v6

    goto :goto_15

    .line 230
    :cond_61
    const/4 v0, 0x0

    goto :goto_22

    .line 231
    :cond_63
    new-instance v3, Landroid/graphics/RectF;

    int-to-float v7, v1

    int-to-float v8, v2

    mul-float/2addr v8, v10

    invoke-direct {v3, v9, v9, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_2c

    .line 232
    :cond_6c
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v7, v2

    mul-float/2addr v7, v10

    int-to-float v1, v1

    int-to-float v2, v2

    invoke-direct {v0, v9, v7, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_37
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 213
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_1c

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 215
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->closeBtn:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1d

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 220
    :cond_1c
    :goto_1c
    return v3

    .line 216
    :cond_1d
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->history:Z

    if-eqz v2, :cond_25

    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->history:Z

    goto :goto_1c

    .line 217
    :cond_25
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->refitBtn:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->refit()V

    goto :goto_1c

    .line 218
    :cond_31
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->historyBtn:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModStageLore;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iput-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->history:Z

    goto :goto_1c
.end method

.method para(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F
    .registers 16

    .prologue
    .line 984
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    int-to-float v1, p6

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 985
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p7}, Landroid/text/TextPaint;->setColor(I)V

    .line 986
    new-instance v0, Landroid/text/StaticLayout;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-int v3, v1

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const v5, 0x3f8ccccd    # 1.1f

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p2

    invoke-direct/range {v0 .. v7}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 987
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 988
    int-to-float v1, p6

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    sub-float v1, p4, v1

    invoke-virtual {p1, p3, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 989
    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 990
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 991
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p4

    return v0
.end method

.method refit()V
    .registers 9

    .prologue
    .line 176
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->animating()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    .line 186
    :cond_15
    :goto_15
    return-void

    .line 177
    :cond_16
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 178
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    .line 179
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    .line 180
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->curArt:Ljava/lang/String;

    .line 181
    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$1;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->act:Landroid/app/Activity;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$1;-><init>(Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;Landroid/app/Activity;IILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-static {v7, v3, v0}, Lfr/testudo/spacecorsair/mod/ModV35;->buy(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ILfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    goto :goto_15
.end method

.method reload()V
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 100
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->summary()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rf:[Ljava/lang/String;

    .line 101
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 102
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    .line 103
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    .line 104
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    if-nez v0, :cond_2a

    :try_start_22
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getLocalizedLabel()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_2a} :catch_f5

    .line 105
    :cond_2a
    :goto_2a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->level()I

    move-result v3

    .line 106
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    if-nez v0, :cond_95

    .line 107
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_fc

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "emblem_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_51
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->emblem:Landroid/graphics/Bitmap;

    .line 109
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v0, :cond_95

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "crest_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->assetExists(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_95

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "crest_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->crest:Landroid/graphics/Bitmap;

    .line 111
    :cond_95
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-nez v0, :cond_100

    move v0, v1

    :goto_9a
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->form:I

    .line 112
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-nez v0, :cond_10d

    move-object v0, v2

    .line 113
    :goto_a1
    if-eqz v0, :cond_ab

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->curArt:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c2

    .line 114
    :cond_ab
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->curArt:Ljava/lang/String;

    .line 115
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    .line 116
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    if-nez v0, :cond_bd

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->stockBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    .line 117
    :cond_bd
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->cur:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->sampleWeld(Landroid/graphics/Bitmap;)V

    .line 119
    :cond_c2
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextAt:I

    .line 120
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextForm:I

    .line 121
    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextArt:Ljava/lang/String;

    .line 122
    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    .line 123
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v0, :cond_f4

    .line 124
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModV35;->nextForm(Ljava/lang/String;I)I

    move-result v0

    .line 125
    if-lez v0, :cond_f4

    .line 126
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextForm:I

    .line 127
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stageArt(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextArt:Ljava/lang/String;

    .line 128
    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextAt:I

    .line 129
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->nextArt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->next:Landroid/graphics/Bitmap;

    .line 132
    :cond_f4
    return-void

    .line 104
    :catch_f5
    move-exception v0

    const-string v0, ""

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->name:Ljava/lang/String;

    goto/16 :goto_2a

    .line 108
    :cond_fc
    const-string v0, "emblem_independent"

    goto/16 :goto_51

    .line 111
    :cond_100
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v4

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModV35;->form(Ljava/lang/String;I)I

    move-result v0

    goto :goto_9a

    .line 112
    :cond_10d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v4

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModV35;->stageArt(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a1
.end method

.method res(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 6

    .prologue
    .line 883
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->resCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->resCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 890
    :goto_10
    return-object v0

    .line 884
    :cond_11
    const/4 v0, 0x0

    .line 886
    :try_start_12
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 887
    if-eqz v1, :cond_2e

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_2d} :catch_34

    move-result-object v0

    .line 889
    :cond_2e
    :goto_2e
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->resCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 888
    :catch_34
    move-exception v1

    goto :goto_2e
.end method

.method sampleWeld(Landroid/graphics/Bitmap;)V
    .registers 14

    .prologue
    const/4 v11, 0x3

    const/4 v3, -0x1

    const/high16 v10, 0x3e800000    # 0.25f

    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 151
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    move v0, v1

    .line 152
    :goto_9
    if-ge v0, v11, :cond_20

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v2, v2, v0

    const v4, 0x3e99999a    # 0.3f

    aput v4, v2, v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v2, v2, v0

    const v4, 0x3f333333    # 0.7f

    aput v4, v2, v9

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 153
    :cond_20
    if-nez p1, :cond_23

    .line 168
    :cond_22
    return-void

    :cond_23
    move v5, v1

    .line 154
    :goto_24
    if-ge v5, v11, :cond_6a

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    int-to-float v2, v5

    mul-float/2addr v2, v10

    add-float/2addr v2, v10

    mul-float/2addr v0, v2

    float-to-int v6, v0

    move v0, v1

    move v2, v3

    move v4, v3

    .line 157
    :goto_33
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ge v0, v7, :cond_4a

    invoke-virtual {p1, v0, v6}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    ushr-int/lit8 v7, v7, 0x18

    const/16 v8, 0x80

    if-le v7, v8, :cond_47

    if-gez v4, :cond_46

    move v4, v0

    :cond_46
    move v2, v0

    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 158
    :cond_4a
    if-ltz v4, :cond_66

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v0, v0, v5

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    aput v4, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->edge:[[F

    aget-object v0, v0, v5

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    aput v2, v0, v9

    .line 154
    :cond_66
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_24

    :cond_6a
    move v0, v1

    .line 160
    :goto_6b
    const/16 v2, 0x258

    if-ge v0, v2, :cond_22

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weld:[[F

    array-length v3, v3

    if-ge v2, v3, :cond_22

    .line 161
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->rnd:Ljava/util/Random;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    .line 162
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    ushr-int/lit8 v4, v4, 0x18

    const/16 v5, 0xa0

    if-le v4, v5, :cond_b8

    .line 163
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weld:[[F

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    aget-object v4, v4, v5

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    aput v2, v4, v1

    .line 164
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weld:[[F

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    aget-object v2, v2, v4

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    aput v3, v2, v9

    .line 165
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->weldN:I

    .line 160
    :cond_b8
    add-int/lit8 v0, v0, 0x1

    goto :goto_6b
.end method

.method statIcon(Landroid/graphics/Canvas;FFFII)V
    .registers 15

    .prologue
    .line 805
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr v1, p6

    const/high16 v2, 0x40000000    # 2.0f

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 806
    new-instance v0, Landroid/graphics/RectF;

    add-float v1, p2, p4

    add-float v2, p3, p4

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40400000    # 3.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 807
    const/4 v0, 0x2

    if-eq p5, v0, :cond_2a

    const/4 v0, 0x3

    if-ne p5, v0, :cond_7c

    .line 808
    :cond_2a
    const-string v0, "ic_shield"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->res(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 809
    if-eqz v0, :cond_7c

    .line 810
    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p4

    .line 811
    const/4 v2, 0x0

    new-instance v3, Landroid/graphics/RectF;

    add-float v4, p2, v1

    add-float v5, p3, v1

    add-float v6, p2, p4

    sub-float/2addr v6, v1

    add-float v7, p3, p4

    sub-float v1, v7, v1

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->bp:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 812
    const/4 v0, 0x3

    if-ne p5, v0, :cond_7b

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, p4

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    const-string v0, "+"

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p4, v1

    add-float/2addr v1, p2

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const-string v3, "+"

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const v2, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 835
    :cond_7b
    :goto_7b
    return-void

    .line 816
    :cond_7c
    const/4 v0, 0x7

    if-ne p5, v0, :cond_89

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p6

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->hullPlate(Landroid/graphics/Canvas;FFFI)V

    goto :goto_7b

    .line 818
    :cond_89
    packed-switch p5, :pswitch_data_d8

    .line 830
    const-string v0, "\u25c6"

    .line 832
    :goto_8e
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p4

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 833
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, p6}, Landroid/text/TextPaint;->setColor(I)V

    .line 834
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p4, v1

    add-float/2addr v1, p2

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7b

    .line 819
    :pswitch_b6
    const-string v0, "\u25b2"

    goto :goto_8e

    .line 820
    :pswitch_b9
    const-string v0, "\u21bb"

    goto :goto_8e

    .line 821
    :pswitch_bc
    const-string v0, "\u25c9"

    goto :goto_8e

    .line 822
    :pswitch_bf
    const-string v0, "+"

    goto :goto_8e

    .line 823
    :pswitch_c2
    const-string v0, "\u25ba"

    goto :goto_8e

    .line 824
    :pswitch_c5
    const-string v0, "\u25a3"

    goto :goto_8e

    .line 825
    :pswitch_c8
    const-string v0, "\u271a"

    goto :goto_8e

    .line 826
    :pswitch_cb
    const-string v0, "\u25c8"

    goto :goto_8e

    .line 827
    :pswitch_ce
    const-string v0, "\u00bb"

    goto :goto_8e

    .line 828
    :pswitch_d1
    const-string v0, "\u21ba"

    goto :goto_8e

    .line 829
    :pswitch_d4
    const-string v0, "\u25ce"

    goto :goto_8e

    .line 818
    nop

    :pswitch_data_d8
    .packed-switch -0x1
        :pswitch_d4
        :pswitch_b6
        :pswitch_b9
        :pswitch_bc
        :pswitch_bf
        :pswitch_c2
        :pswitch_c5
        :pswitch_c8
        :pswitch_cb
        :pswitch_ce
        :pswitch_d1
    .end packed-switch
.end method

.method statRow(Landroid/graphics/Canvas;FFFFFILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .registers 27

    .prologue
    .line 754
    sub-float v1, p5, p6

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, p3

    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float v4, v1, v2

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p12

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->statIcon(Landroid/graphics/Canvas;FFFII)V

    .line 755
    add-float v1, p2, p6

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float v4, v1, v2

    .line 756
    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float v5, p3, v1

    const/16 v6, 0xd

    const/4 v7, -0x1

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p8

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 757
    const/high16 v1, 0x41c80000    # 25.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float v5, p3, v1

    const/16 v6, 0x8

    const v7, -0x807160

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p9

    invoke-virtual/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 758
    invoke-virtual/range {p10 .. p10}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_74

    .line 759
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41300000    # 11.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 760
    add-float v1, p2, p4

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    move-object/from16 v0, p10

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v8, v1, v2

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    add-float v9, p3, v1

    const/16 v10, 0xb

    move-object v5, p0

    move-object v6, p1

    move-object/from16 v7, p10

    move/from16 v11, p11

    invoke-virtual/range {v5 .. v11}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 762
    :cond_74
    if-gez p13, :cond_77

    .line 772
    :cond_76
    :goto_76
    return-void

    .line 763
    :cond_77
    add-float v1, p3, p5

    const/high16 v2, 0x40a00000    # 5.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    sub-float v5, v1, v2

    add-float v1, p2, p4

    sub-float v2, v1, v4

    .line 764
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v3, -0xe4d5c4

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 765
    add-float v6, p2, p4

    const/high16 v1, 0x40000000    # 2.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v3

    add-float v7, v5, v1

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 766
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    if-eqz p14, :cond_e5

    const v1, -0x1747b6

    :goto_a2
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 767
    move/from16 v0, p13

    int-to-float v1, v0

    mul-float/2addr v1, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v1, v3

    add-float v6, v4, v1

    const/high16 v1, 0x40000000    # 2.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v3

    add-float v7, v5, v1

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 768
    if-nez p14, :cond_76

    .line 769
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    const v3, -0x830074

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 770
    move/from16 v0, p13

    int-to-float v1, v0

    mul-float/2addr v1, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v1, v3

    add-float/2addr v1, v4

    add-int/lit8 v3, p13, 0x1

    int-to-float v3, v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    add-float v6, v4, v2

    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v2, v3

    add-float v7, v5, v2

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->p:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_76

    .line 766
    :cond_e5
    const v1, -0x952f01

    goto :goto_a2
.end method

.method stockBitmap()Landroid/graphics/Bitmap;
    .registers 3

    .prologue
    .line 144
    :try_start_0
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getDrawableId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_d} :catch_f

    move-result-object v0

    .line 146
    :goto_e
    return-object v0

    .line 145
    :catch_f
    move-exception v0

    .line 146
    const/4 v0, 0x0

    goto :goto_e
.end method

.method text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V
    .registers 10

    .prologue
    .line 978
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    int-to-float v1, p5

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dp:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 979
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p6}, Landroid/text/TextPaint;->setColor(I)V

    .line 980
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 981
    return-void
.end method

.method value(FI)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v4, 0x0

    const/4 v2, 0x1

    .line 839
    if-ne p2, v2, :cond_19

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.2f s"

    new-array v2, v2, [Ljava/lang/Object;

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 843
    :goto_18
    return-object v0

    .line 840
    :cond_19
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    .line 841
    :cond_3a
    const/high16 v0, 0x42c80000    # 100.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_51

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    .line 842
    :cond_51
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v0, v0

    .line 843
    const-wide/32 v2, 0xf4240

    cmp-long v2, v0, v2

    if-ltz v2, :cond_62

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->compact(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    :cond_62
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_18
.end method
