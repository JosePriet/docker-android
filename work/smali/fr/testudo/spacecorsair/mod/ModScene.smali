.class final Lfr/testudo/spacecorsair/mod/ModScene;
.super Ljava/lang/Object;
.source "ModScene.java"


# static fields
.field static final ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

.field static final EN:[Ljava/lang/String;

.field static final ES:[Ljava/lang/String;

.field static final KEYS:[Ljava/lang/String;

.field static final TINT:[I


# instance fields
.field final art:Ljava/lang/String;

.field final en:Ljava/lang/String;

.field final es:Ljava/lang/String;

.field final faction:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .prologue
    const/4 v13, 0x3

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v9, 0x7

    .line 10
    const/16 v0, 0xb

    new-array v7, v0, [Lfr/testudo/spacecorsair/mod/ModScene;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "bloodforge"

    const-string v2, "cap_reaver"

    const-string v3, "reaver"

    const-string v4, "Bloodforge"

    const-string v5, "The Bloodforge has burned hundreds of ships. Its furnace still hungers for glory and blood."

    const-string v6, "La Bloodforge ha quemado cientos de naves. Su horno sigue sediento de gloria y sangre."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v10

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "leviathan"

    const-string v2, "leviathan"

    const-string v3, "spartan"

    const-string v4, "Leviathan"

    const-string v5, "The last convoy clears the ring. Now the Lance can fire."

    const-string v6, "El \u00faltimo convoy sale del anillo. Ahora la Lanza puede disparar."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v11

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "throne"

    const-string v2, "crimson_throne"

    const-string v3, "reaver"

    const-string v4, "Crimson Throne"

    const-string v5, "Each distress call brings another ship to feed the Throne."

    const-string v6, "Cada llamada de auxilio trae otra nave para alimentar al Trono."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v12

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "monolith"

    const-string v2, "monolith"

    const-string v3, "spartan"

    const-string v4, "Monolith"

    const-string v5, "After the broadside, even the swarm falls silent."

    const-string v6, "Tras la andanada, hasta el enjambre guarda silencio."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v13

    const/4 v8, 0x4

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "moth"

    const-string v2, "moth"

    const-string v3, "varn"

    const-string v4, "Nebula Moth"

    const-string v5, "Its drones drift cold among the wrecks until a salvage crew draws near."

    const-string v6, "Sus drones flotan apagados entre los restos hasta que se acerca un equipo de rescate."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    const/4 v8, 0x5

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "imperator"

    const-string v2, "imperator"

    const-string v3, "ironclad"

    const-string v4, "Imperator"

    const-string v5, "Deep in the belt, the harvesters pick up a second heartbeat."

    const-string v6, "En lo profundo del cintur\u00f3n, las cosechadoras detectan un segundo latido."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    const/4 v8, 0x6

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "bastille"

    const-string v2, "bastille"

    const-string v3, "varn"

    const-string v4, "Bastille"

    const-string v5, "The gate has gone dark. The fortress still stands watch."

    const-string v6, "El portal se apag\u00f3. La fortaleza sigue de guardia."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "tempest"

    const-string v2, "tempest"

    const-string v3, "ironclad"

    const-string v4, "Tempest"

    const-string v5, "By the time you see the flash, the salvo is already on your hull."

    const-string v6, "Cuando ves el destello, la descarga ya golpe\u00f3 tu casco."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v9

    const/16 v8, 0x8

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "pillager"

    const-string v2, "secret_reaver"

    const-string v3, "reaver"

    const-string v4, "Pillager\'s Due"

    const-string v5, "Three knocks on the airlock. The boarding party is inside."

    const-string v6, "Tres golpes en la esclusa. Los asaltantes ya entraron."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    const/16 v8, 0x9

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "wraith"

    const-string v2, "wraith"

    const-string v3, "varn"

    const-string v4, "Wraith"

    const-string v5, "The convoy lost its escort in the mist. Something else took its place."

    const-string v6, "El convoy perdi\u00f3 a su escolta en la niebla. Algo m\u00e1s ocup\u00f3 su lugar."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    const/16 v8, 0xa

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScene;

    const-string v1, "mantis"

    const-string v2, "mantis"

    const-string v3, "spartan"

    const-string v4, "Mantis"

    const-string v5, "Two blue scars across the dark mark the last course of a missing patrol."

    const-string v6, "Dos cicatrices azules en la oscuridad marcan el \u00faltimo rumbo de una patrulla perdida."

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v7, v8

    sput-object v7, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    .line 45
    new-array v0, v9, [Ljava/lang/String;

    const-string v1, "reaver"

    aput-object v1, v0, v10

    const-string v1, "spartan"

    aput-object v1, v0, v11

    const-string v1, "kretari"

    aput-object v1, v0, v12

    const-string v1, "ironclad"

    aput-object v1, v0, v13

    const/4 v1, 0x4

    const-string v2, "varn"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "helion"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "warden"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->KEYS:[Ljava/lang/String;

    .line 46
    new-array v0, v9, [Ljava/lang/String;

    const-string v1, "Crimson Reavers"

    aput-object v1, v0, v10

    const-string v1, "Spartan Republic"

    aput-object v1, v0, v11

    const-string v1, "Kre\'tari Brood"

    aput-object v1, v0, v12

    const-string v1, "Ironclad Militia"

    aput-object v1, v0, v13

    const/4 v1, 0x4

    const-string v2, "Varn Syndicate"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Helion Combine"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Frontier Authority"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    .line 47
    new-array v0, v9, [Ljava/lang/String;

    const-string v1, "Saqueadores Carmes\u00ed"

    aput-object v1, v0, v10

    const-string v1, "Rep\u00fablica Espartana"

    aput-object v1, v0, v11

    const-string v1, "Prole Kre\'tari"

    aput-object v1, v0, v12

    const-string v1, "Milicia Ironclad"

    aput-object v1, v0, v13

    const/4 v1, 0x4

    const-string v2, "Sindicato Varn"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Combinado Helion"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Autoridad Fronteriza"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ES:[Ljava/lang/String;

    .line 48
    new-array v0, v9, [I

    fill-array-data v0, :array_156

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->TINT:[I

    return-void

    :array_156
    .array-data 4
        -0x9da5
        -0x9b4501
        -0x3f7b01
        -0x51b7
        -0x9a2442
        -0x2390
        -0x755401
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModScene;->key:Ljava/lang/String;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModScene;->faction:Ljava/lang/String;

    .line 8
    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModScene;->name:Ljava/lang/String;

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModScene;->en:Ljava/lang/String;

    iput-object p6, p0, Lfr/testudo/spacecorsair/mod/ModScene;->es:Ljava/lang/String;

    .line 9
    return-void
.end method

.method static index(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 50
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScene;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScene;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 51
    :goto_10
    return v0

    .line 50
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 51
    :cond_14
    const/4 v0, -0x1

    goto :goto_10
.end method


# virtual methods
.method file()Ljava/lang/String;
    .registers 3

    .prologue
    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "covers/cover_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModScene;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".webp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method label()Ljava/lang/String;
    .registers 4

    .prologue
    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_2a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->ES:[Ljava/lang/String;

    :goto_d
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModScene;->faction:Ljava/lang/String;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v2

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   /   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModScene;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    goto :goto_d
.end method

.method tint()I
    .registers 3

    .prologue
    .line 53
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScene;->TINT:[I

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModScene;->faction:Ljava/lang/String;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v1

    aget v0, v0, v1

    return v0
.end method
