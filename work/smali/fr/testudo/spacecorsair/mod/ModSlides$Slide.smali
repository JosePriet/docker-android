.class final Lfr/testudo/spacecorsair/mod/ModSlides$Slide;
.super Ljava/lang/Object;
.source "ModSlides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModSlides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slide"
.end annotation


# instance fields
.field final bg:Ljava/lang/String;

.field final faction:Ljava/lang/String;

.field final fg:Ljava/lang/String;

.field final first:Z

.field final id:Ljava/lang/String;

.field final loreEn:Ljava/lang/String;

.field final loreEs:Ljava/lang/String;

.field final seconds:I

.field final ship:Ljava/lang/String;

.field final titleEn:Ljava/lang/String;

.field final titleEs:Ljava/lang/String;

.field final type:Ljava/lang/String;

.field final unlock:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->type:Ljava/lang/String;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->fg:Ljava/lang/String;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->bg:Ljava/lang/String;

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->faction:Ljava/lang/String;

    iput p6, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->seconds:I

    .line 32
    iput-boolean p7, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->first:Z

    iput-object p8, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->unlock:Ljava/lang/String;

    iput-object p9, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->ship:Ljava/lang/String;

    .line 33
    iput-object p10, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->titleEn:Ljava/lang/String;

    iput-object p11, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->titleEs:Ljava/lang/String;

    iput-object p12, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->loreEn:Ljava/lang/String;

    iput-object p13, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->loreEs:Ljava/lang/String;

    .line 34
    return-void
.end method


# virtual methods
.method factionName(Z)Ljava/lang/String;
    .registers 4

    .prologue
    .line 38
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->faction:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_b

    const-string v0, ""

    :goto_a
    return-object v0

    :cond_b
    if-eqz p1, :cond_12

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ES:[Ljava/lang/String;

    :goto_f
    aget-object v0, v0, v1

    goto :goto_a

    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    goto :goto_f
.end method

.method lore(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 36
    if-eqz p1, :cond_5

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->loreEs:Ljava/lang/String;

    :goto_4
    return-object v0

    :cond_5
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->loreEn:Ljava/lang/String;

    goto :goto_4
.end method

.method tint()I
    .registers 3

    .prologue
    .line 37
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->faction:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_c

    const v0, -0x8b2901

    :goto_b
    return v0

    :cond_c
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScene;->TINT:[I

    aget v0, v1, v0

    goto :goto_b
.end method

.method title(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 35
    if-eqz p1, :cond_5

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->titleEs:Ljava/lang/String;

    :goto_4
    return-object v0

    :cond_5
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->titleEn:Ljava/lang/String;

    goto :goto_4
.end method
