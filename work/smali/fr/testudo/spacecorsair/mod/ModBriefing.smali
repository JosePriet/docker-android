.class final Lfr/testudo/spacecorsair/mod/ModBriefing;
.super Lfr/testudo/spacecorsair/mod/ModLaunchPanel;
.source "ModBriefing.java"


# static fields
.field static final INSTRUCTION:Ljava/lang/String; = "Go to the sector on your ship\'s Map and finish the mission quickly then get back"

.field static final LOSS:Ljava/lang/String; = "video/genesis_recovery.mp4"

.field static final MESSAGE:Ljava/lang/String; = "This is an emergency mission. If you can deal with the crimson reaver ship, you\'ll be set for life, you\'ll receive millions of credits and be known everywhere in space....it should be a piece of cake."

.field static final PRE:Ljava/lang/String; = "video/prologue_prelude.mp4"

.field private static final PRELUDE_MS:[I

.field private static final RECOVERY_MS:[I


# instance fields
.field cache:Ljava/io/File;

.field caption:Landroid/widget/TextView;

.field final done:Ljava/lang/Runnable;

.field elapsed:I

.field playing:Z

.field final recovery:Z

.field final replay:Z

.field shot:I

.field final timeout:Z

.field video:Landroid/widget/VideoView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 16
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->PRELUDE_MS:[I

    .line 17
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_1e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->RECOVERY_MS:[I

    return-void

    .line 16
    :array_12
    .array-data 4
        0x0
        0x1194
        0x2328
        0x34bc
    .end array-data

    .line 17
    :array_1e
    .array-data 4
        0x0
        0x9c4
        0x157c
        0x1f40
        0x2cec
        0x38a4
        0x4650
        0x55f0
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;ILjava/lang/Runnable;)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 28
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;-><init>(Landroid/app/Activity;)V

    .line 20
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->shot:I

    .line 29
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->done:Ljava/lang/Runnable;

    .line 30
    if-eqz p2, :cond_1b

    move v0, v1

    :goto_d
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    .line 31
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1d

    move v0, v1

    :goto_13
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->replay:Z

    .line 32
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1f

    :goto_18
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->timeout:Z

    .line 33
    return-void

    :cond_1b
    move v0, v2

    .line 30
    goto :goto_d

    :cond_1d
    move v0, v2

    .line 31
    goto :goto_13

    :cond_1f
    move v1, v2

    .line 32
    goto :goto_18
.end method

.method static duration(Z)I
    .registers 3

    .prologue
    .line 56
    if-eqz p0, :cond_a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->RECOVERY_MS:[I

    .line 57
    :goto_4
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    return v0

    .line 56
    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->PRELUDE_MS:[I

    goto :goto_4
.end method

.method static scene(ZI)I
    .registers 6

    .prologue
    .line 61
    if-eqz p0, :cond_13

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->RECOVERY_MS:[I

    .line 62
    :goto_4
    const/4 v1, 0x0

    .line 63
    :goto_5
    add-int/lit8 v2, v1, 0x2

    array-length v3, v0

    if-ge v2, v3, :cond_16

    add-int/lit8 v2, v1, 0x1

    aget v2, v0, v2

    if-lt p1, v2, :cond_16

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 61
    :cond_13
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->PRELUDE_MS:[I

    goto :goto_4

    .line 64
    :cond_16
    return v1
.end method


# virtual methods
.method begin()V
    .registers 4

    .prologue
    .line 36
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->show()V

    .line 37
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->movie()V

    .line 44
    :goto_a
    return-void

    .line 38
    :cond_b
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->reset()V

    .line 39
    const-string v0, "cap_reaver"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->art(Ljava/lang/String;)V

    .line 40
    const-string v0, "EMERGENCY  /  LEVEL ???"

    const-string v1, "EMERGENCIA  /  NIVEL ???"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x15

    const/16 v2, -0x3197

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 41
    const-string v0, "This is an emergency mission. If you can deal with the crimson reaver ship, you\'ll be set for life, you\'ll receive millions of credits and be known everywhere in space....it should be a piece of cake."

    const-string v1, "Esta es una misi\u00f3n de emergencia. Si puedes encargarte de la nave de los Crimson Reavers, tendr\u00e1s la vida resuelta, recibir\u00e1s millones de cr\u00e9ditos y te conocer\u00e1n en todo el espacio....deber\u00eda ser pan comido."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x11

    const v2, -0x120a01

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 42
    const-string v0, "Go to the sector on your ship\'s Map and finish the mission quickly then get back"

    const-string v1, "Ve al sector en el mapa de tu nave, termina la misi\u00f3n r\u00e1pido y regresa"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    const v2, -0x8b2901

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->line(Ljava/lang/String;II)Landroid/widget/TextView;

    .line 43
    const-string v0, "begin"

    const-string v1, "Begin"

    const-string v2, "Comenzar"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    goto :goto_a
.end method

.method closePage()V
    .registers 1

    .prologue
    .line 153
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->dismissed(Lfr/testudo/spacecorsair/mod/ModBriefing;)V

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    invoke-super {p0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->closePage()V

    return-void
.end method

.method extract()Ljava/io/File;
    .registers 9

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 99
    .line 101
    :try_start_2
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-eqz v1, :cond_11

    const-string v1, "video/genesis_recovery.mp4"

    :goto_a
    invoke-static {v3, v1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 102
    if-nez v4, :cond_14

    .line 116
    :cond_10
    :goto_10
    return-object v0

    .line 101
    :cond_11
    const-string v1, "video/prologue_prelude.mp4"
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_5d

    goto :goto_a

    .line 104
    :cond_14
    :try_start_14
    const-string v1, "mission-"

    const-string v3, ".mp4"

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v1, v3, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    :try_end_21
    .catchall {:try_start_14 .. :try_end_21} :catchall_63

    move-result-object v1

    .line 105
    :try_start_22
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_43

    .line 107
    const v5, 0x8000

    :try_start_2a
    new-array v5, v5, [B

    .line 109
    :goto_2c
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_55

    .line 110
    add-int/2addr v2, v6

    const v7, 0x895440

    if-le v2, v7, :cond_50

    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2}, Ljava/io/IOException;-><init>()V

    throw v2
    :try_end_3e
    .catchall {:try_start_2a .. :try_end_3e} :catchall_3e

    .line 113
    :catchall_3e
    move-exception v2

    :try_start_3f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v2
    :try_end_43
    .catchall {:try_start_3f .. :try_end_43} :catchall_43

    .line 114
    :catchall_43
    move-exception v2

    move-object v3, v1

    :goto_45
    :try_start_45
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    throw v2
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_49} :catch_49

    .line 116
    :catch_49
    move-exception v1

    :goto_4a
    if-eqz v3, :cond_10

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_10

    .line 111
    :cond_50
    const/4 v7, 0x0

    :try_start_51
    invoke-virtual {v3, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_3e

    goto :goto_2c

    .line 113
    :cond_55
    :try_start_55
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_43

    .line 114
    :try_start_58
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5b} :catch_60

    move-object v0, v1

    .line 115
    goto :goto_10

    .line 116
    :catch_5d
    move-exception v1

    move-object v3, v0

    goto :goto_4a

    :catch_60
    move-exception v2

    move-object v3, v1

    goto :goto_4a

    .line 114
    :catchall_63
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    goto :goto_45
.end method

.method frame(II)V
    .registers 15

    .prologue
    const/4 v11, 0x4

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x1

    .line 156
    const/16 v0, 0x28a

    if-ne p2, v0, :cond_a

    .line 181
    :cond_9
    :goto_9
    return-void

    .line 157
    :cond_a
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->elapsed:I

    .line 158
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->playing:Z

    if-nez v0, :cond_1b

    const/16 v0, 0x5dc

    if-lt p1, v0, :cond_1b

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    .line 159
    :cond_1b
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->scene(ZI)I

    move-result v2

    .line 160
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->shot:I

    if-eq v2, v0, :cond_9

    .line 161
    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->shot:I

    .line 162
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-eqz v0, :cond_cc

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "cap_reaver"

    aput-object v1, v0, v8

    const-string v1, "debris_sheet"

    aput-object v1, v0, v5

    const-string v1, "poi_mining_1"

    aput-object v1, v0, v9

    const-string v1, "poi_outpost_1"

    aput-object v1, v0, v10

    const-string v1, "emblem_warden"

    aput-object v1, v0, v11

    const/4 v1, 0x5

    const-string v3, "poi_outpost_3"

    aput-object v3, v0, v1

    const/4 v1, 0x6

    const-string v3, "poi_outpost_2"

    aput-object v3, v0, v1

    .line 164
    :goto_4c
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-nez v1, :cond_dc

    if-ne v2, v5, :cond_dc

    .line 165
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    const v3, -0x8697

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 166
    const-string v1, "hull_alarm"

    const v3, 0x3f333333    # 0.7f

    const/high16 v4, 0x3f800000    # 1.0f

    const-wide/16 v6, 0x1f4

    invoke-static {v1, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 168
    :goto_66
    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->art(Ljava/lang/String;)V

    .line 169
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-eqz v0, :cond_f7

    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    .line 170
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->timeout:Z

    if-eqz v0, :cond_e5

    const-string v0, "Reaver reinforcements"

    const-string v3, "Refuerzos Reaver"

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_7e
    aput-object v0, v1, v8

    const-string v0, "The Corsair is lost. Mission failed."

    const-string v3, "Se perdi\u00f3 la Corsair. Misi\u00f3n fallida."

    .line 171
    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v5

    const-string v0, "Escape pod \u00b7 One survivor"

    const-string v3, "C\u00e1psula de escape \u00b7 Un sobreviviente"

    .line 172
    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v9

    const-string v0, "Genesis Salvage recovered your pod."

    const-string v3, "El equipo de rescate de G\u00e9nesis recuper\u00f3 tu c\u00e1psula."

    .line 173
    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v10

    const-string v0, "Demoted \u00b7 Pilot licence revoked"

    const-string v3, "Rango reducido \u00b7 Licencia de piloto revocada"

    .line 174
    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v11

    const/4 v0, 0x5

    const-string v3, "Savings seized \u00b7 Bounty unpaid"

    const-string v4, "Ahorros confiscados \u00b7 Recompensa sin cobrar"

    .line 175
    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v0

    const/4 v3, 0x6

    .line 176
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->replay:Z

    if-eqz v0, :cond_ee

    const-string v0, "Returning to your save"

    const-string v4, "Volviendo a tu partida"

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_c0
    aput-object v0, v1, v3

    move-object v0, v1

    .line 180
    :goto_c3
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 163
    :cond_cc
    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "poi_outpost_2"

    aput-object v1, v0, v8

    const-string v1, "emblem_reaver"

    aput-object v1, v0, v5

    const-string v1, "cap_reaver"

    aput-object v1, v0, v9

    goto/16 :goto_4c

    .line 167
    :cond_dc
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    const v3, -0x120a01

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_66

    .line 170
    :cond_e5
    const-string v0, "Hull breach"

    const-string v3, "Brecha en el casco"

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7e

    .line 176
    :cond_ee
    const-string v0, "Genesis \u00b7 Back to your first ship"

    const-string v4, "G\u00e9nesis \u00b7 De vuelta a tu primera nave"

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c0

    .line 177
    :cond_f7
    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "SHIP AI  /  Log 07  \u00b7  Distress call detected"

    const-string v3, "IA DE LA NAVE  /  Registro 07  \u00b7  Se\u00f1al de auxilio detectada"

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    const-string v1, "AMBUSH  /  Radar jammed  \u00b7  Target lock  \u00b7  Incoming fire"

    const-string v3, "EMBOSCADA  /  Radar bloqueado  \u00b7  Objetivo fijado  \u00b7  Fuego enemigo"

    .line 178
    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const-string v1, "Corvette exiting warp  \u00b7  Bloodforge ahead"

    const-string v3, "Corvette saliendo del salto  \u00b7  Bloodforge al frente"

    .line 179
    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v9

    goto :goto_c3
.end method

.method go(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 47
    const-string v0, "begin"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->movie()V

    .line 53
    :cond_b
    :goto_b
    return-void

    .line 48
    :cond_c
    const-string v0, "end"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 49
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    .line 50
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->leave()V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->done:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_b

    .line 51
    :cond_24
    const-string v0, "fly"

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->warp(Ljava/lang/String;)V

    goto :goto_b

    .line 52
    :cond_2a
    const-string v0, "fly"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->leave()V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->done:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_b
.end method

.method movie()V
    .registers 8

    .prologue
    const/16 v6, 0x11

    const/16 v3, 0xe

    const/16 v4, 0xa

    const/4 v5, -0x1

    .line 68
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->reset()V

    .line 69
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 70
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->image:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 73
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    const v1, -0x120a01

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    const v1, -0x19faf4ea

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 74
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v1

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v2

    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 75
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->caption:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const/16 v4, 0x50

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, -0x3197

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 78
    const v1, -0x22faf4ea

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const-string v1, "Skip"

    const-string v2, "Omitir"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModBriefing;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    const-string v1, "end"

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->bind(Landroid/view/View;Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x6c

    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v3

    const/16 v4, 0x30

    invoke-virtual {p0, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;->dp(I)I

    move-result v4

    const/16 v5, 0x35

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->recovery:Z

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->duration(Z)I

    move-result v0

    const-string v1, "end"

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->animate(ILjava/lang/String;)V

    .line 82
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->page:I

    .line 83
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$1;-><init>(Lfr/testudo/spacecorsair/mod/ModBriefing;I)V

    const-string v0, "prologue-media"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 95
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 96
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 3

    .prologue
    .line 141
    invoke-super {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->onWindowFocusChanged(Z)V

    .line 142
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->playing:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    if-eqz v0, :cond_12

    .line 143
    if-eqz p1, :cond_13

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 145
    :cond_12
    :goto_12
    return-void

    .line 143
    :cond_13
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    goto :goto_12
.end method

.method play(Ljava/io/File;)V
    .registers 8

    .prologue
    const/4 v5, -0x1

    .line 120
    new-instance v0, Landroid/widget/VideoView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 121
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    .line 122
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x11

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModBriefing$2;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$2;-><init>(Lfr/testudo/spacecorsair/mod/ModBriefing;Landroid/widget/VideoView;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 126
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModBriefing$3;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$3;-><init>(Lfr/testudo/spacecorsair/mod/ModBriefing;Landroid/widget/VideoView;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 134
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModBriefing$4;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$4;-><init>(Lfr/testudo/spacecorsair/mod/ModBriefing;Landroid/widget/VideoView;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 137
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method stop()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->playing:Z

    .line 149
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    .line 150
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 151
    :cond_12
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->cache:Ljava/io/File;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->cache:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing;->cache:Ljava/io/File;

    .line 152
    :cond_1d
    return-void
.end method
