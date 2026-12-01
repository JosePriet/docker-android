.class final Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;
.super Landroid/view/View;
.source "ModSkill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModSkill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SkillButton"
.end annotation


# instance fields
.field private final d:F

.field private frac:F

.field private final icons:[Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private sec:I

.field private skill:I

.field private st:I

.field private final tried:[Z


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .registers 6

    .prologue
    const/4 v2, -0x1

    .line 771
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 763
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    .line 764
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    .line 765
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->ICON:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->icons:[Landroid/graphics/Bitmap;

    .line 766
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSkill;->ICON:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->tried:[Z

    .line 767
    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->sec:I

    .line 768
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    .line 772
    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    .line 773
    const-string v0, "Skill"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 774
    return-void
.end method

.method private icon(I)Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 783
    if-ltz p1, :cond_8

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->ICON:[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_9

    .line 796
    :cond_8
    :goto_8
    return-object v0

    .line 784
    :cond_9
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->tried:[Z

    aget-boolean v1, v1, p1

    if-nez v1, :cond_2d

    .line 785
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->tried:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p1

    .line 788
    :try_start_14
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSkill;->ICON:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModArt;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 789
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->icons:[Landroid/graphics/Bitmap;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, p1
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_28} :catch_32
    .catchall {:try_start_14 .. :try_end_28} :catchall_40

    .line 793
    if-eqz v0, :cond_2d

    :try_start_2a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_2d} :catch_47

    .line 796
    :cond_2d
    :goto_2d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->icons:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    goto :goto_8

    .line 790
    :catch_32
    move-exception v1

    .line 791
    :try_start_33
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->icons:[Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    aput-object v2, v1, p1
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_40

    .line 793
    if-eqz v0, :cond_2d

    :try_start_3a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_2d

    :catch_3e
    move-exception v0

    goto :goto_2d

    :catchall_40
    move-exception v1

    if-eqz v0, :cond_46

    :try_start_43
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_46} :catch_49

    .line 794
    :cond_46
    :goto_46
    throw v1

    .line 793
    :catch_47
    move-exception v0

    goto :goto_2d

    :catch_49
    move-exception v0

    goto :goto_46
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/4 v9, 0x0

    const/high16 v8, 0x43b40000    # 360.0f

    const/high16 v6, 0x437f0000    # 255.0f

    const/4 v4, 0x1

    const/high16 v13, 0x40400000    # 3.0f

    .line 801
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    if-gez v0, :cond_d

    .line 843
    :goto_c
    return-void

    .line 802
    :cond_d
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->getWidth()I

    move-result v0

    int-to-float v11, v0

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->getHeight()I

    move-result v0

    int-to-float v12, v0

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v0, v13

    .line 803
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSkill;->COL:[[F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    aget-object v1, v1, v2

    .line 804
    aget v2, v1, v9

    mul-float/2addr v2, v6

    float-to-int v2, v2

    aget v3, v1, v4

    mul-float/2addr v3, v6

    float-to-int v3, v3

    const/4 v5, 0x2

    aget v1, v1, v5

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    .line 805
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    sub-float v2, v11, v0

    sub-float v3, v12, v0

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 806
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 807
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const v1, -0x4fefe7e0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 808
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 809
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->icon(I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 810
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    if-nez v0, :cond_136

    move v1, v4

    .line 811
    :goto_5b
    if-eqz v2, :cond_88

    .line 812
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    if-nez v1, :cond_66

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    const/4 v5, 0x3

    if-eq v0, v5, :cond_139

    :cond_66
    const/16 v0, 0xff

    :goto_68
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 813
    new-instance v0, Landroid/graphics/RectF;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 814
    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v3, v13

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v5, v13

    invoke-virtual {v0, v3, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 815
    const/4 v3, 0x0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 816
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 818
    :cond_88
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 819
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_13d

    .line 821
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 822
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x67000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 823
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    const/high16 v0, -0x3d4c0000    # -90.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    mul-float/2addr v2, v8

    add-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    sub-float/2addr v0, v3

    mul-float v3, v8, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 824
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 825
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v1, v13

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 826
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const v1, -0xb5aaa0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 827
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 828
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 829
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    const/high16 v7, -0x3d4c0000    # -90.0f

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    mul-float/2addr v8, v0

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 830
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 831
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 832
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 833
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41700000    # 15.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 834
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 835
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v1, v13

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, -0x1000000

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 836
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->sec:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v11, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v12, v2

    const/high16 v3, 0x40a00000    # 5.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 837
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto/16 :goto_c

    :cond_136
    move v1, v9

    .line 810
    goto/16 :goto_5b

    .line 812
    :cond_139
    const/16 v0, 0x8c

    goto/16 :goto_68

    .line 839
    :cond_13d
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    if-eqz v1, :cond_157

    const/high16 v0, 0x40600000    # 3.5f

    :goto_143
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->d:F

    mul-float/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 840
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 841
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_c

    .line 839
    :cond_157
    const/high16 v0, 0x40a00000    # 5.0f

    goto :goto_143
.end method

.method update(IIFI)V
    .registers 7

    .prologue
    .line 777
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    if-ne p1, v0, :cond_1c

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    if-ne p2, v0, :cond_1c

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    sub-float v0, p3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->sec:I

    if-ne p4, v0, :cond_1c

    .line 780
    :goto_1b
    return-void

    .line 778
    :cond_1c
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->skill:I

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->st:I

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->frac:F

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->sec:I

    .line 779
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->invalidate()V

    goto :goto_1b
.end method
