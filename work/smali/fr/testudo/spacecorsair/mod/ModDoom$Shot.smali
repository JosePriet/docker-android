.class final Lfr/testudo/spacecorsair/mod/ModDoom$Shot;
.super Ljava/lang/Object;
.source "ModDoom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModDoom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shot"
.end annotation


# instance fields
.field final first:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field id:I

.field final kinds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    .line 40
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method accident(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 73
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 74
    if-nez v0, :cond_17

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :goto_16
    return v1

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->id:I

    if-ne v0, v2, :cond_22

    move v0, v1

    :goto_20
    move v1, v0

    goto :goto_16

    :cond_22
    const/4 v0, 0x0

    goto :goto_20
.end method

.method kindOf(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 3

    .prologue
    .line 67
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 68
    if-nez v0, :cond_c

    const/4 v0, 0x0

    :goto_b
    return v0

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_b
.end method

.method start(I)V
    .registers 3

    .prologue
    .line 44
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->id:I

    .line 45
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 46
    return-void
.end method

.method targets(Ljava/util/List;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<+",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 50
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 51
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    # invokes: Lfr/testudo/spacecorsair/mod/ModDoom;->forgetRemoved(Ljava/util/Map;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDoom;->access$000(Ljava/util/Map;)V

    .line 52
    const/4 v0, 0x0

    move v2, v0

    :goto_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_55

    .line 53
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 54
    if-eqz v0, :cond_1c

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_20

    .line 52
    :cond_1c
    :goto_1c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_a

    .line 55
    :cond_20
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 56
    if-nez v1, :cond_37

    .line 57
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDoom;->kind(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 58
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->kinds:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    :cond_37
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_1c

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->active(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 61
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_51

    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v3, 0x0

    cmpg-float v1, v1, v3

    if-lez v1, :cond_1c

    .line 62
    :cond_51
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 64
    :cond_55
    return-void
.end method
