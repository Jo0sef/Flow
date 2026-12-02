.class final Lcom/jo0sef/flow/Trash;
.super Ljava/lang/Object;
.source "Common.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/Trash$Item;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static autoPurge()V
    .locals 6

    .line 51
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "trash30"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide v2, 0x9a7ec800L

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jo0sef/flow/Trash$Item;

    iget-wide v4, v3, Lcom/jo0sef/flow/Trash$Item;->date:J

    cmp-long v4, v4, v0

    if-gez v4, :cond_1

    invoke-static {v3}, Lcom/jo0sef/flow/Trash;->forever(Lcom/jo0sef/flow/Trash$Item;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method static drop(Lcom/jo0sef/flow/Trash$Item;)V
    .locals 4

    .line 47
    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/flow/Trash$Item;

    iget-object v2, v2, Lcom/jo0sef/flow/Trash$Item;->id:Ljava/lang/String;

    iget-object v3, p0, Lcom/jo0sef/flow/Trash$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    invoke-static {v0}, Lcom/jo0sef/flow/Trash;->save(Ljava/util/List;)V

    return-void
.end method

.method static empty()V
    .locals 2

    .line 49
    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jo0sef/flow/Trash$Item;

    invoke-virtual {v1}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/jo0sef/flow/S;->deleteTree(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lcom/jo0sef/flow/Trash;->save(Ljava/util/List;)V

    return-void
.end method

.method static forever(Lcom/jo0sef/flow/Trash$Item;)V
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/S;->deleteTree(Ljava/io/File;)V

    invoke-static {p0}, Lcom/jo0sef/flow/Trash;->drop(Lcom/jo0sef/flow/Trash$Item;)V

    return-void
.end method

.method static items()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jo0sef/flow/Trash$Item;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 32
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v3, "trash"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lcom/jo0sef/flow/Trash$Item;

    invoke-direct {v4}, Lcom/jo0sef/flow/Trash$Item;-><init>()V

    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Trash$Item;->id:Ljava/lang/String;

    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    const-string v5, "orig"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Trash$Item;->orig:Ljava/lang/String;

    const-string v5, "date"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/jo0sef/flow/Trash$Item;->date:J

    const-string v5, "size"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/jo0sef/flow/Trash$Item;->size:J

    invoke-virtual {v4}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    return-object v0
.end method

.method static put(Ljava/io/File;)Z
    .locals 4

    .line 39
    new-instance v0, Lcom/jo0sef/flow/Trash$Item;

    invoke-direct {v0}, Lcom/jo0sef/flow/Trash$Item;-><init>()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const/16 v3, 0x24

    invoke-static {v1, v2, v3}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jo0sef/flow/Trash$Item;->id:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jo0sef/flow/Trash$Item;->orig:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Trash$Item;->date:J

    invoke-static {p0}, Lcom/jo0sef/flow/S;->dirSize(Ljava/io/File;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Trash$Item;->size:J

    .line 40
    invoke-virtual {v0}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 41
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    invoke-static {p0}, Lcom/jo0sef/flow/Trash;->save(Ljava/util/List;)V

    invoke-static {}, Lcom/jo0sef/flow/Thumbs;->clear()V

    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/jo0sef/flow/Trash$Item;->orig:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/jo0sef/flow/ToolsFix;->onAppDelete(Ljava/io/File;)V

    const/4 p0, 0x1

    return p0
.end method

.method static restore(Lcom/jo0sef/flow/Trash$Item;)Ljava/io/File;
    .locals 2

    .line 44
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jo0sef/flow/Trash$Item;->orig:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 45
    iget-object v1, p0, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    invoke-static {p0}, Lcom/jo0sef/flow/Trash;->drop(Lcom/jo0sef/flow/Trash$Item;)V

    return-object v0
.end method

.method static save(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jo0sef/flow/Trash$Item;",
            ">;)V"
        }
    .end annotation

    .line 36
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jo0sef/flow/Trash$Item;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    iget-object v4, v1, Lcom/jo0sef/flow/Trash$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "name"

    iget-object v4, v1, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "orig"

    iget-object v4, v1, Lcom/jo0sef/flow/Trash$Item;->orig:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "date"

    iget-wide v4, v1, Lcom/jo0sef/flow/Trash$Item;->date:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "size"

    iget-wide v4, v1, Lcom/jo0sef/flow/Trash$Item;->size:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "trash"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
