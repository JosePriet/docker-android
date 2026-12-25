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

.field pending:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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
    .registers 9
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

    .line 233
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {p0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 224
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->rng:Ljava/util/Random;

    .line 225
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    .line 226
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    .line 234
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    .line 235
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pageId:I

    .line 236
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    .line 237
    const-class v2, Lfr/testudo/spacecorsair/mod/ModSlides;

    monitor-enter v2

    .line 238
    :try_start_28
    # getter for: Lfr/testudo/spacecorsair/mod/ModSlides;->sessionSeen:Ljava/util/Set;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSlides;->access$000()Ljava/util/Set;

    move-result-object v3

    if-nez v3, :cond_4f

    .line 239
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 240
    const-string v4, "slidesFirstDone"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_60

    :goto_3d
    # setter for: Lfr/testudo/spacecorsair/mod/ModSlides;->sessionFirst:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->access$102(Z)Z

    .line 241
    const-string v0, "slidesSeen"

    const-string v1, ""

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->split(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    # setter for: Lfr/testudo/spacecorsair/mod/ModSlides;->sessionSeen:Ljava/util/Set;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->access$002(Ljava/util/Set;)Ljava/util/Set;

    .line 243
    :cond_4f
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_28 .. :try_end_50} :catchall_62

    .line 244
    # getter for: Lfr/testudo/spacecorsair/mod/ModSlides;->sessionFirst:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSlides;->access$100()Z

    move-result v0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->firstBoot:Z

    .line 245
    # getter for: Lfr/testudo/spacecorsair/mod/ModSlides;->sessionSeen:Ljava/util/Set;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSlides;->access$000()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    .line 246
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->advance()V

    .line 247
    return-void

    :cond_60
    move v0, v1

    .line 240
    goto :goto_3d

    .line 243
    :catchall_62
    move-exception v0

    :try_start_63
    monitor-exit v2
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_62

    throw v0
.end method


# virtual methods
.method advance()V
    .registers 6

    .prologue
    .line 252
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 253
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->firstBoot:Z

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->rng:Ljava/util/Random;

    invoke-static {v1, v2, v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModSlides;->next(Ljava/util/List;ZLjava/util/Set;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Ljava/util/Random;)Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    move-result-object v1

    .line 254
    if-nez v1, :cond_16

    .line 270
    :goto_15
    return-void

    .line 255
    :cond_16
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pending:Ljava/util/Set;

    .line 256
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->loading:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->loading:I

    .line 257
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 258
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    invoke-direct {v4, p0, v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;-><init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/content/Context;I)V

    const-string v0, "launch-slide"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 269
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_15
.end method

.method drawSlide(Landroid/graphics/Canvas;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V
    .registers 20

    .prologue
    .line 309
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getWidth()I

    move-result v9

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->getHeight()I

    move-result v10

    .line 310
    int-to-float v1, v9

    const v2, 0x3f266666    # 0.65f

    mul-float v11, v1, v2

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v12, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    .line 311
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 312
    if-eqz p4, :cond_65

    .line 313
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v11, v1

    int-to-float v2, v10

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 314
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    .line 315
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 316
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v10

    invoke-virtual {p1, v3, v4, v11, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 317
    const/4 v3, 0x0

    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v11, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    int-to-float v6, v10

    sub-float/2addr v6, v1

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v2, v11

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v2, v7

    int-to-float v7, v10

    add-float/2addr v1, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v1, v7

    invoke-direct {v4, v5, v6, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p4

    invoke-virtual {p1, v0, v3, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 318
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 320
    :cond_65
    if-eqz p3, :cond_ba

    .line 321
    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v11

    int-to-float v2, v10

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 322
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v1, v2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 323
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr v3, v11

    int-to-float v4, v10

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    .line 324
    const/4 v5, 0x0

    new-instance v6, Landroid/graphics/RectF;

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v2, v7

    sub-float v7, v3, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v1, v8

    sub-float v8, v4, v8

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v2, v13

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr v1, v4

    invoke-direct {v6, v7, v8, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p3

    invoke-virtual {p1, v0, v5, v6, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 327
    :cond_ba
    iget-object v13, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, v9

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v5

    const/4 v5, 0x0

    const v6, -0x1ffaf4ea

    const v7, 0x50b16

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 328
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 329
    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v1, v9

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v1

    int-to-float v5, v10

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 330
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 332
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    const v2, -0xffaf4ea

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    move/from16 v0, p5

    mul-int/lit16 v3, v0, 0xf0

    div-int/lit16 v3, v3, 0xff

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 334
    const/4 v3, 0x0

    int-to-float v4, v9

    int-to-float v5, v10

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 335
    invoke-virtual/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->tint()I

    move-result v7

    .line 336
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 338
    const/4 v3, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v12

    add-float v4, v11, v1

    int-to-float v5, v10

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 339
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v13

    .line 340
    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v12

    add-float v4, v11, v1

    int-to-float v1, v9

    sub-float/2addr v1, v4

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v12

    sub-float v6, v1, v2

    .line 341
    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v1, v12

    cmpg-float v1, v6, v1

    if-gez v1, :cond_148

    .line 360
    :goto_147
    return-void

    .line 342
    :cond_148
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 343
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, v12

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 344
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/16 v2, -0x3197

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 345
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 346
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, v12

    int-to-float v2, v10

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 347
    const-string v2, "SPACE CORSAIR"

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 348
    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v2, v12

    add-float v5, v1, v2

    .line 349
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->factionName(Z)Ljava/lang/String;

    move-result-object v1

    .line 350
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c3

    .line 351
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v3, "sans-serif-condensed"

    const/4 v8, 0x0

    invoke-static {v3, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 352
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v12

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 353
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 354
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 355
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v6, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 356
    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v12

    add-float/2addr v5, v1

    .line 358
    :cond_1c3
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->title(Z)Ljava/lang/String;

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

    mul-float/2addr v2, v12

    add-float v5, v1, v2

    .line 359
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->lore(Z)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xf

    const v8, -0x4c4137

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move/from16 v10, p5

    invoke-virtual/range {v1 .. v10}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->para(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIII)F

    goto/16 :goto_147
.end method

.method live()Z
    .registers 3

    .prologue
    .line 249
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

    .line 299
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-nez v0, :cond_8

    .line 306
    :cond_7
    :goto_7
    return-void

    .line 300
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 301
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fadeFrom:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_43

    move v6, v7

    .line 302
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

    .line 304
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

    .line 305
    cmpg-float v0, v6, v7

    if-gez v0, :cond_7

    const-wide/16 v0, 0x18

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->postInvalidateDelayed(J)V

    goto :goto_7

    .line 301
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

    .line 303
    :cond_50
    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldBg:Landroid/graphics/Bitmap;

    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldFg:Landroid/graphics/Bitmap;

    iput-object v8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    goto :goto_2a
.end method

.method para(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIII)F
    .registers 19

    .prologue
    .line 363
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    const-string v2, "sans-serif-condensed"

    move/from16 v0, p8

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 364
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    int-to-float v2, p6

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 365
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p7

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 366
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    move/from16 v0, p9

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 367
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->text:Landroid/text/TextPaint;

    float-to-int v4, p5

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const v6, 0x3f8ccccd    # 1.1f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p2

    invoke-direct/range {v1 .. v8}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 368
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

    .line 369
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 370
    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 371
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v3, v4, p5, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 372
    invoke-virtual {v1, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 373
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 374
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
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 273
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pending:Ljava/util/Set;

    if-eqz v0, :cond_61

    .line 274
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 275
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pending:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pending:Ljava/util/Set;

    .line 278
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v2

    :goto_1c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->first:Z

    if-eqz v5, :cond_9f

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9f

    move v0, v3

    :goto_37
    move v1, v0

    goto :goto_1c

    .line 280
    :cond_39
    :try_start_39
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "slidesFirstDone"

    if-nez v1, :cond_4d

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->firstBoot:Z

    if-nez v1, :cond_4e

    :cond_4d
    move v3, v2

    :cond_4e
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "slidesSeen"

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->seen:Ljava/util/Set;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModSlides;->join(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_61} :catch_9d

    .line 283
    :cond_61
    :goto_61
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fg:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldFg:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->bg:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->oldBg:Landroid/graphics/Bitmap;

    .line 284
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->cur:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fg:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->bg:Landroid/graphics/Bitmap;

    .line 285
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 286
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->old:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-nez v0, :cond_9b

    const-wide/16 v0, 0x0

    :goto_7d
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->fadeFrom:J

    .line 287
    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->shownAt:J

    .line 288
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->invalidate()V

    .line 289
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_9a

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;-><init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;)V

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->seconds:I

    int-to-long v2, v1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {p0, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 296
    :cond_9a
    return-void

    :cond_9b
    move-wide v0, v4

    .line 286
    goto :goto_7d

    .line 281
    :catch_9d
    move-exception v0

    goto :goto_61

    :cond_9f
    move v0, v1

    goto :goto_37
.end method
