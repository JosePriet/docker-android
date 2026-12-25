.class Lfr/testudo/spacecorsair/mod/ModLaunch$2;
.super Landroid/view/View;
.source "ModLaunch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$scene:Lfr/testudo/spacecorsair/mod/ModScene;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;)V
    .registers 4

    .prologue
    .line 98
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    .line 100
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->getWidth()I

    move-result v7

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->getHeight()I

    move-result v8

    .line 101
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9}, Landroid/graphics/Paint;-><init>()V

    .line 102
    new-instance v0, Landroid/graphics/RadialGradient;

    int-to-float v1, v7

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v2

    int-to-float v2, v8

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    int-to-float v3, v7

    const v4, 0x3f07ae14    # 0.53f

    mul-float/2addr v3, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    .line 103
    invoke-virtual {v4}, Lfr/testudo/spacecorsair/mod/ModScene;->tint()I

    move-result v4

    const v5, 0xffffff

    and-int/2addr v4, v5

    const/high16 v5, 0x59000000

    or-int/2addr v4, v5

    const v5, -0xfaf4ea

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 102
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 104
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 105
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 106
    const v0, -0x6f1f1001

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 107
    new-instance v1, Ljava/util/Random;

    const-wide/16 v2, 0x60

    invoke-direct {v1, v2, v3}, Ljava/util/Random;-><init>(J)V

    .line 108
    const/4 v0, 0x0

    :goto_4a
    const/16 v2, 0xa4

    if-ge v0, v2, :cond_71

    .line 109
    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v2

    int-to-float v3, v7

    mul-float/2addr v2, v3

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v3

    int-to-float v4, v8

    mul-float/2addr v3, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$2;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModLaunch;->density:F

    const v5, 0x3e75c28f    # 0.24f

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v6

    const v10, 0x3f0ccccd    # 0.55f

    mul-float/2addr v6, v10

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    invoke-virtual {p1, v2, v3, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_4a

    .line 110
    :cond_71
    return-void
.end method
