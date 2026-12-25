.class Lfr/testudo/spacecorsair/mod/ModTitan$3;
.super Ljava/lang/Object;
.source "ModTitan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModTitan;->attachUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field lastKind:I

.field lastReady:Z

.field lastText:Ljava/lang/String;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bt:Landroid/widget/Button;

.field final synthetic val$d:F

.field final synthetic val$forms:Landroid/widget/Button;

.field final synthetic val$h:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/Button;Landroid/widget/Button;FLandroid/os/Handler;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1165
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$forms:Landroid/widget/Button;

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$d:F

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1166
    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastText:Ljava/lang/String;

    .line 1167
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastKind:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/high16 v7, 0x437f0000    # 255.0f

    const/high16 v9, 0x42f00000    # 120.0f

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1171
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_20

    # getter for: Lfr/testudo/spacecorsair/mod/ModTitan;->btn:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-eqz v2, :cond_20

    # getter for: Lfr/testudo/spacecorsair/mod/ModTitan;->btn:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    if-eq v2, v3, :cond_21

    .line 1204
    :cond_20
    :goto_20
    return-void

    .line 1174
    :cond_21
    :try_start_21
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTitan;->show:Z

    if-eqz v2, :cond_107

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTitan;->lastTick:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2bc

    cmp-long v2, v2, v4

    if-gez v2, :cond_107

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->inGame()Z

    move-result v2

    if-eqz v2, :cond_107

    move v4, v1

    .line 1175
    :goto_39
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getVisibility()I

    move-result v2

    if-nez v2, :cond_10a

    move v2, v1

    :goto_42
    if-eq v2, v4, :cond_4c

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    if-eqz v4, :cond_10d

    move v2, v0

    :goto_49
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1176
    :cond_4c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTitan;->label:Ljava/lang/String;

    .line 1177
    if-eqz v4, :cond_61

    if-eqz v2, :cond_61

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    .line 1178
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastText:Ljava/lang/String;

    .line 1181
    :cond_61
    # getter for: Lfr/testudo/spacecorsair/mod/ModTitan;->state:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->access$100()I

    move-result v2

    if-nez v2, :cond_111

    move v3, v1

    .line 1182
    :goto_68
    sget v5, Lfr/testudo/spacecorsair/mod/ModTitan;->uiKind:I

    .line 1183
    if-eqz v4, :cond_114

    const/4 v2, 0x3

    if-ne v5, v2, :cond_114

    move v2, v1

    .line 1184
    :goto_70
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$forms:Landroid/widget/Button;

    invoke-virtual {v6}, Landroid/widget/Button;->getVisibility()I

    move-result v6

    if-nez v6, :cond_117

    :goto_78
    if-eq v1, v2, :cond_8e

    .line 1185
    if-eqz v2, :cond_87

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$forms:Landroid/widget/Button;

    const-string v6, "FORMS"

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1186
    :cond_87
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$forms:Landroid/widget/Button;

    if-eqz v2, :cond_11a

    :goto_8b
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 1188
    :cond_8e
    if-eqz v4, :cond_fe

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastKind:I

    if-ne v5, v0, :cond_98

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastReady:Z

    if-eq v3, v0, :cond_fe

    .line 1189
    :cond_98
    # getter for: Lfr/testudo/spacecorsair/mod/ModTitan;->COL:[[F
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->access$200()[[F

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget-object v1, v0, v1

    .line 1190
    const/4 v0, 0x0

    aget v0, v1, v0

    mul-float/2addr v0, v7

    float-to-int v0, v0

    const/4 v2, 0x1

    aget v2, v1, v2

    mul-float/2addr v2, v7

    float-to-int v2, v2

    const/4 v4, 0x2

    aget v4, v1, v4

    mul-float/2addr v4, v7

    float-to-int v4, v4

    invoke-static {v0, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 1191
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1192
    const/high16 v4, 0x41000000    # 8.0f

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$d:F

    mul-float/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1193
    if-eqz v3, :cond_11e

    const/16 v4, 0xd2

    const/4 v6, 0x0

    aget v6, v1, v6

    mul-float/2addr v6, v9

    float-to-int v6, v6

    const/4 v7, 0x1

    aget v7, v1, v7

    mul-float/2addr v7, v9

    float-to-int v7, v7

    const/4 v8, 0x2

    aget v1, v1, v8

    mul-float/2addr v1, v9

    float-to-int v1, v1

    invoke-static {v4, v6, v7, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    :goto_df
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1194
    const/high16 v1, 0x40000000    # 2.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$d:F

    mul-float/2addr v1, v4

    float-to-int v1, v1

    if-eqz v3, :cond_122

    :goto_ea
    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1195
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1196
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$bt:Landroid/widget/Button;

    if-eqz v3, :cond_126

    const/4 v0, -0x1

    :goto_f7
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 1197
    iput v5, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastKind:I

    .line 1198
    iput-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->lastReady:Z
    :try_end_fe
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_fe} :catch_12a

    .line 1203
    :cond_fe
    :goto_fe
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitan$3;->val$h:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_20

    :cond_107
    move v4, v0

    .line 1174
    goto/16 :goto_39

    :cond_10a
    move v2, v0

    .line 1175
    goto/16 :goto_42

    :cond_10d
    const/16 v2, 0x8

    goto/16 :goto_49

    :cond_111
    move v3, v0

    .line 1181
    goto/16 :goto_68

    :cond_114
    move v2, v0

    .line 1183
    goto/16 :goto_70

    :cond_117
    move v1, v0

    .line 1184
    goto/16 :goto_78

    .line 1186
    :cond_11a
    const/16 v0, 0x8

    goto/16 :goto_8b

    .line 1193
    :cond_11e
    const v1, -0x5fefe7e0

    goto :goto_df

    .line 1194
    :cond_122
    const v0, -0xb5aaa0

    goto :goto_ea

    .line 1196
    :cond_126
    const v0, -0x554b42

    goto :goto_f7

    .line 1200
    :catch_12a
    move-exception v0

    goto :goto_fe
.end method
