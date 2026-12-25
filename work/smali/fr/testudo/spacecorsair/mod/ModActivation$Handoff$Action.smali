.class final enum Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
.super Ljava/lang/Enum;
.source "ModActivation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

.field public static final enum FAILED:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

.field public static final enum RESTART:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

.field public static final enum SAVE:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

.field public static final enum WAIT:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;


# direct methods
.method private static synthetic $values()[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
    .registers 3

    .prologue
    .line 17
    const/4 v0, 0x4

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    const/4 v1, 0x0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->WAIT:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->SAVE:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->RESTART:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->FAILED:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 17
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    const-string v1, "WAIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->WAIT:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    const-string v1, "SAVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->SAVE:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    const-string v1, "RESTART"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->RESTART:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    const-string v1, "FAILED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->FAILED:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->$values()[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->$VALUES:[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
    .registers 2

    .prologue
    .line 17
    const-class v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    return-object v0
.end method

.method public static values()[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->$VALUES:[Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    invoke-virtual {v0}, [Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    return-object v0
.end method
