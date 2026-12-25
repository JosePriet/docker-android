.class final Lfr/testudo/spacecorsair/mod/ModCovers$Item;
.super Ljava/lang/Object;
.source "ModCovers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModCovers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final file:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final scene:Lfr/testudo/spacecorsair/mod/ModScene;

.field final wide:Z


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModScene;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->id:Ljava/lang/String;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->file:Ljava/lang/String;

    iput-boolean p4, p0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    .line 19
    return-void
.end method
