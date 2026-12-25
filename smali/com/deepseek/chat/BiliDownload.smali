.class public Lcom/deepseek/chat/BiliDownload;
.super Ljava/lang/Object;
.source "BiliDownload.java"


# static fields
.field public static volatile LAST_MSG:Ljava/lang/String; = null

.field private static final MAIN:Landroid/os/Handler;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final REL_DIR:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "DeepSeekChat"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/bili"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/deepseek/chat/BiliDownload;->REL_DIR:Ljava/lang/String;

    const/4 v0, 0x2

    .line 33
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/deepseek/chat/BiliDownload;->POOL:Ljava/util/concurrent/ExecutorService;

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/deepseek/chat/BiliDownload;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 127
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_10

    const/4 v2, 0x0

    .line 128
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4

    .line 130
    :cond_10
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public static diag(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    :try_start_0
    instance-of v0, p0, Lcom/deepseek/chat/MainActivity;

    if-eqz v0, :cond_a

    check-cast p0, Lcom/deepseek/chat/MainActivity;

    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->diagLog(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_a

    :catch_a
    :cond_a
    :goto_a
    return-void
.end method

.method public static download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    const-string v0, "is_pending"

    const-string v1, "DeepSeekChat"

    const-string v2, "\u5df2\u4fdd\u5b58\u5230 DCIM/bili\uff1a"

    const-string v3, "\u89c6\u9891\u4e0b\u8f7d\u5b8c\u6210: "

    const-string v4, "\u4e0b\u8f7d\u5931\u8d25\uff08HTTP "

    const-string v5, "\u89c6\u9891\u4e0b\u8f7d\u5931\u8d25 HTTP "

    const-string v6, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    const-string v7, "\u89c6\u9891\u4e0b\u8f7d\u5931\u8d25: "

    const/4 v8, 0x0

    sput-object v8, Lcom/deepseek/chat/BiliDownload;->LAST_MSG:Ljava/lang/String;

    .line 51
    :try_start_13
    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1e} :catch_1eb
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1e9

    const/4 v10, 0x1

    .line 53
    :try_start_1f
    invoke-virtual {p1, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v11, 0x7530

    .line 54
    invoke-virtual {p1, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v11, 0xea60

    .line 55
    invoke-virtual {p1, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v11, "GET"

    .line 56
    invoke-virtual {p1, v11}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v9}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_3b

    const-string v9, ""

    goto :goto_45

    :cond_3b
    invoke-virtual {v9}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v9

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_45
    const-string v11, "douyin"

    .line 59
    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_59

    const-string v11, "iesdouyin"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_dfy_tw

    goto :goto_59

    :cond_dfy_tw
    const-string v11, "twimg.com"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_dfy_x

    const-string v11, "x.com"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_dfy_x

    const-string v11, "twitter.com"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_56

    :cond_dfy_x
    const-string v9, "https://x.com/"

    goto :goto_5b

    :cond_56
    const-string v9, "https://www.bilibili.com/"

    goto :goto_5b

    :cond_59
    :goto_59
    const-string v9, "https://www.douyin.com/"

    :goto_5b
    const-string v11, "Referer"

    .line 61
    invoke-virtual {p1, v11, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "User-Agent"

    const-string v11, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 62
    invoke-virtual {p1, v9, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "Accept"

    const-string v11, "*/*"

    .line 65
    invoke-virtual {p1, v9, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    const/16 v11, 0xc8

    if-lt v9, v11, :cond_1b7

    const/16 v11, 0x12c

    if-lt v9, v11, :cond_7c

    goto/16 :goto_1b7

    .line 74
    :cond_7c
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_90

    .line 75
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_90

    const-string v5, "text/html"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_92

    :cond_90
    const-string v4, "video/mp4"

    .line 78
    :cond_92
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v9, ".mp4"

    invoke-virtual {v5, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    invoke-static {v4, p2}, Lcom/deepseek/chat/BiliDownload;->isAudio(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    .line 82
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_a5} :catch_1e6
    .catchall {:try_start_1f .. :try_end_a5} :catchall_1e3

    .line 83
    :try_start_a5
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1d

    if-lt v9, v11, :cond_120

    .line 85
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string v11, "_display_name"

    .line 86
    invoke-virtual {v9, v11, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v11, "mime_type"

    .line 87
    invoke-virtual {v9, v11, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "relative_path"

    .line 88
    if-eqz v12, :cond_c1

    const-string v11, "Download/\u97f3\u4e50"

    goto :goto_c3

    :cond_c1
    sget-object v11, Lcom/deepseek/chat/BiliDownload;->REL_DIR:Ljava/lang/String;

    :goto_c3
    invoke-virtual {v9, v4, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v9, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 90
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    if-eqz v12, :cond_d6

    sget-object v10, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_d8

    :cond_d6
    sget-object v10, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 91
    :goto_d8
    invoke-virtual {v4, v10, v9}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v4

    if-eqz v4, :cond_118

    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    invoke-virtual {v10, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v10
    :try_end_e6
    .catchall {:try_start_a5 .. :try_end_e6} :catchall_1ab

    if-eqz v10, :cond_105

    .line 95
    :try_start_e8
    invoke-static {p0, p1, v5, v10, p2}, Lcom/deepseek/chat/DlProgress;->copyWithProgress(Landroid/content/Context;Ljava/net/HttpURLConnection;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_103

    if-eqz v10, :cond_f0

    .line 96
    :try_start_ed
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    .line 97
    :cond_f0
    invoke-virtual {v9}, Landroid/content/ContentValues;->clear()V

    const/4 v10, 0x0

    .line 98
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v0, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v4, v9, v8, v8}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_102
    .catchall {:try_start_ed .. :try_end_102} :catchall_1ab

    goto :goto_16a

    :catchall_103
    move-exception p2

    goto :goto_10d

    .line 94
    :cond_105
    :try_start_105
    new-instance p2, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_10d
    .catchall {:try_start_105 .. :try_end_10d} :catchall_103

    :goto_10d
    if-eqz v10, :cond_117

    .line 93
    :try_start_10f
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_112
    .catchall {:try_start_10f .. :try_end_112} :catchall_113

    goto :goto_117

    :catchall_113
    move-exception v0

    :try_start_114
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_117
    :goto_117
    throw p2

    .line 92
    :cond_118
    new-instance p2, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa\u4e0b\u8f7d\u9879"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 101
    :cond_120
    if-eqz v12, :cond_125

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    goto :goto_127

    :cond_125
    sget-object v4, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    :goto_127
    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v12, :cond_130

    const-string v8, "\u97f3\u4e50"

    goto :goto_132

    :cond_130
    const-string v8, "bili"

    :goto_132
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_14c

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_144

    goto :goto_14c

    .line 104
    :cond_144
    new-instance p2, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa\u76ee\u5f55"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 106
    :cond_14c
    :goto_14c
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_156
    .catchall {:try_start_114 .. :try_end_156} :catchall_1ab

    .line 108
    :try_start_156
    invoke-static {v5, v0}, Lcom/deepseek/chat/BiliDownload;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_159
    .catchall {:try_start_156 .. :try_end_159} :catchall_1a1

    .line 109
    :try_start_159
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 110
    new-instance v0, Landroid/content/Intent;

    const-string v8, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    .line 111
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v8, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 110
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_16a
    .catchall {:try_start_159 .. :try_end_16a} :catchall_1ab

    :goto_16a
    if-eqz v5, :cond_16f

    .line 113
    :try_start_16c
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 114
    :cond_16f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    if-eqz v12, :cond_184

    const-string v11, "\u5df2\u4fdd\u5b58\u5230 Download/\u97f3\u4e50\uff1a"

    goto :goto_185

    :cond_184
    move-object v11, v2

    :goto_185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/deepseek/chat/BiliDownload;->LAST_MSG:Ljava/lang/String;

    invoke-static {p0, p2}, Lcom/deepseek/chat/BiliDownload;->diag(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0, p2}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_19a
    .catch Ljava/lang/Exception; {:try_start_16c .. :try_end_19a} :catch_1e6
    .catchall {:try_start_16c .. :try_end_19a} :catchall_1e3

    if-eqz p1, :cond_21e

    .line 120
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_21e

    :catchall_1a1
    move-exception p2

    .line 107
    :try_start_1a2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a5
    .catchall {:try_start_1a2 .. :try_end_1a5} :catchall_1a6

    goto :goto_1aa

    :catchall_1a6
    move-exception v0

    :try_start_1a7
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1aa
    throw p2
    :try_end_1ab
    .catchall {:try_start_1a7 .. :try_end_1ab} :catchall_1ab

    :catchall_1ab
    move-exception p2

    if-eqz v5, :cond_1b6

    .line 82
    :try_start_1ae
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_1b1
    .catchall {:try_start_1ae .. :try_end_1b1} :catchall_1b2

    goto :goto_1b6

    :catchall_1b2
    move-exception v0

    :try_start_1b3
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1b6
    :goto_1b6
    throw p2

    .line 69
    :cond_1b7
    :goto_1b7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1dd
    .catch Ljava/lang/Exception; {:try_start_1b3 .. :try_end_1dd} :catch_1e6
    .catchall {:try_start_1b3 .. :try_end_1dd} :catchall_1e3

    if-eqz p1, :cond_1e2

    .line 120
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1e2
    return-void

    :catchall_1e3
    move-exception p0

    move-object v8, p1

    goto :goto_21f

    :catch_1e6
    move-exception p2

    move-object v8, p1

    goto :goto_1ec

    :catchall_1e9
    move-exception p0

    goto :goto_21f

    :catch_1eb
    move-exception p2

    .line 117
    :goto_1ec
    :try_start_1ec
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sput-object p1, Lcom/deepseek/chat/BiliDownload;->LAST_MSG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/deepseek/chat/BiliDownload;->diag(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_219
    .catchall {:try_start_1ec .. :try_end_219} :catchall_1e9

    if-eqz v8, :cond_21e

    .line 120
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_21e
    :goto_21e
    return-void

    :goto_21f
    if-eqz v8, :cond_224

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 121
    :cond_224
    throw p0
.end method

.method private static enqueueBg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)J
    .registers 13

    const-wide/16 v0, -0x1

    if-eqz p0, :cond_7d

    if-eqz p1, :cond_7d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_7d

    :try_start_c
    invoke-static {p2}, Lcom/deepseek/chat/BiliDownload;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "download"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/DownloadManager;

    if-nez v3, :cond_7d

    new-instance v4, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    invoke-virtual {v4, v2}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const-string v5, "\u5927\u80a5\u9c7c \u00b7 \u89c6\u9891\u4e0b\u8f7d"

    invoke-virtual {v4, v5}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    const-string v6, "Download"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bili/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    invoke-virtual {v4, v5}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "douyin"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_62

    const-string v7, "Referer"

    const-string v8, "https://www.douyin.com/"

    invoke-virtual {v4, v7, v8}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    goto :goto_71

    :cond_62
    const-string v7, "bili"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_71

    const-string v7, "Referer"

    const-string v8, "https://www.bilibili.com/"

    invoke-virtual {v4, v7, v8}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    :cond_71
    :goto_71
    const-string v7, "User-Agent"

    const-string v8, "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v4, v7, v8}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    invoke-virtual {v3, v4}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v0
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_7c} :catch_7d

    return-wide v0

    :catch_7d
    :cond_7d
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static isAudio(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_d

    const-string v1, "audio/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    if-eqz p1, :cond_50

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".mp3"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v0, 0x1

    return v0

    :cond_1f
    const-string v2, ".m4a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_29

    const/4 v0, 0x1

    return v0

    :cond_29
    const-string v2, ".flac"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_33

    const/4 v0, 0x1

    return v0

    :cond_33
    const-string v2, ".aac"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3d

    const/4 v0, 0x1

    return v0

    :cond_3d
    const-string v2, ".ogg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_47

    const/4 v0, 0x1

    return v0

    :cond_47
    const-string v2, ".wav"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_50

    const/4 v0, 0x1

    :cond_50
    return v0
.end method

.method static synthetic lambda$start$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 43
    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$toast$1(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1}, Lcom/deepseek/chat/DlNotify;->show(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 144
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static looksAudio(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3e

    const-string v1, ".mp3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const-string v1, ".m4a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v0, 0x1

    return v0

    :cond_17
    const-string v1, ".flac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v0, 0x1

    return v0

    :cond_21
    const-string v1, ".aac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const/4 v0, 0x1

    return v0

    :cond_2b
    const-string v1, ".ogg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_35

    const/4 v0, 0x1

    return v0

    :cond_35
    const-string v1, ".wav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const/4 v0, 0x1

    :cond_3e
    return v0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1a

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1a

    :cond_d
    const-string v0, "[\\\\/:*?\"<>|]"

    const-string v1, "_"

    .line 136
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    .line 135
    :cond_1a
    :goto_1a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "bili-"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 137
    :goto_2d
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".mp4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_4c
    return-object p0
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    if-eqz p1, :cond_23

    const-string v0, "http"

    .line 38
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_23

    .line 42
    :cond_b
    invoke-static {p2}, Lcom/deepseek/chat/BiliDownload;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 43
    sget-object v0, Lcom/deepseek/chat/BiliDownload;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/deepseek/chat/BiliDownload$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/deepseek/chat/BiliDownload$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-static {p0}, Lcom/deepseek/chat/KeepAlive;->begin(Landroid/content/Context;)V

    const-string p1, "\u5f00\u59cb\u4e0b\u8f7d\u89c6\u9891\u2026"

    .line 44
    invoke-static {p0, p1}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_23
    :goto_23
    const-string p1, "\u4e0b\u8f7d\u5730\u5740\u65e0\u6548"

    .line 39
    invoke-static {p0, p1}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static startOrBackground(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    if-nez p1, :cond_13

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/deepseek/chat/BiliDownload;->looksAudio(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_13
    if-eqz p2, :cond_26

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/deepseek/chat/BiliDownload;->looksAudio(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_26
    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->startVideoDownload(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x1

    return v0

    :cond_2e
    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static startVideoDownload(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->enqueueBg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2461 \u7cfb\u7edf\u4e0b\u8f7d\u4efb\u52a1 id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/deepseek/chat/BiliDownload;->diag(Landroid/content/Context;Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_29

    move-object v5, p0

    move-wide v6, v0

    move-object v8, p1

    move-object v9, p2

    new-instance v4, Lcom/deepseek/chat/BiliDownload$BgWatch;

    invoke-direct/range {v4 .. v9}, Lcom/deepseek/chat/BiliDownload$BgWatch;-><init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    return v0

    :cond_29
    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 144
    sget-object v0, Lcom/deepseek/chat/BiliDownload;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/deepseek/chat/BiliDownload$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/deepseek/chat/BiliDownload$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
