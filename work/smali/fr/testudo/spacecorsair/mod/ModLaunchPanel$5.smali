.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;
.super Landroid/view/View;
.source "ModLaunchPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->warp(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final start:J

.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

.field final synthetic val$p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Landroid/content/Context;Landroid/graphics/Paint;)V
    .registers 6

    .prologue
    .line 153
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->val$p:Landroid/graphics/Paint;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 167
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->start:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const/high16 v3, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 155
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->start:J

    sub-long/2addr v0, v4

    long-to-float v0, v0

    const v1, 0x44228000    # 650.0f

    div-float/2addr v0, v1

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 156
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 157
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->val$p:Landroid/graphics/Paint;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 158
    const/4 v0, 0x0

    move v6, v0

    :goto_33
    const/16 v0, 0x54

    if-ge v6, v0, :cond_8a

    .line 159
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3d23d70a    # 0.04f

    rem-int/lit8 v3, v6, 0xd

    int-to-float v3, v3

    const v4, 0x3c75c28f    # 0.015f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    mul-float v3, v7, v7

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    mul-float/2addr v1, v0

    .line 160
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->val$p:Landroid/graphics/Paint;

    rem-int/lit8 v0, v6, 0x7

    if-nez v0, :cond_86

    const/16 v0, -0x3197

    :goto_57
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 161
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->val$p:Landroid/graphics/Paint;

    const/high16 v3, 0x435c0000    # 220.0f

    sub-float v4, v8, v7

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 162
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3ca3d70a    # 0.02f

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    mul-float/2addr v0, v3

    add-float v3, v1, v0

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->val$p:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 163
    const v0, 0x43098000    # 137.5f

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 158
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_33

    .line 160
    :cond_86
    const v0, -0x8b2901

    goto :goto_57

    .line 165
    :cond_8a
    cmpg-float v0, v7, v8

    if-gez v0, :cond_93

    const-wide/16 v0, 0x18

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;->postInvalidateDelayed(J)V

    .line 166
    :cond_93
    return-void
.end method
