.class final Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;
.super Ljava/lang/Object;
.source "ModDrones.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModDrones;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Carrier"
.end annotation


# instance fields
.field D:F

.field b:F

.field blasts:I

.field canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

.field clock:J

.field downs:I

.field engaged:Lfr/testudo/spacecorsair/business/Element;

.field engagedAt:J

.field fam:I

.field g:F

.field guest:Z

.field gunDps:F

.field hostile:Z

.field hull:F

.field kind:I

.field lastTgt:J

.field launches:I

.field level:I

.field lifeS:I

.field nextLaunch:J

.field owner:Lfr/testudo/spacecorsair/business/Element;

.field police:Z

.field r:F

.field range:F

.field final recent:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[J>;"
        }
    .end annotation
.end field

.field refit:I

.field reloadMs:J

.field repairs:I

.field shot:F

.field shots:I

.field sig:Ljava/lang/String;

.field slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

.field speed:F

.field stage:I


# direct methods
.method constructor <init>()V
    .registers 7

    .prologue
    const-wide/32 v4, -0xf4240

    const/4 v3, 0x1

    const/4 v2, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    .line 174
    const/4 v0, 0x0

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    .line 175
    const/high16 v0, 0x43c80000    # 400.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    .line 176
    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lastTgt:J

    .line 177
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    .line 179
    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engagedAt:J

    .line 181
    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const/high16 v0, 0x44fa0000    # 2000.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    .line 182
    const-wide/16 v0, 0x190

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    .line 183
    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    .line 185
    const-string v0, ""

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    .line 186
    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->level:I

    return-void
.end method


# virtual methods
.method drop()V
    .registers 5

    .prologue
    .line 189
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_4
    if-ge v0, v2, :cond_e

    aget-object v3, v1, v0

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 190
    :cond_e
    return-void
.end method
