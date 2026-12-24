.class public final Lcom/deepseek/chat/DashMuxer;
.super Ljava/lang/Object;
.source "DashMuxer.java"


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"


# direct methods
.method static bridge synthetic -$$Nest$smdownloadTo(Ljava/lang/String;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/DashMuxer;->downloadTo(Ljava/lang/String;Ljava/io/File;)V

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

    .line 145
    nop

    :goto_1
    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v1

    .line 146
    if-gez v1, :cond_9

    .line 155
    return-void

    .line 147
    :cond_9
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 148
    iput v1, p4, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 149
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v1

    iput-wide v1, p4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 150
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v1

    .line 151
    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_1c

    move v0, v2

    :cond_1c
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 152
    invoke-virtual {p1, p2, p3, p4}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 153
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->advance()Z

    .line 154
    goto :goto_1
.end method

.method private static downloadTo(Ljava/lang/String;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 74
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 75
    const/16 v0, 0x4e20

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 76
    const v0, 0xea60

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 77
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 78
    const-string v0, "Referer"

    const-string v1, "https://www.bilibili.com/"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v0, "Accept"

    const-string v1, "*/*"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 82
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_81

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_81

    .line 86
    :try_start_40
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_7c

    :try_start_44
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_49
    .catchall {:try_start_44 .. :try_end_49} :catchall_70

    .line 87
    const p1, 0x8000

    :try_start_4c
    new-array p1, p1, [B

    .line 89
    :goto_4e
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_59

    .line 90
    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_58
    .catchall {:try_start_4c .. :try_end_58} :catchall_66

    goto :goto_4e

    .line 92
    :cond_59
    :try_start_59
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_70

    if-eqz v0, :cond_61

    :try_start_5e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_7c

    .line 93
    :cond_61
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 94
    nop

    .line 95
    return-void

    .line 86
    :catchall_66
    move-exception p1

    :try_start_67
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6f

    :catchall_6b
    move-exception v1

    :try_start_6c
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6f
    throw p1
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_70

    :catchall_70
    move-exception p1

    if-eqz v0, :cond_7b

    :try_start_73
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7b

    :catchall_77
    move-exception v0

    :try_start_78
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7b
    :goto_7b
    throw p1
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    .line 93
    :catchall_7c
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 94
    throw p1

    .line 83
    :cond_81
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 84
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .registers 6

    .line 134
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    .line 135
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_1d

    .line 136
    invoke-virtual {p0, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    .line 137
    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 138
    if-eqz v2, :cond_1a

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v1

    .line 135
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 140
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

    .line 98
    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    .line 99
    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    .line 100
    nop

    .line 102
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 103
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 104
    const-string p0, "video/"

    invoke-static {v0, p0}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p0

    .line 105
    const-string p1, "audio/"

    invoke-static {v1, p1}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p1

    .line 106
    if-ltz p0, :cond_7b

    .line 107
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 108
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p0

    .line 109
    new-instance v3, Landroid/media/MediaMuxer;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_83

    .line 110
    :try_start_39
    invoke-virtual {v3, p0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p0

    .line 111
    nop

    .line 112
    if-ltz p1, :cond_4c

    .line 113
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 114
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    goto :goto_4d

    .line 112
    :cond_4c
    const/4 p1, -0x1

    .line 116
    :goto_4d
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->start()V

    .line 117
    const/high16 p2, 0x100000

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 118
    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 119
    invoke-static {v0, v3, p0, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 120
    if-ltz p1, :cond_63

    .line 121
    invoke-static {v1, v3, p1, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 123
    :cond_63
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->stop()V
    :try_end_66
    .catchall {:try_start_39 .. :try_end_66} :catchall_78

    .line 125
    nop

    .line 126
    :try_start_67
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6c

    :catchall_6b
    move-exception p0

    .line 128
    :goto_6c
    :try_start_6c
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_71

    :catchall_70
    move-exception p0

    .line 129
    :goto_71
    :try_start_71
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    goto :goto_77

    :catchall_75
    move-exception p0

    .line 130
    nop

    .line 131
    :goto_77
    return-void

    .line 125
    :catchall_78
    move-exception p0

    move-object v2, v3

    goto :goto_84

    .line 106
    :cond_7b
    :try_start_7b
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u672a\u627e\u5230\u89c6\u9891\u8f68"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_83
    .catchall {:try_start_7b .. :try_end_83} :catchall_83

    .line 125
    :catchall_83
    move-exception p0

    :goto_84
    if-eqz v2, :cond_8b

    .line 126
    :try_start_86
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    goto :goto_8b

    :catchall_8a
    move-exception p1

    .line 128
    :cond_8b
    :goto_8b
    :try_start_8b
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_90

    :catchall_8f
    move-exception p1

    .line 129
    :goto_90
    :try_start_90
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_95

    :catchall_94
    move-exception p1

    .line 130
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

    .line 158
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v0, v1, :cond_8d

    .line 159
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 160
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 161
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string p2, "mime_type"

    const-string v1, "video/mp4"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string p2, "relative_path"

    const-string v1, "DCIM/bili"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 165
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 166
    if-eqz p2, :cond_85

    .line 167
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_3d
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_7b

    .line 168
    if-eqz p1, :cond_68

    .line 169
    :try_start_43
    new-array v2, v2, [B

    .line 171
    :goto_45
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4f

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_66

    goto :goto_45

    .line 172
    :cond_4f
    if-eqz p1, :cond_54

    :try_start_51
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_7b

    :cond_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 173
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 174
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 175
    const/4 p1, 0x0

    invoke-virtual {p0, p2, v0, p1, p1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 176
    goto :goto_c4

    .line 167
    :catchall_66
    move-exception p0

    goto :goto_70

    .line 168
    :cond_68
    :try_start_68
    new-instance p0, Ljava/lang/Exception;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 167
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

    .line 166
    :cond_85
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u5a92\u4f53\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 177
    :cond_8d
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "bili"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 179
    :cond_a3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_ad
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_cf

    .line 181
    :try_start_b2
    new-array p2, v2, [B

    .line 183
    :goto_b4
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_be

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_c5

    goto :goto_b4

    .line 184
    :cond_be
    :try_start_be
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_cf

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 186
    :goto_c4
    return-void

    .line 180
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
    const-string v0, "\u5f00\u59cb\u4e0b\u8f7d\u5e76\u5408\u5e76\u9ad8\u6e05\u89c6\u9891\u2026"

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
