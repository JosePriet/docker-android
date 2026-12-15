.class public final Lfr/testudo/spacecorsair/mod/ModParts;
.super Ljava/lang/Object;
.source "ModParts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModParts$S;
    }
.end annotation


# static fields
.field static final CLOSE_MS:F = 500.0f

.field static final COVER:I = 0x3

.field static final DILATE:I = 0x6

.field static final DILATE_MS:J = 0x1a4L

.field static final FIRE_HOLD_MS:J = 0x28aL

.field static final FLEX:I = 0x5

.field static final FLEX_DEG:F = 9.0f

.field static final FLUTTER_DEG:F = 3.0f

.field static final GIMBAL:I = 0x1

.field static final GIMBAL_GAIN:F = 0.08f

.field static final GIMBAL_MAX:F = 8.0f

.field static final GLOW:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final HATCH:I = 0x2

.field static final LAUNCH_HOLD_MS:J = 0x708L

.field private static final NONE:[F

.field static final OPEN_MS:F = 180.0f

.field static final PLATE:I = 0x4

.field static final PLATE_DEG:F = 7.0f

.field static final RECOIL:I = 0x0

.field static final RECOIL_MS:J = 0xaaL

.field private static final RES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final ROW:I = 0x8

.field static final SHIELD_HOLD_MS:J = 0x258L

.field static final SKILL_HOLD_MS:J = 0x640L

.field private static final ST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModParts$S;",
            ">;"
        }
    .end annotation
.end field

.field static final STAGGER_MS:J = 0x2dL

.field static final T:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final T_BOOST:I = 0x2

.field static final T_DOOM:I = 0x10

.field static final T_FIRE:I = 0x1

.field static final T_IDLE:I = 0x8

.field static final T_LAUNCH:I = 0x40

.field static final T_SHIELD:I = 0x20

.field static final T_SKILL:I = 0x4

.field static final T_SPEED:I = 0x80

.field static final T_TURN:I = 0x100

.field private static bsp:F

.field private static bw:F

.field private static bx:F

.field private static by:F

.field private static final c0:Lfr/testudo/spacecorsair/engine/Vector2;

.field static volatile skillAt:J

.field private static final tv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tv2:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static tx:Lfr/testudo/spacecorsair/display/Texture;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/16 v7, 0x88

    const/16 v6, 0x60

    const/16 v5, 0x50

    const/16 v4, 0x48

    const/4 v3, 0x3

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    .line 46
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "monolith"

    new-array v2, v5, [F

    fill-array-data v2, :array_118

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "tempest"

    new-array v2, v5, [F

    fill-array-data v2, :array_1bc

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "imperator"

    const/16 v2, 0x58

    new-array v2, v2, [F

    fill-array-data v2, :array_260

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "wraith"

    new-array v2, v6, [F

    fill-array-data v2, :array_314

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "bastille"

    new-array v2, v6, [F

    fill-array-data v2, :array_3d8

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    const/16 v2, 0x78

    new-array v2, v2, [F

    fill-array-data v2, :array_49c

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "leviathan"

    new-array v2, v4, [F

    fill-array-data v2, :array_590

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "moth"

    new-array v2, v7, [F

    fill-array-data v2, :array_624

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "cap_spartan"

    new-array v2, v7, [F

    fill-array-data v2, :array_738

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "spartan_capital_1"

    new-array v2, v4, [F

    fill-array-data v2, :array_84c

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    const-string v1, "spartan_capital_1_stage2"

    new-array v2, v4, [F

    fill-array-data v2, :array_8e0

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    new-array v1, v3, [F

    fill-array-data v1, :array_974

    new-array v2, v3, [F

    fill-array-data v2, :array_97e

    new-array v3, v3, [F

    fill-array-data v3, :array_988

    .line 200
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_b8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ca

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v5, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b8

    .line 201
    :cond_ca
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "monolith"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "leviathan"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v2, "cap_spartan"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    const/4 v0, 0x0

    new-array v0, v0, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->NONE:[F

    .line 208
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    .line 274
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    .line 275
    const-wide/32 v0, -0x1869f

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    .line 313
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 46
    :array_118
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efd566d    # 0.4948f
        0x3e84c2f8    # 0.2593f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3efd566d    # 0.4948f
        0x3e84c2f8    # 0.2593f
        0x0
        0x3f800000    # 1.0f
        0x3eb7e910    # 0.3592f
        0x3f0e353f    # 0.5555f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3eb7e910    # 0.3592f
        0x3f0e353f    # 0.5555f
        0x0
        0x3f800000    # 1.0f
        0x3f22b6ae    # 0.6356f
        0x3f0e353f    # 0.5555f
        0x3cef34d7    # 0.0292f
        0x3cef34d7    # 0.0292f
        0x3f22b6ae    # 0.6356f
        0x3f0e353f    # 0.5555f
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3ec7ef9e    # 0.3905f
        0x3ed096bc    # 0.4074f
        0x3ccccccd    # 0.025f
        0x3d3851ec    # 0.045f
        0x3ec7ef9e    # 0.3905f
        0x3ed096bc    # 0.4074f
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x3f1c0831    # 0.6095f
        0x3ed096bc    # 0.4074f
        0x3ccccccd    # 0.025f
        0x3d3851ec    # 0.045f
        0x3f1c0831    # 0.6095f
        0x3ed096bc    # 0.4074f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ebbe76d    # 0.367f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ebbe76d    # 0.367f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3edcac08    # 0.431f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3edcac08    # 0.431f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f000000    # 0.5f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f000000    # 0.5f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f11eb85    # 0.57f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f11eb85    # 0.57f
        0x3f675f70    # 0.9038f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f224dd3    # 0.634f
        0x3f6f5c29    # 0.935f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f224dd3    # 0.634f
        0x3f675f70    # 0.9038f
    .end array-data

    .line 58
    :array_1bc
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efa9fbe    # 0.4895f
        0x3ebad42c    # 0.3649f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3efa9fbe    # 0.4895f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3eb4af4f    # 0.3529f
        0x3f204817    # 0.6261f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3eb4af4f    # 0.3529f
        0x3f204817    # 0.6261f
        0x0
        0x3f800000    # 1.0f
        0x3f219ce0    # 0.6313f
        0x3f204817    # 0.6261f
        0x3d09a027    # 0.0336f
        0x3d09a027    # 0.0336f
        0x3f219ce0    # 0.6313f
        0x3f204817    # 0.6261f
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x3f000000    # 0.5f
        0x3f1020c5    # 0.563f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3f1020c5    # 0.563f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eb5c28f    # 0.355f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eb5c28f    # 0.355f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed47ae1    # 0.415f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ed47ae1    # 0.415f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef126e9    # 0.471f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ef126e9    # 0.471f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f076c8b    # 0.529f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f076c8b    # 0.529f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f15c28f    # 0.585f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f15c28f    # 0.585f
        0x3f66b50b    # 0.9012f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f251eb8    # 0.645f
        0x3f6e147b    # 0.93f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f251eb8    # 0.645f
        0x3f66b50b    # 0.9012f
    .end array-data

    .line 70
    :array_260
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f014e3c    # 0.5051f
        0x3e95c28f    # 0.2925f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3f014e3c    # 0.5051f
        0x3e95c28f    # 0.2925f
        0x0
        0x3f800000    # 1.0f
        0x3ecbd3c3    # 0.3981f
        0x3eea71de    # 0.4579f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3ecbd3c3    # 0.3981f
        0x3eea71de    # 0.4579f
        0x0
        0x3f800000    # 1.0f
        0x3f1cb924    # 0.6122f
        0x3eea71de    # 0.4579f
        0x3d016f00    # 0.0316f
        0x3d016f00    # 0.0316f
        0x3f1cb924    # 0.6122f
        0x3eea71de    # 0.4579f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e83afb8    # 0.2572f
        0x3ee10625    # 0.4395f
        0x3d0f5c29    # 0.035f
        0x3d75c28f    # 0.06f
        0x3e930be1    # 0.2872f
        0x3ecc8b44    # 0.3995f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f3e2824    # 0.7428f
        0x3ee10625    # 0.4395f
        0x3d0f5c29    # 0.035f
        0x3d75c28f    # 0.06f
        0x3f367a10    # 0.7128f
        0x3ecc8b44    # 0.3995f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3eceb1c4    # 0.4037f
        0x3e3126e9    # 0.173f
        0x3ca3d70a    # 0.02f
        0x3cd4fdf4    # 0.026f
        0x3eceb1c4    # 0.4037f
        0x3e3126e9    # 0.173f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f18a71e    # 0.5963f
        0x3e3126e9    # 0.173f
        0x3ca3d70a    # 0.02f
        0x3cd4fdf4    # 0.026f
        0x3f18a71e    # 0.5963f
        0x3e3126e9    # 0.173f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed2f1aa    # 0.412f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ed2f1aa    # 0.412f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef126e9    # 0.471f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3ef126e9    # 0.471f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f072b02    # 0.528f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f072b02    # 0.528f
        0x3f6617c2    # 0.8988f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1645a2    # 0.587f
        0x3f6e147b    # 0.93f
        0x3cd4fdf4    # 0.026f
        0x3cff9724    # 0.0312f
        0x3f1645a2    # 0.587f
        0x3f6617c2    # 0.8988f
    .end array-data

    .line 83
    :array_314
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efcfaad    # 0.4941f
        0x3eb63886    # 0.3559f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3efcfaad    # 0.4941f
        0x3eb63886    # 0.3559f
        0x0
        0x3f800000    # 1.0f
        0x3ea902de    # 0.3301f
        0x3f0dd2f2    # 0.554f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3ea902de    # 0.3301f
        0x3f0dd2f2    # 0.554f
        0x0
        0x3f800000    # 1.0f
        0x3f2b7e91    # 0.6699f
        0x3f0dd2f2    # 0.554f
        0x3d19999a    # 0.0375f
        0x3d19999a    # 0.0375f
        0x3f2b7e91    # 0.6699f
        0x3f0dd2f2    # 0.554f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3ef6c8b4    # 0.482f
        0x3cc49ba6    # 0.024f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3ef6c8b4    # 0.482f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e81ff2e    # 0.2539f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3e8c3c9f    # 0.2739f
        0x3f045a1d    # 0.517f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f3f0069    # 0.7461f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3d75c28f    # 0.06f
        0x3f39e1b1    # 0.7261f
        0x3f045a1d    # 0.517f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eb95810    # 0.362f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eb95810    # 0.362f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ed1eb85    # 0.41f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ed1eb85    # 0.41f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eeb020c    # 0.459f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eeb020c    # 0.459f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0a7efa    # 0.541f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f0a7efa    # 0.541f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f170a3d    # 0.59f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f170a3d    # 0.59f
        0x3f636113    # 0.8882f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2353f8    # 0.638f
        0x3f6ac083    # 0.917f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2353f8    # 0.638f
        0x3f636113    # 0.8882f
    .end array-data

    .line 97
    :array_3d8
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3effbe77    # 0.4995f
        0x3e95f6fd    # 0.2929f
        0x3d02a993    # 0.0319f
        0x3d02a993    # 0.0319f
        0x3effbe77    # 0.4995f
        0x3e95f6fd    # 0.2929f
        0x0
        0x3f800000    # 1.0f
        0x3ea84b5e    # 0.3287f
        0x3f14bc6a    # 0.581f
        0x3d15182b    # 0.0364f
        0x3d15182b    # 0.0364f
        0x3ea84b5e    # 0.3287f
        0x3f14bc6a    # 0.581f
        0x0
        0x3f800000    # 1.0f
        0x3f2b98c8    # 0.6703f
        0x3f14bc6a    # 0.581f
        0x3d15182b    # 0.0364f
        0x3d15182b    # 0.0364f
        0x3f2b98c8    # 0.6703f
        0x3f14bc6a    # 0.581f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3ed6872b    # 0.419f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3ed6872b    # 0.419f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3ecb4396    # 0.397f
        0x3edfbe77    # 0.437f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3ecb4396    # 0.397f
        0x3edfbe77    # 0.437f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
        0x3f1a5e35    # 0.603f
        0x3edfbe77    # 0.437f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3f1a5e35    # 0.603f
        0x3edfbe77    # 0.437f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ea24dd3    # 0.317f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ea24dd3    # 0.317f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ebd70a4    # 0.37f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3ebd70a4    # 0.37f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3eda9fbe    # 0.427f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f12b021    # 0.573f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2147ae    # 0.63f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2147ae    # 0.63f
        0x3f604ea5    # 0.8762f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2ed917    # 0.683f
        0x3f67ae14    # 0.905f
        0x3cc49ba6    # 0.024f
        0x3cebedfa    # 0.0288f
        0x3f2ed917    # 0.683f
        0x3f604ea5    # 0.8762f
    .end array-data

    .line 111
    :array_49c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3eb61134    # 0.3556f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3eb61134    # 0.3556f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3eb61134    # 0.3556f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3eb61134    # 0.3556f
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3efb22d1    # 0.4905f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3efb22d1    # 0.4905f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3efb22d1    # 0.4905f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3efb22d1    # 0.4905f
        0x0
        0x3f800000    # 1.0f
        0x3ec9374c    # 0.393f
        0x3f2703b0    # 0.6524f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3ec9374c    # 0.393f
        0x3f2703b0    # 0.6524f
        0x0
        0x3f800000    # 1.0f
        0x3f1a233a    # 0.6021f
        0x3f2703b0    # 0.6524f
        0x3c9fbe77    # 0.0195f
        0x3c9fbe77    # 0.0195f
        0x3f1a233a    # 0.6021f
        0x3f2703b0    # 0.6524f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3edd2f1b    # 0.432f
        0x3e0f5c29    # 0.14f
        0x3d0f5c29    # 0.035f
        0x3dae147b    # 0.085f
        0x3eeb851f    # 0.46f
        0x3e666666    # 0.225f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
        0x3f116873    # 0.568f
        0x3e0f5c29    # 0.14f
        0x3d0f5c29    # 0.035f
        0x3dae147b    # 0.085f
        0x3f0a3d71    # 0.54f
        0x3e666666    # 0.225f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec18937    # 0.378f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3ec18937    # 0.378f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3eda9fbe    # 0.427f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef3b646    # 0.476f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3ef3b646    # 0.476f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0624dd    # 0.524f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f0624dd    # 0.524f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f12b021    # 0.573f
        0x3f6710cb    # 0.9026f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1f3b64    # 0.622f
        0x3f6dd2f2    # 0.929f
        0x3cb43958    # 0.022f
        0x3cd844d0    # 0.0264f
        0x3f1f3b64    # 0.622f
        0x3f6710cb    # 0.9026f
    .end array-data

    .line 128
    :array_590
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3ee978d5    # 0.456f
        0x3d6978d5    # 0.057f
        0x3c75c28f    # 0.015f
        0x3d3851ec    # 0.045f
        0x3eef9db2    # 0.468f
        0x3dcccccd    # 0.1f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x3f0b4396    # 0.544f
        0x3d6978d5    # 0.057f
        0x3c75c28f    # 0.015f
        0x3d3851ec    # 0.045f
        0x3f083127    # 0.532f
        0x3dcccccd    # 0.1f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3eda9fbe    # 0.427f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3eda9fbe    # 0.427f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3eda9fbe    # 0.427f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3eda9fbe    # 0.427f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f12a993    # 0.5729f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3f12a993    # 0.5729f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3f12a993    # 0.5729f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3f12a993    # 0.5729f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f2b923a    # 0.6702f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3ec10625    # 0.377f
        0x3f2b923a    # 0.6702f
        0x0
        0x3f800000    # 1.0f
        0x3f1eb852    # 0.62f
        0x3f2b923a    # 0.6702f
        0x3c70d845    # 0.0147f
        0x3c70d845    # 0.0147f
        0x3f1eb852    # 0.62f
        0x3f2b923a    # 0.6702f
        0x40000000    # 2.0f
        0x41800000    # 16.0f
        0x3f000000    # 0.5f
        0x3f3d013b    # 0.7383f
        0x3cb43958    # 0.022f
        0x3cd4fdf4    # 0.026f
        0x3f000000    # 0.5f
        0x3f3d013b    # 0.7383f
    .end array-data

    .line 139
    :array_624
    .array-data 4
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3e8cbfb1    # 0.2749f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3e8cbfb1    # 0.2749f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3e8cbfb1    # 0.2749f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3e8cbfb1    # 0.2749f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3ed6872b    # 0.419f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3ed6872b    # 0.419f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3ed6872b    # 0.419f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3ed6872b    # 0.419f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3e418937    # 0.189f
        0x3f126e98    # 0.572f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3e99999a    # 0.3f
        0x3f126e98    # 0.572f
        0x40800000    # 4.0f
        0x40000000    # 2.0f
        0x3f4f9db2    # 0.811f
        0x3f126e98    # 0.572f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x3f333333    # 0.7f
        0x3f126e98    # 0.572f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3e1eb852    # 0.155f
        0x3f50a3d7    # 0.815f
        0x3d23d70a    # 0.04f
        0x3d99999a    # 0.075f
        0x3e3d70a4    # 0.185f
        0x3f3eb852    # 0.745f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x3f5851ec    # 0.845f
        0x3f50a3d7    # 0.815f
        0x3d23d70a    # 0.04f
        0x3d99999a    # 0.075f
        0x3f50a3d7    # 0.815f
        0x3f3eb852    # 0.745f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3e8cbfb1    # 0.2749f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3e8cbfb1    # 0.2749f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3edfbe77    # 0.437f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3edfbe77    # 0.437f
        0x0
        0x3f800000    # 1.0f
        0x3ef6e2eb    # 0.4822f
        0x3f195810    # 0.599f
        0x3d116873    # 0.0355f
        0x3d116873    # 0.0355f
        0x3ef6e2eb    # 0.4822f
        0x3f195810    # 0.599f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec39581    # 0.382f
        0x3f604189    # 0.876f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ec39581    # 0.382f
        0x3f5a1cac    # 0.852f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eda9fbe    # 0.427f
        0x3f65a1cb    # 0.897f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3eda9fbe    # 0.427f
        0x3f5f7cee    # 0.873f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ef1a9fc    # 0.472f
        0x3f6bc6a8    # 0.921f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3ef1a9fc    # 0.472f
        0x3f65a1cb    # 0.897f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0624dd    # 0.524f
        0x3f6bc6a8    # 0.921f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f0624dd    # 0.524f
        0x3f65a1cb    # 0.897f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f12b021    # 0.573f
        0x3f65a1cb    # 0.897f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f12b021    # 0.573f
        0x3f5f7cee    # 0.873f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1d2f1b    # 0.614f
        0x3f604189    # 0.876f
        0x3ca3d70a    # 0.02f
        0x3cc49ba6    # 0.024f
        0x3f1d2f1b    # 0.614f
        0x3f5a1cac    # 0.852f
    .end array-data

    .line 158
    :array_738
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3ebad42c    # 0.3649f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3ebad42c    # 0.3649f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3ebad42c    # 0.3649f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3ef22d0e    # 0.473f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3ef22d0e    # 0.473f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3ef22d0e    # 0.473f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3f195810    # 0.599f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3f195810    # 0.599f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3f195810    # 0.599f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3f195810    # 0.599f
        0x0
        0x3f800000    # 1.0f
        0x3ecb6ae8    # 0.3973f
        0x3f4089a0    # 0.7521f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3ecb6ae8    # 0.3973f
        0x3f4089a0    # 0.7521f
        0x0
        0x3f800000    # 1.0f
        0x3f1cac08    # 0.612f
        0x3f4089a0    # 0.7521f
        0x3c9930be    # 0.0187f
        0x3c9930be    # 0.0187f
        0x3f1cac08    # 0.612f
        0x3f4089a0    # 0.7521f
        0x40400000    # 3.0f
        0x43000000    # 128.0f
        0x3f000000    # 0.5f
        0x3f204817    # 0.6261f
        0x3d0f5c29    # 0.035f
        0x3d23d70a    # 0.04f
        0x3f000000    # 0.5f
        0x3f204817    # 0.6261f
        0x40800000    # 4.0f
        0x42100000    # 36.0f
        0x3eac56d6    # 0.3366f
        0x3f0b851f    # 0.545f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3eb923a3    # 0.3616f
        0x3f0b851f    # 0.545f
        0x40800000    # 4.0f
        0x42100000    # 36.0f
        0x3f29d495    # 0.6634f
        0x3f0b851f    # 0.545f
        0x3ccccccd    # 0.025f
        0x3d4ccccd    # 0.05f
        0x3f236e2f    # 0.6384f
        0x3f0b851f    # 0.545f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ea872b0    # 0.329f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ea872b0    # 0.329f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ec5a1cb    # 0.386f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ec5a1cb    # 0.386f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3ee2d0e5    # 0.443f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3ee2d0e5    # 0.443f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f0e978d    # 0.557f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f0e978d    # 0.557f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f1d2f1b    # 0.614f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f1d2f1b    # 0.614f
        0x3f5ef9db    # 0.871f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2bc6a8    # 0.671f
        0x3f66a7f0    # 0.901f
        0x3ccccccd    # 0.025f
        0x3cf5c28f    # 0.03f
        0x3f2bc6a8    # 0.671f
        0x3f5ef9db    # 0.871f
    .end array-data

    .line 177
    :array_84c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3efef9db    # 0.498f
        0x3e800000    # 0.25f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3efef9db    # 0.498f
        0x3e800000    # 0.25f
        0x0
        0x3f800000    # 1.0f
        0x3ec3126f    # 0.381f
        0x3f0f5c29    # 0.56f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3ec3126f    # 0.381f
        0x3f0f5c29    # 0.56f
        0x0
        0x3f800000    # 1.0f
        0x3f1d70a4    # 0.615f
        0x3f0f5c29    # 0.56f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f1d70a4    # 0.615f
        0x3f0f5c29    # 0.56f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e970a3d    # 0.295f
        0x3eeb020c    # 0.459f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e970a3d    # 0.295f
        0x3eeb020c    # 0.459f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f347ae1    # 0.705f
        0x3eeb020c    # 0.459f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f347ae1    # 0.705f
        0x3eeb020c    # 0.459f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e970a3d    # 0.295f
        0x3f251eb8    # 0.645f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e970a3d    # 0.295f
        0x3f251eb8    # 0.645f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f347ae1    # 0.705f
        0x3f251eb8    # 0.645f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f347ae1    # 0.705f
        0x3f251eb8    # 0.645f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eac8b44    # 0.337f
        0x3f5d70a4    # 0.865f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3eac8b44    # 0.337f
        0x3f4b020c    # 0.793f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f29ba5e    # 0.663f
        0x3f5d70a4    # 0.865f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3f29ba5e    # 0.663f
        0x3f4b020c    # 0.793f
    .end array-data

    .line 188
    :array_8e0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e851eb8    # 0.26f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f000000    # 0.5f
        0x3e851eb8    # 0.26f
        0x0
        0x3f800000    # 1.0f
        0x3ec10625    # 0.377f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3ec10625    # 0.377f
        0x3f126e98    # 0.572f
        0x0
        0x3f800000    # 1.0f
        0x3f1ef9db    # 0.621f
        0x3f126e98    # 0.572f
        0x3cf5c28f    # 0.03f
        0x3cf5c28f    # 0.03f
        0x3f1ef9db    # 0.621f
        0x3f126e98    # 0.572f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e8bc6a8    # 0.273f
        0x3ef020c5    # 0.469f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e8bc6a8    # 0.273f
        0x3ef020c5    # 0.469f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f3a1cac    # 0.727f
        0x3ef020c5    # 0.469f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f3a1cac    # 0.727f
        0x3ef020c5    # 0.469f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3e8bc6a8    # 0.273f
        0x3f276c8b    # 0.654f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3e8bc6a8    # 0.273f
        0x3f276c8b    # 0.654f
        0x40000000    # 2.0f
        0x42800000    # 64.0f
        0x3f3a1cac    # 0.727f
        0x3f276c8b    # 0.654f
        0x3ce56042    # 0.028f
        0x3d4ccccd    # 0.05f
        0x3f3a1cac    # 0.727f
        0x3f276c8b    # 0.654f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3eab020c    # 0.334f
        0x3f600000    # 0.875f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3eab020c    # 0.334f
        0x3f4d9168    # 0.803f
        0x3f800000    # 1.0f
        0x43800000    # 256.0f
        0x3f2a7efa    # 0.666f
        0x3f600000    # 0.875f
        0x3d75c28f    # 0.06f
        0x3d9374bc    # 0.072f
        0x3f2a7efa    # 0.666f
        0x3f4d9168    # 0.803f
    .end array-data

    .line 199
    :array_974
    .array-data 4
        0x3f000000    # 0.5f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    :array_97e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3eb33333    # 0.35f
    .end array-data

    :array_988
    .array-data 4
        0x3f800000    # 1.0f
        0x3ee66666    # 0.45f
        0x3e19999a    # 0.15f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static at(FF)V
    .registers 7

    .prologue
    const/high16 v4, 0x3f000000    # 0.5f

    .line 439
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 440
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    sub-float v2, p0, v4

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    sub-float v3, p1, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 441
    return-void
.end method

.method private static copy(FFFFFFFFFFF)V
    .registers 26

    .prologue
    .line 445
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 446
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->c0:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v2, p4, v2

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    add-float v2, v2, p7

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v3, p5, v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    add-float v3, v3, p8

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 447
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    sget v1, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    add-float v1, v1, p6

    sub-float v2, p0, p4

    sget v3, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v2, v3

    mul-float v2, v2, p9

    sub-float v3, p1, p5

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    mul-float v3, v3, p9

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 448
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, p2

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    mul-float v3, v3, p9

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v4, v4, p3

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v4, v5

    mul-float v4, v4, p9

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    add-float v5, v5, p6

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    sub-float v11, p0, p2

    sub-float v12, p1, p3

    add-float v13, p0, p2

    add-float v14, p1, p3

    move/from16 v9, p10

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 449
    return-void
.end method

.method private static dark(FFFFFFFF)V
    .registers 23

    .prologue
    .line 458
    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_8

    .line 462
    :goto_7
    return-void

    .line 459
    :cond_8
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 460
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 461
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, p2

    sget v4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v4, v4, p3

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    mul-float/2addr v4, v5

    sget v5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    const/4 v10, 0x0

    sub-float v11, p0, p2

    sub-float v12, p1, p3

    add-float v13, p0, p2

    add-float v14, p1, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_7
.end method

.method private static doom()Z
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 306
    :try_start_1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->busy()Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->overcharged()Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    const/4 v0, 0x1

    .line 308
    :cond_e
    :goto_e
    return v0

    .line 307
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method static draw(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFFFJ)V
    .registers 42

    .prologue
    .line 322
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->parts(Ljava/lang/String;)[F

    move-result-object v27

    .line 323
    if-eqz v27, :cond_8

    if-nez p0, :cond_9

    .line 435
    :cond_8
    :goto_8
    return-void

    .line 324
    :cond_9
    sget-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 326
    :try_start_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOk()Z

    move-result v4

    if-eqz v4, :cond_26

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_26

    sget v4, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_22} :catch_53a
    .catchall {:try_start_b .. :try_end_22} :catchall_545

    const/16 v5, 0xfa

    if-ge v4, v5, :cond_2f

    .line 431
    :cond_26
    sput-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 432
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 433
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_8

    .line 327
    :cond_2f
    :try_start_2f
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v7

    .line 328
    if-eqz v7, :cond_39

    iget v4, v7, Lfr/testudo/spacecorsair/display/Texture;->name:I
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_37} :catch_53a
    .catchall {:try_start_2f .. :try_end_37} :catchall_545

    if-gtz v4, :cond_42

    .line 431
    :cond_39
    sput-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 432
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 433
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_8

    .line 329
    :cond_42
    :try_start_42
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfr/testudo/spacecorsair/mod/ModParts$S;

    .line 330
    if-nez v4, :cond_553

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModParts$S;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModParts$S;-><init>()V

    move-wide/from16 v0, p6

    iput-wide v0, v4, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v5, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v26, v4

    .line 331
    :goto_60
    move-object/from16 v0, v26

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sub-long v4, p6, v4

    const-wide/16 v8, 0xfa

    cmp-long v4, v4, v8

    if-lez v4, :cond_77

    const/high16 v4, 0x7fc00000    # Float.NaN

    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    const/4 v4, 0x0

    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    .line 332
    :cond_77
    const-wide/16 v4, 0x0

    const-wide/16 v8, 0x64

    move-object/from16 v0, v26

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    sub-long v10, p6, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v0, v4

    move/from16 v29, v0

    .line 333
    move-wide/from16 v0, p6

    move-object/from16 v2, v26

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModParts$S;->last:J

    .line 335
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v4, :cond_27d

    const/4 v4, 0x0

    move v5, v4

    .line 336
    :goto_9a
    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    move/from16 v0, v29

    neg-float v6, v0

    float-to-double v8, v6

    const-wide v10, 0x40dd4c0000000000L    # 30000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v4, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    .line 337
    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    sub-float v6, v5, v6

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x457a0000    # 4000.0f

    div-float v9, v29, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v6, v8

    add-float/2addr v4, v6

    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    .line 338
    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_107

    const/4 v4, 0x0

    cmpl-float v4, v29, v4

    if-lez v4, :cond_107

    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    sub-float v6, p5, v6

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModParts;->wrap(F)F

    move-result v6

    const/high16 v8, 0x447a0000    # 1000.0f

    mul-float/2addr v6, v8

    div-float v6, v6, v29

    move-object/from16 v0, v26

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    sub-float/2addr v6, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x43160000    # 150.0f

    div-float v9, v29, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v6, v8

    add-float/2addr v4, v6

    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    .line 339
    :cond_107
    move/from16 v0, p5

    move-object/from16 v1, v26

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    .line 340
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModV34;->shieldFrac(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v4

    .line 341
    const/4 v6, 0x0

    cmpl-float v6, v4, v6

    if-ltz v6, :cond_137

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    const/4 v8, 0x0

    cmpl-float v6, v6, v8

    if-ltz v6, :cond_137

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    const v8, 0x38d1b717    # 1.0E-4f

    add-float/2addr v6, v8

    cmpl-float v6, v4, v6

    if-lez v6, :cond_137

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_137

    move-wide/from16 v0, p6

    move-object/from16 v2, v26

    iput-wide v0, v2, Lfr/testudo/spacecorsair/mod/ModParts$S;->shieldUpAt:J

    .line 342
    :cond_137
    move-object/from16 v0, v26

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    .line 343
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v4, :cond_288

    move-object/from16 v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v4, v0

    iget-boolean v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    move v6, v4

    .line 346
    :goto_149
    if-nez v6, :cond_195

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v4, :cond_16d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->overCap()Z

    move-result v4

    if-nez v4, :cond_195

    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v8

    if-lez v4, :cond_16d

    const v4, 0x3f59999a    # 0.85f

    move-object/from16 v0, v26

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v8

    cmpl-float v4, v5, v4

    if-gtz v4, :cond_195

    :cond_16d
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v4, :cond_2b2

    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v8

    if-lez v4, :cond_2b2

    const v4, 0x3f59999a    # 0.85f

    move-object/from16 v0, v26

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v8

    cmpl-float v4, v5, v4

    if-lez v4, :cond_2b2

    const v4, 0x3f866666    # 1.05f

    move-object/from16 v0, v26

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    mul-float/2addr v4, v8

    cmpl-float v4, v5, v4

    if-lez v4, :cond_2b2

    :cond_195
    const/4 v4, 0x1

    move v5, v4

    .line 348
    :goto_197
    const/16 v4, 0x108

    .line 349
    move-object/from16 v0, v26

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v8, p6, v8

    const-wide/16 v10, 0x28a

    cmp-long v8, v8, v10

    if-gez v8, :cond_1a7

    const/16 v4, 0x109

    .line 350
    :cond_1a7
    if-eqz v6, :cond_1ab

    or-int/lit8 v4, v4, 0x2

    .line 351
    :cond_1ab
    if-eqz v5, :cond_1af

    or-int/lit16 v4, v4, 0x80

    .line 352
    :cond_1af
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v5, :cond_1c1

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    sub-long v8, p6, v8

    const-wide/16 v10, 0x640

    cmp-long v5, v8, v10

    if-gez v5, :cond_1c1

    or-int/lit8 v4, v4, 0x4

    .line 353
    :cond_1c1
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v5, :cond_1cf

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModParts;->doom()Z

    move-result v5

    if-eqz v5, :cond_1cf

    or-int/lit8 v4, v4, 0x10

    .line 354
    :cond_1cf
    move-object/from16 v0, v26

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shieldUpAt:J

    sub-long v8, p6, v8

    const-wide/16 v10, 0x258

    cmp-long v5, v8, v10

    if-gez v5, :cond_1dd

    or-int/lit8 v4, v4, 0x20

    .line 355
    :cond_1dd
    move-object/from16 v0, v26

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->launchAt:J

    sub-long v8, p6, v8

    const-wide/16 v10, 0x708

    cmp-long v5, v8, v10

    if-gez v5, :cond_54f

    or-int/lit8 v4, v4, 0x40

    move/from16 v25, v4

    .line 356
    :goto_1ed
    move-object/from16 v0, v27

    array-length v4, v0

    div-int/lit8 v30, v4, 0x8

    .line 357
    move-object/from16 v0, v26

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    if-eqz v4, :cond_201

    move-object/from16 v0, v26

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    array-length v4, v4

    move/from16 v0, v30

    if-eq v4, v0, :cond_209

    :cond_201
    move/from16 v0, v30

    new-array v4, v0, [F

    move-object/from16 v0, v26

    iput-object v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    .line 358
    :cond_209
    const/4 v4, 0x1

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 359
    sput-object v7, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sput p2, Lfr/testudo/spacecorsair/mod/ModParts;->bx:F

    sput p3, Lfr/testudo/spacecorsair/mod/ModParts;->by:F

    sput p4, Lfr/testudo/spacecorsair/mod/ModParts;->bw:F

    sput p5, Lfr/testudo/spacecorsair/mod/ModParts;->bsp:F

    .line 360
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModParts;->glowOf(Ljava/lang/String;)[F

    move-result-object v31

    .line 361
    const/16 v23, 0x0

    .line 362
    const/4 v4, 0x0

    move/from16 v24, v4

    :goto_21f
    move/from16 v0, v24

    move/from16 v1, v30

    if-ge v0, v1, :cond_530

    .line 363
    mul-int/lit8 v9, v24, 0x8

    aget v4, v27, v9

    float-to-int v12, v4

    add-int/lit8 v4, v9, 0x1

    aget v4, v27, v4

    float-to-int v13, v4

    .line 364
    add-int/lit8 v4, v9, 0x2

    aget v4, v27, v4

    add-int/lit8 v5, v9, 0x3

    aget v5, v27, v5

    add-int/lit8 v6, v9, 0x4

    aget v6, v27, v6

    add-int/lit8 v7, v9, 0x5

    aget v7, v27, v7

    add-int/lit8 v8, v9, 0x6

    aget v8, v27, v8

    add-int/lit8 v9, v9, 0x7

    aget v9, v27, v9

    .line 365
    move-object/from16 v0, v26

    iget-object v11, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    move-object/from16 v0, v26

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    aget v14, v10, v24

    and-int v10, v13, v25

    if-eqz v10, :cond_2b6

    const/4 v10, 0x1

    :goto_256
    move/from16 v0, v29

    invoke-static {v14, v0, v10}, Lfr/testudo/spacecorsair/mod/ModParts;->step(FFZ)F

    move-result v10

    aput v10, v11, v24

    .line 366
    move-object/from16 v0, v26

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->open:[F

    aget v10, v10, v24

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModParts;->ease(F)F

    move-result v32

    .line 367
    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v10, v4, v10

    if-gez v10, :cond_2b8

    const/high16 v10, -0x40800000    # -1.0f

    move v11, v10

    .line 368
    :goto_271
    packed-switch v12, :pswitch_data_558

    move/from16 v4, v23

    .line 362
    :goto_276
    add-int/lit8 v5, v24, 0x1

    move/from16 v24, v5

    move/from16 v23, v4

    goto :goto_21f

    .line 335
    :cond_27d
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4}, Lfr/testudo/spacecorsair/engine/Vector2;->length()F

    move-result v4

    move v5, v4

    goto/16 :goto_9a

    .line 344
    :cond_288
    move-object/from16 v0, v26

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v6

    if-lez v4, :cond_2ae

    const v4, 0x3f8f5c29    # 1.12f

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->ema:F

    mul-float/2addr v4, v6

    cmpl-float v4, v5, v4

    if-lez v4, :cond_2ae

    const v4, 0x3f666666    # 0.9f

    move-object/from16 v0, v26

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->top:F

    mul-float/2addr v4, v6

    cmpl-float v4, v5, v4

    if-lez v4, :cond_2ae

    const/4 v4, 0x1

    move v6, v4

    goto/16 :goto_149

    :cond_2ae
    const/4 v4, 0x0

    move v6, v4

    goto/16 :goto_149

    .line 346
    :cond_2b2
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_197

    .line 365
    :cond_2b6
    const/4 v10, 0x0

    goto :goto_256

    .line 367
    :cond_2b8
    const/high16 v10, 0x3f800000    # 1.0f

    move v11, v10

    goto :goto_271

    .line 370
    :pswitch_2bc
    move-object/from16 v0, v26

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v8, p6, v8

    add-int/lit8 v15, v23, 0x1

    rem-int/lit8 v10, v23, 0x4

    int-to-long v10, v10

    const-wide/16 v12, 0x2d

    mul-long/2addr v10, v12

    sub-long/2addr v8, v10

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModParts;->recoil(J)F

    move-result v16

    .line 371
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v16, v8

    if-gtz v8, :cond_2d8

    move v4, v15

    goto :goto_276

    .line 372
    :cond_2d8
    const/4 v10, 0x0

    const/4 v11, 0x0

    const v8, 0x3e99999a    # 0.3f

    mul-float v8, v8, v16

    mul-float/2addr v8, v7

    mul-float v12, v8, p4

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3d23d70a    # 0.04f

    mul-float v9, v9, v16

    sub-float v13, v8, v9

    const/high16 v14, 0x3f800000    # 1.0f

    move v8, v4

    move v9, v5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    .line 373
    sub-float/2addr v5, v7

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 374
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v8, v7, p4

    const v9, 0x3fcccccd    # 1.6f

    mul-float v17, v8, v9

    mul-float v7, v7, p4

    const v8, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v7

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const v7, 0x3ee66666    # 0.45f

    mul-float v13, v7, v16

    const/4 v14, 0x1

    move/from16 v7, v17

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    move v4, v15

    .line 375
    goto/16 :goto_276

    .line 378
    :pswitch_323
    move-object/from16 v0, v26

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->turn:F

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModParts;->gimbal(F)F

    move-result v10

    .line 379
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3ecccccd    # 0.4f

    cmpg-float v11, v11, v12

    if-gez v11, :cond_33a

    move/from16 v4, v23

    goto/16 :goto_276

    .line 380
    :cond_33a
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    .line 381
    goto/16 :goto_276

    .line 384
    :pswitch_347
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v32, v8

    if-gtz v8, :cond_352

    move/from16 v4, v23

    goto/16 :goto_276

    .line 385
    :cond_352
    const v8, 0x3cf5c28f    # 0.03f

    const v9, 0x3cf5c28f    # 0.03f

    const v10, 0x3d23d70a    # 0.04f

    const v11, 0x3f6b851f    # 0.92f

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModParts;->dark(FFFFFFFF)V

    .line 386
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 387
    const-string v8, "fx_glow"

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v6

    mul-float v11, v11, p4

    const v12, 0x3ecccccd    # 0.4f

    add-float v12, v12, v32

    mul-float/2addr v11, v12

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v12, v7

    mul-float v12, v12, p4

    const v13, 0x3f99999a    # 1.2f

    mul-float/2addr v12, v13

    const/4 v13, 0x0

    aget v14, v31, v13

    const/4 v13, 0x1

    aget v15, v31, v13

    const/4 v13, 0x2

    aget v16, v31, v13

    const v13, 0x3f0ccccd    # 0.55f

    mul-float v17, v13, v32

    const/16 v18, 0x1

    move/from16 v13, p5

    invoke-static/range {v8 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 388
    mul-float v8, v32, v6

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v8, v9

    mul-float v8, v8, p4

    .line 389
    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v6, v9

    sub-float v9, v4, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v6, v10

    neg-float v11, v8

    invoke-static {v9, v5, v10, v7, v11}, Lfr/testudo/spacecorsair/mod/ModParts;->half(FFFFF)V

    .line 390
    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v6, v9

    add-float/2addr v4, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModParts;->half(FFFFF)V

    move/from16 v4, v23

    .line 391
    goto/16 :goto_276

    .line 394
    :pswitch_3bc
    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v8, v32, v8

    if-gtz v8, :cond_3c7

    move/from16 v4, v23

    goto/16 :goto_276

    .line 395
    :cond_3c7
    sub-float v20, v5, v7

    sub-float/2addr v5, v7

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v8, v7

    mul-float v8, v8, v32

    add-float v22, v5, v8

    .line 396
    const/4 v5, 0x1

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 397
    add-float v5, v20, v22

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v5, v8

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 398
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    mul-float v11, v5, p4

    sub-float v5, v22, v20

    mul-float v12, v5, p4

    const v14, 0x3e4ccccd    # 0.2f

    const v15, 0x3e570a3d    # 0.21f

    const v16, 0x3e75c28f    # 0.24f

    const v17, 0x3f733333    # 0.95f

    const/16 v18, 0x0

    sub-float v19, v4, v6

    add-float v21, v4, v6

    move/from16 v13, p5

    invoke-static/range {v8 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 399
    sub-float v5, v4, v6

    move/from16 v0, v22

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 400
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->set(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 401
    add-float/2addr v4, v6

    move/from16 v0, v22

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 402
    const-string v4, "fx_beam"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, 0x40000000    # 2.0f

    mul-float v7, v7, p4

    const v10, 0x3df5c28f    # 0.12f

    mul-float/2addr v7, v10

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/high16 v10, 0x3f400000    # 0.75f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3f59999a    # 0.85f

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v13, v7, v32

    const/4 v14, 0x1

    move v7, v15

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    move/from16 v4, v23

    .line 403
    goto/16 :goto_276

    .line 407
    :pswitch_44d
    and-int/lit8 v10, v13, 0x8

    if-eqz v10, :cond_4a9

    const/high16 v10, 0x40400000    # 3.0f

    move-wide/from16 v0, p6

    long-to-double v14, v0

    const-wide v16, 0x4085e00000000000L    # 700.0

    div-double v14, v14, v16

    move/from16 v0, v24

    int-to-double v0, v0

    move-wide/from16 v16, v0

    const-wide v18, 0x3ff4cccccccccccdL    # 1.3

    mul-double v16, v16, v18

    add-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v13, v14

    mul-float/2addr v10, v13

    neg-float v11, v11

    mul-float/2addr v10, v11

    move/from16 v18, v10

    .line 412
    :goto_475
    const/4 v10, 0x4

    if-ne v12, v10, :cond_49a

    const v14, 0x3d23d70a    # 0.04f

    const v15, 0x3d23d70a    # 0.04f

    const v16, 0x3d4ccccd    # 0.05f

    const v10, 0x3f333333    # 0.7f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float v17, v10, v11

    move v10, v4

    move v11, v5

    move v12, v6

    move v13, v7

    invoke-static/range {v10 .. v17}, Lfr/testudo/spacecorsair/mod/ModParts;->dark(FFFFFFFF)V

    .line 413
    :cond_49a
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    move/from16 v10, v18

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    move/from16 v4, v23

    .line 414
    goto/16 :goto_276

    .line 409
    :cond_4a9
    const v10, 0x3c23d70a    # 0.01f

    cmpg-float v10, v32, v10

    if-gtz v10, :cond_4b4

    move/from16 v4, v23

    goto/16 :goto_276

    .line 410
    :cond_4b4
    const/4 v10, 0x4

    if-ne v12, v10, :cond_4c0

    const/high16 v10, 0x40e00000    # 7.0f

    :goto_4b9
    mul-float v10, v10, v32

    neg-float v11, v11

    mul-float/2addr v10, v11

    move/from16 v18, v10

    goto :goto_475

    :cond_4c0
    const/high16 v10, 0x41100000    # 9.0f

    goto :goto_4b9

    .line 417
    :pswitch_4c3
    move-object/from16 v0, v26

    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    sub-long v8, p6, v8

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModParts;->pulse(J)F

    move-result v15

    .line 418
    const v7, 0x3c23d70a    # 0.01f

    cmpg-float v7, v15, v7

    if-gtz v7, :cond_4d8

    move/from16 v4, v23

    goto/16 :goto_276

    .line 419
    :cond_4d8
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModParts;->at(FF)V

    .line 420
    mul-float v4, v6, p4

    const v5, 0x3f99999a    # 1.2f

    const v6, 0x3fa66666    # 1.3f

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v15

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float v16, v4, v5

    .line 421
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x40000000    # 2.0f

    mul-float v7, v7, v16

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v8, v8, v16

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const v12, 0x3e19999a    # 0.15f

    const v13, 0x3f4ccccd    # 0.8f

    mul-float/2addr v13, v15

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 422
    const-string v4, "fx_glow"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModParts;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const/high16 v12, 0x3f000000    # 0.5f

    const v7, 0x3f19999a    # 0.6f

    mul-float v13, v7, v15

    const/4 v14, 0x1

    move/from16 v7, v16

    move/from16 v8, v16

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_52c
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_52c} :catch_53a
    .catchall {:try_start_42 .. :try_end_52c} :catchall_545

    move/from16 v4, v23

    .line 423
    goto/16 :goto_276

    .line 431
    :cond_530
    sput-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 432
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 433
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto/16 :goto_8

    .line 428
    :catch_53a
    move-exception v4

    .line 431
    sput-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 432
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 433
    const/4 v4, 0x0

    sput-object v4, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    goto/16 :goto_8

    .line 431
    :catchall_545
    move-exception v4

    sput-boolean v28, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 432
    const/4 v5, 0x0

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 433
    const/4 v5, 0x0

    sput-object v5, Lfr/testudo/spacecorsair/mod/ModParts;->tx:Lfr/testudo/spacecorsair/display/Texture;

    .line 434
    throw v4

    :cond_54f
    move/from16 v25, v4

    goto/16 :goto_1ed

    :cond_553
    move-object/from16 v26, v4

    goto/16 :goto_60

    .line 368
    nop

    :pswitch_data_558
    .packed-switch 0x0
        :pswitch_2bc
        :pswitch_323
        :pswitch_347
        :pswitch_3bc
        :pswitch_44d
        :pswitch_44d
        :pswitch_4c3
    .end packed-switch
.end method

.method static ease(F)F
    .registers 4

    .prologue
    .line 246
    mul-float v0, p0, p0

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p0

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method static fired(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 280
    if-nez p0, :cond_3

    .line 287
    :cond_2
    :goto_2
    return-void

    .line 281
    :cond_3
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModParts$S;

    .line 282
    if-eqz v0, :cond_2

    .line 283
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_13} :catch_14

    goto :goto_2

    .line 284
    :catch_14
    move-exception v0

    goto :goto_2
.end method

.method static gimbal(F)F
    .registers 5

    .prologue
    const/high16 v0, 0x41000000    # 8.0f

    const/high16 v1, -0x3f000000    # -8.0f

    .line 251
    neg-float v2, p0

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    .line 252
    cmpl-float v3, v2, v0

    if-lez v3, :cond_e

    :goto_d
    return v0

    :cond_e
    cmpg-float v0, v2, v1

    if-gez v0, :cond_14

    move v0, v1

    goto :goto_d

    :cond_14
    move v0, v2

    goto :goto_d
.end method

.method private static glowOf(Ljava/lang/String;)[F
    .registers 3

    .prologue
    .line 224
    const-string v0, "pol_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "pol_"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 225
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 226
    if-nez v0, :cond_26

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->GLOW:Ljava/util/HashMap;

    const-string v1, "tempest"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    :cond_26
    return-object v0
.end method

.method private static half(FFFFF)V
    .registers 16

    .prologue
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 453
    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p0

    move v5, p1

    move v7, p4

    move v8, v6

    move v10, v9

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModParts;->copy(FFFFFFFFFFF)V

    .line 454
    return-void
.end method

.method static launch(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 292
    if-nez p0, :cond_c

    const/4 v0, 0x0

    .line 293
    :goto_3
    if-eqz v0, :cond_b

    :try_start_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModParts$S;->launchAt:J

    .line 297
    :cond_b
    :goto_b
    return-void

    .line 292
    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->ST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModParts$S;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_3

    .line 294
    :catch_15
    move-exception v0

    goto :goto_b
.end method

.method static parts(Ljava/lang/String;)[F
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 212
    if-nez p0, :cond_4

    .line 220
    :goto_3
    return-object v1

    .line 213
    :cond_4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 214
    if-nez v0, :cond_31

    .line 215
    const-string v0, "pol_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "pol_"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 216
    :goto_20
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->T:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 217
    if-nez v0, :cond_2c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModParts;->NONE:[F

    .line 218
    :cond_2c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModParts;->RES:Ljava/util/HashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_31
    array-length v2, v0

    if-nez v2, :cond_35

    move-object v0, v1

    :cond_35
    move-object v1, v0

    goto :goto_3

    :cond_37
    move-object v0, p0

    .line 215
    goto :goto_20
.end method

.method static pulse(J)F
    .registers 6

    .prologue
    .line 264
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_c

    const-wide/16 v0, 0x1a4

    cmp-long v0, p0, v0

    if-ltz v0, :cond_e

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0

    :cond_e
    const/high16 v0, 0x3f800000    # 1.0f

    long-to-float v1, p0

    const/high16 v2, 0x43d20000    # 420.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    goto :goto_d
.end method

.method static recoil(J)F
    .registers 6

    .prologue
    const v2, 0x3e4ccccd    # 0.2f

    .line 232
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_f

    const-wide/16 v0, 0xaa

    cmp-long v0, p0, v0

    if-ltz v0, :cond_11

    :cond_f
    const/4 v0, 0x0

    .line 234
    :goto_10
    return v0

    .line 233
    :cond_11
    long-to-float v0, p0

    const/high16 v1, 0x432a0000    # 170.0f

    div-float/2addr v0, v1

    .line 234
    cmpg-float v1, v0, v2

    if-gez v1, :cond_1b

    div-float/2addr v0, v2

    goto :goto_10

    :cond_1b
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    const v1, 0x3f4ccccd    # 0.8f

    div-float/2addr v0, v1

    goto :goto_10
.end method

.method static skill()V
    .registers 2

    .prologue
    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModParts;->skillAt:J

    .line 302
    return-void
.end method

.method static step(FFZ)F
    .registers 7

    .prologue
    const/high16 v2, 0x42c80000    # 100.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 239
    cmpg-float v3, p1, v0

    if-gtz v3, :cond_a

    .line 242
    :goto_9
    return p0

    .line 240
    :cond_a
    cmpl-float v3, p1, v2

    if-lez v3, :cond_f

    move p1, v2

    .line 241
    :cond_f
    if-eqz p2, :cond_1c

    const/high16 v2, 0x43340000    # 180.0f

    div-float v2, p1, v2

    :goto_15
    add-float/2addr v2, p0

    .line 242
    cmpg-float v3, v2, v0

    if-gez v3, :cond_21

    :goto_1a
    move p0, v0

    goto :goto_9

    .line 241
    :cond_1c
    neg-float v2, p1

    const/high16 v3, 0x43fa0000    # 500.0f

    div-float/2addr v2, v3

    goto :goto_15

    .line 242
    :cond_21
    cmpl-float v0, v2, v1

    if-lez v0, :cond_27

    move v0, v1

    goto :goto_1a

    :cond_27
    move v0, v2

    goto :goto_1a
.end method

.method static wrap(F)F
    .registers 4

    .prologue
    const/high16 v2, 0x43b40000    # 360.0f

    .line 256
    rem-float v0, p0, v2

    .line 257
    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_b

    sub-float/2addr v0, v2

    .line 258
    :cond_b
    const/high16 v1, -0x3ccc0000    # -180.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_12

    add-float/2addr v0, v2

    .line 259
    :cond_12
    return v0
.end method
