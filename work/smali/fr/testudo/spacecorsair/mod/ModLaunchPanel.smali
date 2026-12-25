.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel;
.super Landroid/app/Dialog;
.source "ModLaunchPanel.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field static final BLUE:I = -0x8b2901

.field static final GOLD:I = -0x3197

.field static final INK:I = -0xfaf4ea

.field static final WHITE:I = -0x120a01


# instance fields
.field final a:Landroid/app/Activity;

.field artRequest:I

.field final body:Landroid/widget/LinearLayout;

.field final density:F

.field disposed:Z

.field final image:Landroid/widget/ImageView;

.field page:I

.field final root:Landroid/widget/FrameLayout;

.field final scroll:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 5

    .prologue
    const/4 v2, 0x1

    .line 24
    const v0, 0x103000a

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 25
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    .line 26
    invoke-virtual {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->setOwnerActivity(Landroid/app/Activity;)V

    .line 27
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->setCancelable(Z)V

    .line 28
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    .line 29
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    .line 30
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    const v1, -0xfaf4ea

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 31
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    .line 32
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 33
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->scroll:Landroid/widget/ScrollView;

    .line 34
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    .line 35
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 36
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 37
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v0

    .line 38
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 39
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 40
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 41
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->setContentView(Landroid/view/View;)V

    .line 42
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;)V

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 45
    return-void
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 47
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_7

    :goto_6
    return-object p1

    :cond_7
    move-object p1, p0

    goto :goto_6
.end method


# virtual methods
.method action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 7

    .prologue
    const/16 v2, 0x11

    .line 99
    if-eqz p3, :cond_2f

    const v0, -0xfaf4ea

    :goto_7
    invoke-virtual {p0, p2, v2, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 100
    invoke-virtual {p0, v1, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->bind(Landroid/view/View;Ljava/lang/String;)V

    .line 101
    if-eqz p3, :cond_33

    const/16 v0, -0x3197

    :goto_12
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 102
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 103
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 104
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x7

    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 105
    return-object v1

    .line 99
    :cond_2f
    const v0, -0x120a01

    goto :goto_7

    .line 101
    :cond_33
    const v0, -0x14ebd4bd

    goto :goto_12
.end method

.method animate(ILjava/lang/String;)V
    .registers 6

    .prologue
    .line 118
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    .line 119
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;

    invoke-direct {v2, p0, v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;IILjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 133
    return-void
.end method

.method art(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 138
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    .line 139
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->artRequest:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->artRequest:I

    .line 140
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    invoke-direct {v3, p0, p1, v1, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Ljava/lang/String;II)V

    const-string v0, "launch-art"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 147
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 148
    return-void
.end method

.method bind(Landroid/view/View;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 109
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    .line 110
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 111
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;

    invoke-direct {v1, p0, v0, p2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;ILjava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    return-void
.end method

.method closePage()V
    .registers 3

    .prologue
    .line 69
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->disposed:Z

    if-eqz v0, :cond_5

    .line 72
    :goto_4
    return-void

    .line 70
    :cond_5
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 71
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->disposed:Z

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4
.end method

.method dp(I)I
    .registers 4

    .prologue
    .line 48
    int-to-float v0, p1

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method frame(II)V
    .registers 3

    .prologue
    .line 136
    return-void
.end method

.method go(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 74
    return-void
.end method

.method gone()Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 50
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x1

    .line 54
    :cond_a
    :goto_a
    return v0

    .line 51
    :cond_b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_a

    .line 52
    :try_start_11
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-class v2, Landroid/app/Activity;

    const-string v3, "isDestroyed"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_2a} :catch_2c

    move-result v0

    goto :goto_a

    .line 53
    :catch_2c
    move-exception v1

    goto :goto_a
.end method

.method leave()V
    .registers 1

    .prologue
    .line 73
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->closePage()V

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dismiss()V

    return-void
.end method

.method line(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/4 v2, 0x4

    const/4 v3, 0x0

    .line 88
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 89
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 90
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 91
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v1

    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 94
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    return-object v0
.end method

.method live(I)Z
    .registers 3

    .prologue
    .line 67
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->disposed:Z

    if-nez v0, :cond_18

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    if-ne p1, v0, :cond_18

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 61
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 60
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->leave()V

    :cond_7
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 64
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 63
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 66
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 62
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 65
    return-void
.end method

.method reset()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v6, -0x1

    .line 76
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->page:I

    .line 77
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 78
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 79
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 80
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 81
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 82
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 83
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    div-int/lit8 v4, v0, 0x2

    const/4 v5, 0x5

    invoke-direct {v3, v4, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    mul-int/lit8 v0, v0, 0x37

    div-int/lit8 v0, v0, 0x64

    invoke-direct {v3, v0, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    return-void
.end method

.method public show()V
    .registers 2

    .prologue
    .line 57
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 58
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 59
    return-void
.end method

.method step(II)I
    .registers 4

    .prologue
    .line 135
    add-int v0, p1, p2

    return v0
.end method

.method warp(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 151
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->reset()V

    .line 152
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 153
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-direct {v2, p0, v3, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$5;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Landroid/content/Context;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 169
    const/16 v0, 0x28a

    invoke-virtual {p0, v0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->animate(ILjava/lang/String;)V

    .line 170
    return-void
.end method
