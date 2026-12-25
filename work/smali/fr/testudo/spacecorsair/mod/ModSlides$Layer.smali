.class final Lfr/testudo/spacecorsair/mod/ModSlides$Layer;
.super Landroid/view/View;
.source "ModSlides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModSlides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Layer"
.end annotation


# instance fields
.field bg:Landroid/graphics/Bitmap;

.field cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

.field fadeFrom:J

.field fg:Landroid/graphics/Bitmap;

.field final firstBoot:Z

.field final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;"
        }
    .end annotation
.end field

.field loading:I

.field old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

.field oldBg:Landroid/graphics/Bitmap;

.field oldFg:Landroid/graphics/Bitmap;

.field final page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

.field final pageId:I

.field final paint:Landroid/graphics/Paint;

.field final rng:Ljava/util/Random;

.field final seen:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field shownAt:J

.field final text:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lfr/testudo/spacecorsair/mod/ModLaunchPanel;",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 229
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {p0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 220
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->rng:Ljava/util/Random;

    .line 221
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    .line 222
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    .line 230
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    .line 231
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pageId:I

    .line 232
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    .line 233
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 234
    const-string v3, "slidesFirstDone"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_47

    :goto_33
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->firstBoot:Z

    .line 235
    const-string v0, "slidesSeen"

    const-string v1, ""

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->split(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    .line 236
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->advance()V

    .line 237
    return-void

    :cond_47
    move v0, v1

    .line 234
    goto :goto_33
.end method


# virtual methods
.method advance()V
    .registers 6

    .prologue
    .line 242
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->firstBoot:Z

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->rng:Ljava/util/Random;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModSlides;->next(Ljava/util/List;ZLjava/util/Set;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Ljava/util/Random;)Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    move-result-object v0

    .line 243
    if-nez v0, :cond_11

    .line 261
    :goto_10
    return-void

    .line 245
    :cond_11
    :try_start_11
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "slidesFirstDone"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "slidesSeen"

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModSlides;->join(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_33} :catch_51

    .line 247
    :goto_33
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->loading:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->loading:I

    .line 248
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 249
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    invoke-direct {v4, p0, v0, v2, v1}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;-><init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/content/Context;I)V

    const-string v0, "launch-slide"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_10

    .line 246
    :catch_51
    move-exception v1

    goto :goto_33
.end method

.method drawSlide(Landroid/graphics/Canvas;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V
    .registers 20

    .prologue
    .line 290
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getWidth()I

    move-result v7

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getHeight()I

    move-result v8

    .line 291
    int-to-float v1, v7

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr v2, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v11, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    .line 292
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 293
    if-eqz p4, :cond_64

    .line 294
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v2, v1

    int-to-float v3, v8

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 295
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v4

    .line 296
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 297
    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v6, v8

    invoke-virtual {p1, v4, v5, v2, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 298
    const/4 v4, 0x0

    new-instance v5, Landroid/graphics/RectF;

    sub-float v6, v2, v3

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    int-to-float v9, v8

    sub-float/2addr v9, v1

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    add-float/2addr v3, v2

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v3, v10

    int-to-float v10, v8

    add-float/2addr v1, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v1, v10

    invoke-direct {v5, v6, v9, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p4

    invoke-virtual {p1, v0, v4, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 299
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 301
    :cond_64
    if-eqz p3, :cond_b9

    .line 302
    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    int-to-float v3, v8

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 303
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v1, v3

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 304
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v4

    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v4, v2

    int-to-float v5, v8

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    .line 305
    const/4 v6, 0x0

    new-instance v9, Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v3, v10

    sub-float v10, v4, v10

    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v1, v12

    sub-float v12, v5, v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v3, v13

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v1, v5

    invoke-direct {v9, v10, v12, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p3

    invoke-virtual {p1, v0, v6, v9, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 308
    :cond_b9
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    const v3, -0xffaf4ea

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 309
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    move/from16 v0, p5

    mul-int/lit16 v4, v0, 0xf0

    div-int/lit16 v4, v4, 0xff

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 310
    const/4 v3, 0x0

    int-to-float v4, v7

    int-to-float v5, v8

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 311
    invoke-virtual/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->tint()I

    move-result v9

    .line 312
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 313
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 314
    const/4 v3, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v11

    add-float v4, v2, v1

    int-to-float v5, v8

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 315
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v12

    .line 316
    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v11

    add-float v4, v2, v1

    int-to-float v1, v7

    sub-float/2addr v1, v4

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v11

    sub-float v6, v1, v2

    .line 317
    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v1, v11

    cmpg-float v1, v6, v1

    if-gez v1, :cond_110

    .line 336
    :goto_10f
    return-void

    .line 318
    :cond_110
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 319
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, v11

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 320
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/16 v2, -0x3197

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 321
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 322
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, v11

    int-to-float v2, v8

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 323
    const-string v2, "SPACE CORSAIR"

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 324
    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v2, v11

    add-float v5, v1, v2

    .line 325
    move-object/from16 v0, p2

    invoke-virtual {v0, v12}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->factionName(Z)Ljava/lang/String;

    move-result-object v1

    .line 326
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_18b

    .line 327
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v3, "sans-serif-condensed"

    const/4 v7, 0x0

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 328
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v11

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 329
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {v2, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 330
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 331
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v6, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 332
    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v11

    add-float/2addr v5, v1

    .line 334
    :cond_18b
    move-object/from16 v0, p2

    invoke-virtual {v0, v12}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->title(Z)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x16

    const v8, -0x120a01

    const/4 v9, 0x1

    move-object v1, p0

    move-object v2, p1

    move/from16 v10, p5

    invoke-virtual/range {v1 .. v10}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIII)F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v11

    add-float v5, v1, v2

    .line 335
    move-object/from16 v0, p2

    invoke-virtual {v0, v12}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->lore(Z)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xf

    const v8, -0x4c4137

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move/from16 v10, p5

    invoke-virtual/range {v1 .. v10}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIII)F

    goto/16 :goto_10f
.end method

.method live()Z
    .registers 3

    .prologue
    .line 239
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pageId:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    .line 280
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-nez v0, :cond_8

    .line 287
    :cond_7
    :goto_7
    return-void

    .line 281
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 282
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fadeFrom:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_43

    move v6, v7

    .line 283
    :goto_15
    cmpg-float v0, v6, v7

    if-gez v0, :cond_50

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-eqz v0, :cond_50

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldFg:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldBg:Landroid/graphics/Bitmap;

    const/16 v5, 0xff

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->drawSlide(Landroid/graphics/Canvas;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V

    .line 285
    :goto_2a
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fg:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->bg:Landroid/graphics/Bitmap;

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, v6

    float-to-int v5, v0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->drawSlide(Landroid/graphics/Canvas;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V

    .line 286
    cmpg-float v0, v6, v7

    if-gez v0, :cond_7

    const-wide/16 v0, 0x18

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->postInvalidateDelayed(J)V

    goto :goto_7

    .line 282
    :cond_43
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fadeFrom:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x43af0000    # 350.0f

    div-float/2addr v0, v1

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    move v6, v0

    goto :goto_15

    .line 284
    :cond_50
    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldBg:Landroid/graphics/Bitmap;

    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldFg:Landroid/graphics/Bitmap;

    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    goto :goto_2a
.end method

.method para(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIII)F
    .registers 19

    .prologue
    .line 339
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v2, "sans-serif-condensed"

    move/from16 v0, p8

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 340
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    int-to-float v2, p6

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 341
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p7

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 342
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p9

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 343
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    float-to-int v4, p5

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const v6, 0x3f8ccccd    # 1.1f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p2

    invoke-direct/range {v1 .. v8}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 344
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, p4

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    float-to-int v2, v2

    .line 345
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 346
    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 347
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v3, v4, p5, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 348
    invoke-virtual {v1, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 349
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 350
    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, p4

    return v1
.end method

.method show(Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 10

    .prologue
    .line 264
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fg:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldFg:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->bg:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldBg:Landroid/graphics/Bitmap;

    .line 265
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fg:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->bg:Landroid/graphics/Bitmap;

    .line 266
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 267
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-nez v0, :cond_3b

    const-wide/16 v0, 0x0

    :goto_1c
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fadeFrom:J

    .line 268
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->shownAt:J

    .line 269
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->invalidate()V

    .line 270
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3a

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;-><init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;)V

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->seconds:I

    int-to-long v2, v1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {p0, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 277
    :cond_3a
    return-void

    :cond_3b
    move-wide v0, v2

    .line 267
    goto :goto_1c
.end method
