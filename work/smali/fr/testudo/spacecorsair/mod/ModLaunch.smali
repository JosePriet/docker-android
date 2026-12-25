.class final Lfr/testudo/spacecorsair/mod/ModLaunch;
.super Lfr/testudo/spacecorsair/mod/ModLaunchPanel;
.source "ModLaunch.java"


# static fields
.field static final OFFLINE_MS:I = 0x1770

.field static final SPLASH:I = 0x7d0


# instance fields
.field activating:Z

.field activationPage:I

.field private caption:Landroid/widget/TextView;

.field private captionLore:Landroid/widget/TextView;

.field private catalog:Lfr/testudo/spacecorsair/mod/ModCovers;

.field private coop:Z

.field private cover:Landroid/graphics/Bitmap;

.field private current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

.field private manual:Z

.field private noticeOpen:Z

.field private onTitle:Z

.field private packBar:Landroid/widget/ProgressBar;

.field private panoramic:Z

.field private picker:Z

.field private plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

.field private preview:I

.field private previewArt:Landroid/graphics/Bitmap;

.field private previewWide:Z

.field private progress:Landroid/widget/TextView;

.field private required:Z

.field private skip:Landroid/widget/TextView;

.field private splashTime:I

.field private totalBar:Landroid/widget/ProgressBar;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;-><init>(Landroid/app/Activity;)V

    .line 400
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    .line 27
    return-void
.end method

.method static synthetic access$000(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->caption:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->captionLore:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1002(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z
    .registers 2

    .prologue
    .line 14
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->panoramic:Z

    return p1
.end method

.method static synthetic access$1102(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 14
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewArt:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1202(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z
    .registers 2

    .prologue
    .line 14
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewWide:Z

    return p1
.end method

.method static synthetic access$200(Lfr/testudo/spacecorsair/mod/ModLaunch;)Z
    .registers 2

    .prologue
    .line 14
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z

    return v0
.end method

.method static synthetic access$202(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z
    .registers 2

    .prologue
    .line 14
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z

    return p1
.end method

.method static synthetic access$300(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    return-object v0
.end method

.method static synthetic access$302(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    .registers 2

    .prologue
    .line 14
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    return-object p1
.end method

.method static synthetic access$400(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$500(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/ProgressBar;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->packBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$600(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/ProgressBar;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->totalBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$702(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModCovers;)Lfr/testudo/spacecorsair/mod/ModCovers;
    .registers 2

    .prologue
    .line 14
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->catalog:Lfr/testudo/spacecorsair/mod/ModCovers;

    return-object p1
.end method

.method static synthetic access$800(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    .registers 2

    .prologue
    .line 14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    return-object v0
.end method

.method static synthetic access$802(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    .registers 2

    .prologue
    .line 14
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    return-object p1
.end method

.method static synthetic access$902(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 14
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->cover:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static insufficient(JJ)Z
    .registers 6

    .prologue
    .line 91
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_c

    cmp-long v0, p0, p2

    if-gez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static percent(JJ)I
    .registers 12

    .prologue
    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    .line 93
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_a

    const/4 v0, 0x0

    :goto_9
    return v0

    :cond_a
    const-wide/16 v0, 0x0

    long-to-double v2, p0

    mul-double/2addr v2, v6

    long-to-double v4, p2

    div-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int v0, v0

    goto :goto_9
.end method

.method static skippable(I)Z
    .registers 2

    .prologue
    .line 44
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method


# virtual methods
.method apply()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 418
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    .line 419
    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activating:Z

    .line 420
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    aget-object v0, v0, v2

    .line 421
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 422
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    .line 423
    invoke-virtual {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->status(Lfr/testudo/spacecorsair/mod/ModScene;Z)Landroid/widget/ProgressBar;

    .line 424
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    const-string v1, "Loading installed content\u2026"

    const-string v2, "Cargando el contenido instalado\u2026"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    const/16 v0, 0x1f4

    const-string v1, "activate"

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->animate(ILjava/lang/String;)V

    .line 426
    return-void
.end method

.method backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V
    .registers 7

    .prologue
    const/4 v4, -0x1

    .line 97
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 98
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLaunch$2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v1, p0, v2, p1}, Lfr/testudo/spacecorsair/mod/ModLaunch$2;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;)V

    const/4 v2, 0x0

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 113
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_3a

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 116
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 117
    return-void

    .line 113
    nop

    :array_3a
    .array-data 4
        -0xafaf4ea
        -0x3ffaf4ea
        0x50b16
    .end array-data
.end method

.method bar()Landroid/widget/ProgressBar;
    .registers 5

    .prologue
    .line 257
    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    const v3, 0x1010078

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 258
    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 259
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->body:Landroid/widget/LinearLayout;

    const/4 v2, -0x1

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 260
    return-object v0
.end method

.method begin()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 30
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->show()V

    .line 31
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModActivation;->track(Lfr/testudo/spacecorsair/mod/ModLaunch;)V

    .line 32
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->returned(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    .line 39
    :goto_18
    return-void

    .line 33
    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 34
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_42

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->safeMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_42

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    if-nez v0, :cond_42

    const/4 v0, 0x1

    :goto_36
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z

    .line 35
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->downloading()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->transfer()V

    goto :goto_18

    :cond_42
    move v0, v1

    .line 34
    goto :goto_36

    .line 36
    :cond_44
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V

    goto :goto_18

    .line 37
    :cond_4e
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z

    if-eqz v0, :cond_56

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->choice(Z)V

    goto :goto_18

    .line 38
    :cond_56
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->splash()V

    goto :goto_18
.end method

.method browse(I)V
    .registers 13

    .prologue
    const/16 v10, 0xf

    const v9, -0x120a01

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 549
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->catalog:Lfr/testudo/spacecorsair/mod/ModCovers;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 550
    if-nez v1, :cond_36

    .line 551
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 552
    iput-boolean v8, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->picker:Z

    .line 553
    const-string v0, "emblem_spartan"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    .line 554
    const-string v0, "No covers installed for your ships yet."

    const-string v1, "A\u00fan no hay portadas instaladas para tus naves."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {p0, v0, v1, v9}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 555
    const-string v0, "title"

    const-string v1, "Back"

    const-string v2, "Volver"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 592
    :goto_35
    return-void

    .line 558
    :cond_36
    add-int v0, p1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    .line 559
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->catalog:Lfr/testudo/spacecorsair/mod/ModCovers;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    .line 560
    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->scene:Lfr/testudo/spacecorsair/mod/ModScene;

    .line 561
    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 562
    iput-boolean v8, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->picker:Z

    .line 563
    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 564
    invoke-virtual {v2}, Lfr/testudo/spacecorsair/mod/ModScene;->label()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x12

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/mod/ModScene;->tint()I

    move-result v6

    invoke-virtual {p0, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 565
    iget-object v4, v2, Lfr/testudo/spacecorsair/mod/ModScene;->en:Ljava/lang/String;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModScene;->es:Ljava/lang/String;

    invoke-static {v4, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v10, v9}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 566
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " / "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "   \u00b7   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    if-eqz v1, :cond_e8

    const-string v1, "3D"

    :goto_8b
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, -0x8b2901

    invoke-virtual {p0, v1, v10, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 567
    const-string v1, "prev"

    const-string v2, "Previous"

    const-string v4, "Anterior"

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "next"

    const-string v4, "Next"

    const-string v5, "Siguiente"

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->pair(Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 568
    const-string v2, "use"

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    if-ne v0, v1, :cond_f2

    const-string v1, "In use"

    const-string v4, "En uso"

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_c6
    invoke-virtual {p0, v2, v1, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 569
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 570
    const-string v2, "title"

    const-string v4, "Back"

    const-string v5, "Volver"

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 571
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    invoke-direct {v4, p0, v3, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch$12;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILfr/testudo/spacecorsair/mod/ModCovers$Item;Landroid/widget/TextView;)V

    const-wide/16 v0, 0x5a

    invoke-virtual {v2, v4, v0, v1}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_35

    .line 566
    :cond_e8
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->file:Ljava/lang/String;

    if-nez v1, :cond_ef

    const-string v1, "2D"

    goto :goto_8b

    :cond_ef
    const-string v1, "2.5D"

    goto :goto_8b

    .line 568
    :cond_f2
    const-string v1, "Use cover"

    const-string v4, "Usar portada"

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c6
.end method

.method canJoin()Z
    .registers 2

    .prologue
    .line 500
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v0

    if-nez v0, :cond_1c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_1c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-nez v0, :cond_1c

    .line 501
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    .line 500
    :goto_1b
    return v0

    .line 501
    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method check()V
    .registers 7

    .prologue
    .line 166
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 167
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 168
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->status(Lfr/testudo/spacecorsair/mod/ModScene;Z)Landroid/widget/ProgressBar;

    .line 169
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    const-string v2, "Checking for updates\u2026"

    const-string v3, "Buscando actualizaciones\u2026"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->slides()V

    .line 171
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 172
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 173
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    invoke-direct {v4, p0, v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch$4;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;I)V

    const-string v0, "launch-scene"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 182
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 183
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    invoke-direct {v3, p0, v2, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch$5;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;I)V

    const-string v2, "launch-check"

    invoke-direct {v0, v3, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 203
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 204
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$6;

    invoke-direct {v2, p0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch$6;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;I)V

    const-wide/16 v4, 0x1770

    invoke-virtual {v0, v2, v4, v5}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 209
    return-void
.end method

.method choice(Z)V
    .registers 13

    .prologue
    const/16 v10, 0x10

    const/4 v9, 0x1

    const/16 v8, -0x3197

    const v7, -0x120a01

    const/16 v6, 0xf

    .line 226
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 227
    const-string v0, "crimson_throne"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    .line 229
    const-string v0, "ART PACKS"

    const-string v1, "PAQUETES GR\u00c1FICOS"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x17

    invoke-virtual {p0, v0, v1, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 230
    if-eqz p1, :cond_34

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-eqz v0, :cond_7f

    const-string v0, "Paused"

    const-string v1, "En pausa"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_31
    invoke-virtual {p0, v0, v6, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 232
    :cond_34
    iget-object v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    .line 233
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v1

    if-eqz v1, :cond_88

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_88

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->es:Ljava/lang/String;

    .line 234
    :goto_56
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_63

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    :cond_63
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "   "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    goto :goto_3a

    .line 231
    :cond_7f
    const-string v0, "Download interrupted. Check your connection and storage."

    const-string v1, "Descarga interrumpida. Revisa tu conexi\u00f3n y el espacio disponible."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    .line 233
    :cond_88
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->en:Ljava/lang/String;

    goto :goto_56

    .line 236
    :cond_8b
    iget-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    iget-wide v4, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v0, v1, v4, v5}, Lfr/testudo/spacecorsair/mod/ModUpdate;->quote(JJ)Ljava/lang/String;

    move-result-object v0

    const v1, -0x8b2901

    invoke-virtual {p0, v0, v10, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 237
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->space()J

    move-result-wide v0

    .line 238
    const-wide/16 v4, 0x0

    cmp-long v3, v0, v4

    if-ltz v3, :cond_c3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Available  "

    const-string v5, "Disponible  "

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v6, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 239
    :cond_c3
    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->insufficient(JJ)Z

    move-result v0

    if-eqz v0, :cond_f2

    .line 240
    const-string v0, "Not enough free space."

    const-string v1, "No hay suficiente espacio libre."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v10, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 241
    const-string v0, "low"

    const-string v1, "Continue without downloading"

    const-string v2, "Continuar sin descargar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v9}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 242
    const-string v0, "recheck"

    const-string v1, "Check again"

    const-string v2, "Volver a verificar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 248
    :goto_f1
    return-void

    .line 244
    :cond_f2
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->metered()Z

    move-result v0

    if-eqz v0, :cond_113

    const-string v0, "Mobile data charges may apply."

    const-string v1, "Tu operador podr\u00eda cobrar por los datos m\u00f3viles."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_100
    invoke-virtual {p0, v0, v6, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 246
    const-string v1, "download"

    if-eqz p1, :cond_11c

    const-string v0, "Resume"

    const-string v2, "Reanudar"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_10f
    invoke-virtual {p0, v1, v0, v9}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    goto :goto_f1

    .line 245
    :cond_113
    const-string v0, "Wi-Fi connected"

    const-string v1, "Wi-Fi conectado"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_100

    .line 246
    :cond_11c
    const-string v0, "Download"

    const-string v2, "Descargar"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_10f
.end method

.method closeBoard()V
    .registers 2

    .prologue
    .line 367
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->manual:Z

    if-nez v0, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->downloading()Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_10
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    .line 369
    :goto_13
    return-void

    .line 368
    :cond_14
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->enter()V

    goto :goto_13
.end method

.method enter()V
    .registers 2

    .prologue
    .line 362
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->leave()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->finish()V

    .line 364
    :goto_c
    return-void

    .line 363
    :cond_d
    const-string v0, "flight"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->warp(Ljava/lang/String;)V

    goto :goto_c
.end method

.method failedActivation()V
    .registers 4

    .prologue
    .line 411
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activating:Z

    .line 412
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    .line 413
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 414
    const-string v0, "Could not load the new content."

    const-string v1, "No se pudo cargar el contenido nuevo."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    const v2, -0x120a01

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 415
    const-string v0, "retryActivation"

    const-string v1, "Retry"

    const-string v2, "Reintentar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 416
    return-void
.end method

.method frame(II)V
    .registers 9

    .prologue
    .line 85
    const/16 v0, 0x7d0

    if-eq p2, v0, :cond_5

    .line 89
    :goto_4
    return-void

    .line 86
    :cond_5
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->splashTime:I

    .line 87
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->skippable(I)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    :cond_13
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    rsub-int v2, p1, 0x7d0

    int-to-float v2, v2

    const/high16 v3, 0x43be0000    # 380.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f666666    # 0.9f

    const v3, 0x3dcccccd    # 0.1f

    int-to-float v4, p1

    const/high16 v5, 0x42f00000    # 120.0f

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_4
.end method

.method go(Ljava/lang/String;)V
    .registers 8

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 304
    const-string v0, "boot"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "skip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->splashTime:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->skippable(I)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 305
    :cond_1a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 306
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 307
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->check()V

    .line 359
    :cond_31
    :goto_31
    return-void

    .line 308
    :cond_32
    const-string v0, "check"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->check()V

    goto :goto_31

    .line 309
    :cond_3e
    const-string v0, "offline"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z

    if-nez v0, :cond_4e

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_31

    .line 310
    :cond_4e
    const-string v0, "low"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->space()J

    move-result-wide v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->insufficient(JJ)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_31

    .line 311
    :cond_6a
    const-string v0, "low"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    const-string v0, "recheck"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    :cond_7a
    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->choice(Z)V

    goto :goto_31

    .line 312
    :cond_7e
    const-string v0, "pause"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseTransfer()V

    goto :goto_31

    .line 313
    :cond_8a
    const-string v0, "download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->metered()Z

    move-result v0

    if-eqz v0, :cond_ee

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_ee

    .line 314
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Use mobile data? "

    const-string v2, "\u00bfUsar datos m\u00f3viles? "

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x13

    const v2, -0x120a01

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 316
    const-string v0, "confirm"

    const-string v1, "Use data"

    const-string v2, "Usar datos"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 317
    const-string v0, "recheck"

    const-string v1, "Cancel"

    const-string v2, "Cancelar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    goto/16 :goto_31

    .line 318
    :cond_ee
    const-string v0, "download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fe

    const-string v0, "confirm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11f

    .line 319
    :cond_fe
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->space()J

    move-result-wide v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->insufficient(JJ)Z

    move-result v0

    if-eqz v0, :cond_113

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->choice(Z)V

    goto/16 :goto_31

    .line 320
    :cond_113
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->launchDownload(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    .line 321
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->transfer()V

    goto/16 :goto_31

    .line 322
    :cond_11f
    const-string v0, "activate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 323
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    .line 324
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModActivation;->activate(Lfr/testudo/spacecorsair/mod/ModLaunch;)V

    goto/16 :goto_31

    .line 325
    :cond_130
    const-string v0, "retryActivation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V

    goto/16 :goto_31

    .line 326
    :cond_13d
    const-string v0, "covers"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14a

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->browse(I)V

    goto/16 :goto_31

    .line 327
    :cond_14a
    const-string v0, "prev"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15b

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->browse(I)V

    goto/16 :goto_31

    .line 328
    :cond_15b
    const-string v0, "next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16c

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->browse(I)V

    goto/16 :goto_31

    .line 329
    :cond_16c
    const-string v0, "title"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_179

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    goto/16 :goto_31

    .line 330
    :cond_179
    const-string v0, "use"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewArt:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1b9

    .line 331
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->catalog:Lfr/testudo/spacecorsair/mod/ModCovers;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->preview:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    .line 332
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCovers;->key()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 333
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewArt:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->cover:Landroid/graphics/Bitmap;

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewWide:Z

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->panoramic:Z

    .line 334
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    goto/16 :goto_31

    .line 335
    :cond_1b9
    const-string v0, "settings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c9

    const-string v0, "credits"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20d

    .line 336
    :cond_1c9
    const-string v0, "settings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20a

    const-string v0, "SettingsActivity_"

    .line 338
    :goto_1d3
    :try_start_1d3
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fr.testudo.spacecorsair.activity."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1f6
    .catch Ljava/lang/RuntimeException; {:try_start_1d3 .. :try_end_1f6} :catch_1f8

    goto/16 :goto_31

    .line 339
    :catch_1f8
    move-exception v0

    .line 340
    const-string v0, "Unavailable on this device"

    const-string v1, "No disponible en este dispositivo"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe

    const/16 v2, -0x3197

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    goto/16 :goto_31

    .line 336
    :cond_20a
    const-string v0, "CreditsActivity_"

    goto :goto_1d3

    .line 342
    :cond_20d
    const-string v0, "updates"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->show(Landroid/app/Activity;)V

    goto/16 :goto_31

    .line 343
    :cond_21c
    const-string v0, "start"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22c

    const-string v0, "coop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_282

    .line 344
    :cond_22c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->working()Z

    move-result v0

    if-eqz v0, :cond_23f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->downloading()Z

    move-result v0

    if-nez v0, :cond_23f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->show(Landroid/app/Activity;)V

    goto/16 :goto_31

    .line 345
    :cond_23f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-eqz v0, :cond_24a

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V

    goto/16 :goto_31

    .line 346
    :cond_24a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->downloading()Z

    move-result v0

    if-eqz v0, :cond_255

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->transfer()V

    goto/16 :goto_31

    .line 347
    :cond_255
    const-string v0, "coop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->coop:Z

    .line 348
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->coop:Z

    if-eqz v0, :cond_26c

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->canJoin()Z

    move-result v0

    if-nez v0, :cond_26c

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    goto/16 :goto_31

    .line 349
    :cond_26c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNotice;->muted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_278

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_27d

    :cond_278
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->enter()V

    goto/16 :goto_31

    .line 350
    :cond_27d
    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->notices(Z)V

    goto/16 :goto_31

    .line 351
    :cond_282
    const-string v0, "notices"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28f

    invoke-virtual {p0, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->notices(Z)V

    goto/16 :goto_31

    .line 352
    :cond_28f
    const-string v0, "mute"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNotice;->mute(Landroid/content/Context;)V

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->closeBoard()V

    goto/16 :goto_31

    .line 353
    :cond_2a1
    const-string v0, "enter"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2ae

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->closeBoard()V

    goto/16 :goto_31

    .line 354
    :cond_2ae
    const-string v0, "flight"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 355
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->leave()V

    .line 356
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->finish()V

    .line 357
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->coop:Z

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->canJoin()Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->showMenu(Landroid/app/Activity;)V

    goto/16 :goto_31
.end method

.method metered()Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 213
    :try_start_1
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 214
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    .line 215
    if-eqz v2, :cond_23

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    if-ne v2, v1, :cond_23

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_25

    .line 216
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_20} :catch_27

    move-result v0

    if-eqz v0, :cond_25

    :cond_23
    move v0, v1

    .line 217
    :goto_24
    return v0

    .line 216
    :cond_25
    const/4 v0, 0x0

    goto :goto_24

    .line 217
    :catch_27
    move-exception v0

    move v0, v1

    goto :goto_24
.end method

.method notices(Z)V
    .registers 9

    .prologue
    const/16 v6, 0xf

    const/4 v5, 0x1

    const v4, -0x120a01

    .line 372
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->manual:Z

    .line 373
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 374
    iput-boolean v5, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->noticeOpen:Z

    .line 375
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 376
    const-string v0, "poi_outpost_1"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NOTICE BOARD"

    const-string v3, "TABL\u00d3N DE AVISOS"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  /  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->myBuild(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x15

    const/16 v3, -0x3197

    invoke-virtual {p0, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 378
    const-string v0, "Watch the Bloodforge\'s prow. Its ram now gives you time to dodge."

    const-string v2, "Vigila la proa de la Bloodforge. Ahora tienes tiempo para esquivar su embestida."

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-virtual {p0, v0, v2, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 380
    const-string v0, "Checking local signals\u2026"

    const-string v2, "Buscando se\u00f1ales locales\u2026"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v2, -0x8b2901

    invoke-virtual {p0, v0, v6, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 381
    const-string v0, "Check the mission board for local bounties."

    const-string v3, "Consulta las recompensas locales en el tabl\u00f3n de misiones."

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 383
    const-string v3, "enter"

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->manual:Z

    if-eqz v0, :cond_b2

    const-string v0, "Back"

    const-string v4, "Volver"

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_75
    invoke-virtual {p0, v3, v0, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 384
    const-string v0, "mute"

    const-string v3, "Don\'t show today"

    const-string v4, "No mostrar hoy"

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 385
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->scroll:Landroid/widget/ScrollView;

    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setTranslationX(F)V

    .line 386
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0xb4

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 387
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNotice;->request()Lfr/testudo/spacecorsair/mod/ModNotice;

    move-result-object v0

    .line 388
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModLaunch$8;

    invoke-direct {v4, p0, v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch$8;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILfr/testudo/spacecorsair/mod/ModNotice;Landroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 397
    return-void

    .line 383
    :cond_b2
    const-string v0, "Continue"

    const-string v4, "Continuar"

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_75
.end method

.method public onBackPressed()V
    .registers 3

    .prologue
    .line 595
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->picker:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->noticeOpen:Z

    if-eqz v0, :cond_f

    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->coop:Z

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    .line 598
    :cond_e
    :goto_e
    return-void

    .line 596
    :cond_f
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->onTitle:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    goto :goto_e

    .line 597
    :cond_1a
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    if-eqz v0, :cond_e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseTransfer()V

    goto :goto_e
.end method

.method public onWindowFocusChanged(Z)V
    .registers 5

    .prologue
    .line 402
    invoke-super {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->onWindowFocusChanged(Z)V

    .line 403
    if-eqz p1, :cond_1b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activating:Z

    if-eqz v0, :cond_1b

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    if-ne v0, v1, :cond_1b

    .line 404
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 405
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$9;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$9;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;I)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 409
    :cond_1b
    return-void
.end method

.method pair(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 15

    .prologue
    const/4 v11, -0x2

    const/4 v10, 0x2

    const/4 v1, 0x0

    .line 505
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 506
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 507
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->body:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 508
    new-array v3, v10, [Landroid/widget/TextView;

    aput-object p1, v3, v1

    const/4 v0, 0x1

    aput-object p2, v3, v0

    array-length v4, v3

    move v0, v1

    :goto_23
    if-ge v0, v4, :cond_44

    aget-object v5, v3, v0

    .line 509
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 510
    invoke-virtual {p0, v10}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v7

    const/4 v8, 0x4

    invoke-virtual {p0, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v8

    invoke-virtual {p0, v10}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v9

    invoke-virtual {v6, v7, v8, v9, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 511
    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 513
    :cond_44
    return-void
.end method

.method picture(Landroid/graphics/Bitmap;Z)V
    .registers 6

    .prologue
    const/4 v2, -0x1

    .line 120
    if-eqz p2, :cond_14

    .line 121
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 122
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    :cond_14
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 125
    return-void
.end method

.method preload()V
    .registers 11

    .prologue
    const/4 v9, 0x4

    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 428
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    aget-object v3, v0, v7

    .line 429
    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 430
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 431
    invoke-virtual {p0, v3, v8}, Lfr/testudo/spacecorsair/mod/ModLaunch;->status(Lfr/testudo/spacecorsair/mod/ModScene;Z)Landroid/widget/ProgressBar;

    move-result-object v5

    .line 432
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 433
    new-array v6, v9, [Ljava/lang/String;

    const-string v0, "Preparing cover"

    const-string v1, "Preparando portada"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v8

    const-string v0, "Loading instruments"

    const-string v1, "Cargando instrumentos"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v7

    const/4 v0, 0x2

    const-string v1, "Checking weapons"

    const-string v7, "Revisando armas"

    .line 434
    invoke-static {v1, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v0

    const/4 v0, 0x3

    const-string v1, "Scanning sector"

    const-string v7, "Explorando sector"

    invoke-static {v1, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v0

    .line 435
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    aget-object v1, v6, v8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->slides()V

    .line 437
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 438
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLaunch$10;

    invoke-direct {v1, p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch$10;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;I)V

    const-wide/16 v8, 0xc8

    invoke-virtual {v0, v1, v8, v9}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 441
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModLaunch$11;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;ILandroid/widget/ProgressBar;[Ljava/lang/String;)V

    const-string v1, "launch-preload"

    invoke-direct {v7, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 485
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 486
    return-void
.end method

.method render(Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    .line 543
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 544
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->file:Ljava/lang/String;

    if-nez v0, :cond_13

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_12
    return-object v0

    .line 545
    :cond_13
    iget-object v2, p1, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->file:Ljava/lang/String;

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    if-eqz v0, :cond_20

    const/16 v0, 0x960

    :goto_1b
    invoke-static {v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_12

    :cond_20
    const/16 v0, 0x600

    goto :goto_1b
.end method

.method reset()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 489
    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->noticeOpen:Z

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->onTitle:Z

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->picker:Z

    .line 490
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 491
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 492
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 493
    iput-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->captionLore:Landroid/widget/TextView;

    iput-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->caption:Landroid/widget/TextView;

    .line 494
    iput-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->previewArt:Landroid/graphics/Bitmap;

    .line 495
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 496
    invoke-super {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->reset()V

    .line 497
    return-void
.end method

.method retry()V
    .registers 4

    .prologue
    .line 251
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 252
    const-string v0, "Could not verify the download."

    const-string v1, "No se pudo verificar la descarga."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x12

    const v2, -0x120a01

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 253
    const-string v0, "check"

    const-string v1, "Retry"

    const-string v2, "Reintentar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 254
    return-void
.end method

.method slides()V
    .registers 5

    .prologue
    .line 143
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 144
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 145
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    invoke-direct {v3, p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$3;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;I)V

    const-string v0, "launch-slides"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 163
    return-void
.end method

.method space()J
    .registers 3

    .prologue
    .line 221
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 222
    if-nez v0, :cond_b

    const-wide/16 v0, -0x1

    :goto_a
    return-wide v0

    :cond_b
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    goto :goto_a
.end method

.method splash()V
    .registers 8

    .prologue
    const/4 v5, -0x1

    .line 47
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 48
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 49
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 50
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 51
    const/16 v2, 0x11

    .line 52
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 53
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 54
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 55
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3, v5, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 56
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v3, v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 57
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v4, "Corsair Enterprise & Co"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v4, 0x41c80000    # 25.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    const v4, -0x120a01

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 62
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    .line 64
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    const-string v3, "Skip"

    const-string v4, "Omitir"

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 66
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    const/16 v2, -0x3197

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 67
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x70

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v4

    const/16 v5, 0x30

    invoke-virtual {p0, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->dp(I)I

    move-result v5

    const/16 v6, 0x55

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->skip:Landroid/widget/TextView;

    const-string v2, "skip"

    invoke-virtual {p0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->bind(Landroid/view/View;Ljava/lang/String;)V

    .line 71
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;I)V

    const-string v0, "launch-emblem"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 81
    const/16 v0, 0x7d0

    const-string v1, "boot"

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->animate(ILjava/lang/String;)V

    .line 82
    return-void
.end method

.method status(Lfr/testudo/spacecorsair/mod/ModScene;Z)Landroid/widget/ProgressBar;
    .registers 7

    .prologue
    const/16 v3, 0xf

    .line 130
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/mod/ModScene;->label()Ljava/lang/String;

    move-result-object v0

    const v1, -0x4c4137

    invoke-virtual {p0, v0, v3, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->caption:Landroid/widget/TextView;

    .line 131
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModScene;->en:Ljava/lang/String;

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModScene;->es:Ljava/lang/String;

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    const v2, -0x645643

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->captionLore:Landroid/widget/TextView;

    .line 132
    const-string v0, ""

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/mod/ModScene;->tint()I

    move-result v1

    invoke-virtual {p0, v0, v3, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    .line 133
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->bar()Landroid/widget/ProgressBar;

    move-result-object v1

    .line 134
    invoke-virtual {v1, p2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 135
    if-eqz p2, :cond_4b

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 136
    :goto_3b
    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/mod/ModScene;->tint()I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 137
    :cond_4a
    return-object v1

    .line 135
    :cond_4b
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_3b
.end method

.method title()V
    .registers 9

    .prologue
    const/16 v4, 0xe

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 516
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    if-nez v0, :cond_13c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    aget-object v0, v0, v7

    .line 517
    :goto_c
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->backdrop(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 518
    iput-boolean v7, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->onTitle:Z

    .line 519
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->cover:Landroid/graphics/Bitmap;

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->panoramic:Z

    invoke-virtual {p0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->picture(Landroid/graphics/Bitmap;Z)V

    .line 520
    const-string v1, "SPACE CORSAIR"

    const/16 v2, 0x1e

    const v3, -0x120a01

    invoke-virtual {p0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 521
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    if-eqz v1, :cond_41

    .line 522
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModScene;->label()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xf

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModScene;->tint()I

    move-result v3

    invoke-virtual {p0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 523
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModScene;->en:Ljava/lang/String;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModScene;->es:Ljava/lang/String;

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0x4a3a25

    invoke-virtual {p0, v0, v4, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 525
    :cond_41
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v0

    if-eqz v0, :cond_142

    const-string v0, "New game"

    const-string v1, "Nueva partida"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 526
    :goto_4f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v1

    if-nez v1, :cond_9c

    .line 527
    :try_start_55
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    .line 528
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 529
    iget-object v3, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModSector;->sectorName(Lfr/testudo/spacecorsair/game/levels/LevelId;)Ljava/lang/String;

    move-result-object v3

    .line 530
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  \u00b7  Level "

    const-string v5, "  \u00b7  Nivel "

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 531
    if-nez v2, :cond_14c

    const-string v1, ""

    :goto_8c
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const v3, -0x8b2901

    .line 530
    invoke-virtual {p0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;
    :try_end_9c
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_9c} :catch_163

    .line 533
    :cond_9c
    :goto_9c
    const-string v1, "start"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "START"

    const-string v4, "INICIAR"

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   /   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0, v7}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 534
    const-string v0, "coop"

    const-string v1, "Co-op"

    const-string v2, "Cooperativo"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 535
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->canJoin()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 536
    invoke-virtual {v0}, Landroid/widget/TextView;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_ec

    const v1, 0x3f266666    # 0.65f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    const-string v1, "Co-op after prologue"

    const-string v2, "Cooperativo tras el pr\u00f3logo"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    :cond_ec
    const-string v1, "covers"

    const-string v2, "Change cover"

    const-string v3, "Cambiar portada"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->pair(Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 538
    const-string v0, "settings"

    const-string v1, "Settings"

    const-string v2, "Ajustes"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "updates"

    const-string v2, "Updates"

    const-string v3, "Actualizaciones"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->pair(Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 539
    const-string v0, "notices"

    const-string v1, "Notices"

    const-string v2, "Avisos"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "credits"

    const-string v2, "Credits"

    const-string v3, "Cr\u00e9ditos"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v6}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->pair(Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 540
    return-void

    .line 516
    :cond_13c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->scene:Lfr/testudo/spacecorsair/mod/ModScene;

    goto/16 :goto_c

    .line 525
    :cond_142
    const-string v0, "Continue"

    const-string v1, "Continuar"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4f

    .line 531
    :cond_14c
    :try_start_14c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  \u00b7  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_160
    .catch Ljava/lang/RuntimeException; {:try_start_14c .. :try_end_160} :catch_163

    move-result-object v1

    goto/16 :goto_8c

    .line 532
    :catch_163
    move-exception v1

    goto/16 :goto_9c
.end method

.method transfer()V
    .registers 8

    .prologue
    const/16 v6, 0xf

    const v4, -0x120a01

    .line 264
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->reset()V

    .line 265
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->page:I

    .line 266
    const-string v0, "INSTALLING ART PACKS"

    const-string v1, "INSTALANDO PAQUETES GR\u00c1FICOS"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x15

    const/16 v3, -0x3197

    invoke-virtual {p0, v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 267
    const-string v0, ""

    invoke-virtual {p0, v0, v6, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;

    .line 268
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->bar()Landroid/widget/ProgressBar;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->packBar:Landroid/widget/ProgressBar;

    .line 269
    const-string v0, ""

    const/16 v1, 0x10

    const v3, -0x8b2901

    invoke-virtual {p0, v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 270
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->bar()Landroid/widget/ProgressBar;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->totalBar:Landroid/widget/ProgressBar;

    .line 271
    const-string v0, ""

    invoke-virtual {p0, v0, v6, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 272
    const-string v0, "pause"

    const-string v1, "Pause"

    const-string v4, "Pausar"

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 273
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModLaunch$7;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 301
    return-void
.end method
