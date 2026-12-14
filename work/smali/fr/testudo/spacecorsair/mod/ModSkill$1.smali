.class Lfr/testudo/spacecorsair/mod/ModSkill$1;
.super Ljava/lang/Object;
.source "ModSkill.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSkill;->attachUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 801
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 803
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->skipCut()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 805
    :goto_6
    return-void

    .line 804
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModSkill;->request:Z

    goto :goto_6
.end method
