.class Lfr/testudo/spacecorsair/mod/ModTestKit$1;
.super Ljava/lang/Object;
.source "ModTestKit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModTestKit;->show(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 354
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$s:Ljava/lang/String;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/high16 v5, 0x40c00000    # 6.0f

    const/high16 v6, 0x40800000    # 4.0f

    .line 357
    :try_start_4
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$s:Ljava/lang/String;

    if-nez v0, :cond_25

    .line 358
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    if-eqz v0, :cond_21

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_21

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 359
    :cond_21
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    .line 381
    :cond_24
    :goto_24
    return-void

    .line 362
    :cond_25
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    if-eqz v0, :cond_3b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$a:Landroid/app/Activity;

    if-ne v0, v1, :cond_3b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_a3

    .line 363
    :cond_3b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 364
    if-eqz v0, :cond_24

    .line 365
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    .line 366
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 367
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    const/high16 v2, -0x67000000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 369
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 370
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 371
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    mul-float v3, v5, v1

    float-to-int v3, v3

    mul-float v4, v6, v1

    float-to-int v4, v4

    mul-float/2addr v5, v1

    float-to-int v5, v5

    mul-float/2addr v6, v1

    float-to-int v6, v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 372
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/16 v5, 0x33

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 374
    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v1

    float-to-int v3, v3

    const/high16 v4, 0x42700000    # 60.0f

    mul-float/2addr v1, v4

    float-to-int v1, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 375
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    :cond_a3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->view:Landroid/widget/TextView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTestKit$1;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_aa} :catch_ac

    goto/16 :goto_24

    .line 378
    :catch_ac
    move-exception v0

    .line 379
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "show "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_24
.end method
