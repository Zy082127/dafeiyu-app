.class public final Lcom/deepseek/chat/DashMuxer;
.super Ljava/lang/Object;
.source "DashMuxer.java"


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"


# direct methods
.method static bridge synthetic -$$Nest$smdownloadAny([Ljava/lang/String;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/DashMuxer;->downloadAny([Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smmux(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/DashMuxer;->mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/DashMuxer;->saveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/DashMuxer;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .registers 8

    .line 173
    nop

    :goto_1
    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v1

    .line 174
    if-gez v1, :cond_9

    .line 183
    return-void

    .line 175
    :cond_9
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 176
    iput v1, p4, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 177
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v1

    iput-wide v1, p4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 178
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v1

    .line 179
    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_1c

    move v0, v2

    :cond_1c
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 180
    invoke-virtual {p1, p2, p3, p4}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 181
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->advance()Z

    .line 182
    goto :goto_1
.end method

.method private static downloadAny([Ljava/lang/String;Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u65e0\u53ef\u7528\u8282\u70b9"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 74
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_26

    aget-object v3, p0, v2

    .line 75
    if-eqz v3, :cond_14

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_16

    :cond_14
    const-string v3, ""

    .line 76
    :goto_16
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_23

    .line 78
    :cond_1d
    :try_start_1d
    invoke-static {v3, p1}, Lcom/deepseek/chat/DashMuxer;->downloadTo(Ljava/lang/String;Ljava/io/File;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_20} :catch_21

    .line 79
    return-void

    .line 80
    :catch_21
    move-exception v0

    .line 81
    nop

    .line 74
    :goto_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 84
    :cond_26
    throw v0
.end method

.method private static downloadTo(Ljava/lang/String;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    nop

    .line 89
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/4 v2, 0x5

    if-ge v1, v2, :cond_f8

    .line 90
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 91
    const-string v3, "GET"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 92
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 93
    const v3, 0xea60

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 94
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 95
    const-string v3, "Referer"

    const-string v4, "https://www.bilibili.com/"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v3, "Origin"

    const-string v4, "https://www.bilibili.com"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 100
    const/16 v4, 0x12d

    const-string v5, "HTTP "

    if-eq v3, v4, :cond_bd

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_bd

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_bd

    const/16 v4, 0x133

    if-eq v3, v4, :cond_bd

    const/16 v4, 0x134

    if-ne v3, v4, :cond_5b

    goto :goto_bd

    .line 107
    :cond_5b
    const/16 p0, 0xc8

    if-lt v3, p0, :cond_a3

    const/16 p0, 0x12c

    if-ge v3, p0, :cond_a3

    .line 111
    :try_start_63
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_9e

    :try_start_67
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6c
    .catchall {:try_start_67 .. :try_end_6c} :catchall_92

    .line 112
    const p1, 0x8000

    :try_start_6f
    new-array p1, p1, [B

    .line 114
    :goto_71
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_7b

    .line 115
    invoke-virtual {v1, p1, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_7a
    .catchall {:try_start_6f .. :try_end_7a} :catchall_88

    goto :goto_71

    .line 117
    :cond_7b
    :try_start_7b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_92

    if-eqz p0, :cond_83

    :try_start_80
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_9e

    .line 118
    :cond_83
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 119
    nop

    .line 120
    return-void

    .line 111
    :catchall_88
    move-exception p1

    :try_start_89
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_8c
    .catchall {:try_start_89 .. :try_end_8c} :catchall_8d

    goto :goto_91

    :catchall_8d
    move-exception v0

    :try_start_8e
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_91
    throw p1
    :try_end_92
    .catchall {:try_start_8e .. :try_end_92} :catchall_92

    :catchall_92
    move-exception p1

    if-eqz p0, :cond_9d

    :try_start_95
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_99

    goto :goto_9d

    :catchall_99
    move-exception p0

    :try_start_9a
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9d
    :goto_9d
    throw p1
    :try_end_9e
    .catchall {:try_start_9a .. :try_end_9e} :catchall_9e

    .line 118
    :catchall_9e
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 119
    throw p0

    .line 108
    :cond_a3
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 109
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 101
    :cond_bd
    :goto_bd
    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 102
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 103
    if-eqz v4, :cond_e1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e1

    .line 104
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 105
    nop

    .line 89
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 103
    :cond_e1
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 122
    :cond_f8
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u91cd\u5b9a\u5411\u6b21\u6570\u8fc7\u591a"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .registers 6

    .line 162
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    .line 163
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_1d

    .line 164
    invoke-virtual {p0, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    .line 165
    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 166
    if-eqz v2, :cond_1a

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v1

    .line 163
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 168
    :cond_1d
    const/4 p0, -0x1

    return p0
.end method

.method private static mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    .line 127
    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    .line 128
    nop

    .line 130
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 132
    const-string p0, "video/"

    invoke-static {v0, p0}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p0

    .line 133
    const-string p1, "audio/"

    invoke-static {v1, p1}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p1

    .line 134
    if-ltz p0, :cond_7b

    .line 135
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 136
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p0

    .line 137
    new-instance v3, Landroid/media/MediaMuxer;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_83

    .line 138
    :try_start_39
    invoke-virtual {v3, p0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p0

    .line 139
    nop

    .line 140
    if-ltz p1, :cond_4c

    .line 141
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 142
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    goto :goto_4d

    .line 140
    :cond_4c
    const/4 p1, -0x1

    .line 144
    :goto_4d
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->start()V

    .line 145
    const/high16 p2, 0x100000

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 146
    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 147
    invoke-static {v0, v3, p0, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 148
    if-ltz p1, :cond_63

    .line 149
    invoke-static {v1, v3, p1, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 151
    :cond_63
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->stop()V
    :try_end_66
    .catchall {:try_start_39 .. :try_end_66} :catchall_78

    .line 153
    nop

    .line 154
    :try_start_67
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6c

    :catchall_6b
    move-exception p0

    .line 156
    :goto_6c
    :try_start_6c
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_71

    :catchall_70
    move-exception p0

    .line 157
    :goto_71
    :try_start_71
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    goto :goto_77

    :catchall_75
    move-exception p0

    .line 158
    nop

    .line 159
    :goto_77
    return-void

    .line 153
    :catchall_78
    move-exception p0

    move-object v2, v3

    goto :goto_84

    .line 134
    :cond_7b
    :try_start_7b
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u672a\u627e\u5230\u89c6\u9891\u8f68"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_83
    .catchall {:try_start_7b .. :try_end_83} :catchall_83

    .line 153
    :catchall_83
    move-exception p0

    :goto_84
    if-eqz v2, :cond_8b

    .line 154
    :try_start_86
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    goto :goto_8b

    :catchall_8a
    move-exception p1

    .line 156
    :cond_8b
    :goto_8b
    :try_start_8b
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_90

    :catchall_8f
    move-exception p1

    .line 157
    :goto_90
    :try_start_90
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_95

    :catchall_94
    move-exception p1

    .line 158
    :goto_95
    throw p0
.end method

.method private static saveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v0, v1, :cond_8d

    .line 187
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 188
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 189
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    const-string p2, "mime_type"

    const-string v1, "video/mp4"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    const-string p2, "relative_path"

    const-string v1, "DCIM/bili"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 193
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 194
    if-eqz p2, :cond_85

    .line 195
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_3d
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_7b

    .line 196
    if-eqz p1, :cond_68

    .line 197
    :try_start_43
    new-array v2, v2, [B

    .line 199
    :goto_45
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4f

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_66

    goto :goto_45

    .line 200
    :cond_4f
    if-eqz p1, :cond_54

    :try_start_51
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_7b

    :cond_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 201
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 202
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 203
    const/4 p1, 0x0

    invoke-virtual {p0, p2, v0, p1, p1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 204
    goto :goto_c4

    .line 195
    :catchall_66
    move-exception p0

    goto :goto_70

    .line 196
    :cond_68
    :try_start_68
    new-instance p0, Ljava/lang/Exception;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 195
    :goto_70
    if-eqz p1, :cond_7a

    :try_start_72
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_7a

    :catchall_76
    move-exception p1

    :try_start_77
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7a
    :goto_7a
    throw p0
    :try_end_7b
    .catchall {:try_start_77 .. :try_end_7b} :catchall_7b

    :catchall_7b
    move-exception p0

    :try_start_7c
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_80

    goto :goto_84

    :catchall_80
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_84
    throw p0

    .line 194
    :cond_85
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u5a92\u4f53\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 205
    :cond_8d
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "bili"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 207
    :cond_a3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 208
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_ad
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_cf

    .line 209
    :try_start_b2
    new-array p2, v2, [B

    .line 211
    :goto_b4
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_be

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_c5

    goto :goto_b4

    .line 212
    :cond_be
    :try_start_be
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_cf

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 214
    :goto_c4
    return-void

    .line 208
    :catchall_c5
    move-exception p2

    :try_start_c6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    goto :goto_ce

    :catchall_ca
    move-exception p1

    :try_start_cb
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_ce
    throw p2
    :try_end_cf
    .catchall {:try_start_cb .. :try_end_cf} :catchall_cf

    :catchall_cf
    move-exception p1

    :try_start_d0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_d4

    goto :goto_d8

    :catchall_d4
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d8
    throw p1
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 42
    if-eqz p0, :cond_2b

    if-eqz p1, :cond_2b

    if-eqz p2, :cond_2b

    if-nez p3, :cond_9

    goto :goto_2b

    .line 43
    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 44
    const-string v0, "[\\\\/:*?\"<>|\\r\\n]"

    const-string v1, "_"

    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 45
    const-string v0, "\u5f00\u59cb\u4e0b\u8f7d\u5e76\u5408\u5e76 1080P \u89c6\u9891\u2026"

    invoke-static {p0, v0}, Lcom/deepseek/chat/DashMuxer;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 46
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/deepseek/chat/DashMuxer$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/deepseek/chat/DashMuxer$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "dfy-dash-mux"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 69
    const/4 p0, 0x1

    return p0

    .line 42
    :cond_2b
    :goto_2b
    const/4 p0, 0x0

    return p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/deepseek/chat/DashMuxer$1;

    invoke-direct {v1, p0, p1}, Lcom/deepseek/chat/DashMuxer$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 39
    return-void
.end method
