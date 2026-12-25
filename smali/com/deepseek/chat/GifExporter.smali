.class public final Lcom/deepseek/chat/GifExporter;
.super Ljava/lang/Object;
.source "GifExporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/deepseek/chat/GifExporter$GifWriter;
    }
.end annotation


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"


# direct methods
.method static bridge synthetic -$$Nest$smdownloadMp4(Ljava/lang/String;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/GifExporter;->downloadMp4(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smmp4ToGif(Ljava/io/File;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/GifExporter;->mp4ToGif(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/deepseek/chat/GifExporter;->saveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/deepseek/chat/GifExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static downloadMp4(Ljava/lang/String;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    nop

    .line 71
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/4 v2, 0x5

    if-ge v1, v2, :cond_f1

    .line 72
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 73
    const-string v3, "GET"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 74
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 75
    const v3, 0xea60

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 76
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 77
    const-string v3, "Referer"

    const-string v4, "https://x.com/"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 81
    const/16 v4, 0x12d

    const-string v5, "HTTP "

    if-eq v3, v4, :cond_b6

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_b6

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_b6

    const/16 v4, 0x133

    if-eq v3, v4, :cond_b6

    const/16 v4, 0x134

    if-ne v3, v4, :cond_54

    goto :goto_b6

    .line 88
    :cond_54
    const/16 p0, 0xc8

    if-lt v3, p0, :cond_9c

    const/16 p0, 0x12c

    if-ge v3, p0, :cond_9c

    .line 92
    :try_start_5c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_60
    .catchall {:try_start_5c .. :try_end_60} :catchall_97

    :try_start_60
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_65
    .catchall {:try_start_60 .. :try_end_65} :catchall_8b

    .line 93
    const p1, 0x8000

    :try_start_68
    new-array p1, p1, [B

    .line 95
    :goto_6a
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_74

    invoke-virtual {v1, p1, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_73
    .catchall {:try_start_68 .. :try_end_73} :catchall_81

    goto :goto_6a

    .line 96
    :cond_74
    :try_start_74
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_8b

    if-eqz p0, :cond_7c

    :try_start_79
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_97

    .line 97
    :cond_7c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 98
    nop

    .line 99
    return-void

    .line 92
    :catchall_81
    move-exception p1

    :try_start_82
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_86

    goto :goto_8a

    :catchall_86
    move-exception v0

    :try_start_87
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8a
    throw p1
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8b

    :catchall_8b
    move-exception p1

    if-eqz p0, :cond_96

    :try_start_8e
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    goto :goto_96

    :catchall_92
    move-exception p0

    :try_start_93
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_96
    :goto_96
    throw p1
    :try_end_97
    .catchall {:try_start_93 .. :try_end_97} :catchall_97

    .line 97
    :catchall_97
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 98
    throw p0

    .line 89
    :cond_9c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 90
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

    .line 82
    :cond_b6
    :goto_b6
    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 83
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 84
    if-eqz v4, :cond_da

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_da

    .line 85
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 86
    nop

    .line 71
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 84
    :cond_da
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
    :cond_f1
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u91cd\u5b9a\u5411\u6b21\u6570\u8fc7\u591a"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static mp4ToGif(Ljava/io/File;Ljava/io/File;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 107
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 108
    const/16 v0, 0x9

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    .line 109
    const-wide/16 v2, 0x7d0

    if-eqz v0, :cond_1b

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_1c

    :cond_1b
    move-wide v4, v2

    .line 110
    :goto_1c
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_23

    goto :goto_24

    :cond_23
    move-wide v2, v4

    .line 111
    :goto_24
    const-wide/16 v4, 0x3a98

    cmp-long v0, v2, v4

    if-lez v0, :cond_2b

    move-wide v2, v4

    .line 113
    :cond_2b
    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_34

    const/16 v0, 0xf

    goto :goto_36

    :cond_34
    const/16 v0, 0xa

    .line 114
    :goto_36
    const/16 v4, 0x3e8

    div-int/2addr v4, v0

    .line 115
    div-int/lit8 v0, v4, 0xa

    const/4 v5, 0x2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 117
    const/4 v5, 0x3

    invoke-virtual {v1, v6, v7, v5}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 118
    if-eqz v8, :cond_168

    .line 119
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 120
    nop

    .line 121
    nop

    .line 122
    const/4 v11, 0x1

    const/16 v12, 0x1e0

    if-gt v9, v12, :cond_58

    if-le v10, v12, :cond_6b

    .line 123
    :cond_58
    if-lt v9, v10, :cond_63

    mul-int/lit16 v10, v10, 0x1e0

    div-int/2addr v10, v9

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v9, v12

    goto :goto_6b

    .line 124
    :cond_63
    mul-int/lit16 v9, v9, 0x1e0

    div-int/2addr v9, v10

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    move v10, v12

    .line 126
    :cond_6b
    :goto_6b
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 128
    new-instance v8, Ljava/io/BufferedOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    move-object/from16 v13, p1

    invoke-direct {v12, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const v13, 0x8000

    invoke-direct {v8, v12, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_7d
    .catchall {:try_start_5 .. :try_end_7d} :catchall_170

    .line 129
    :try_start_7d
    new-instance v12, Lcom/deepseek/chat/GifExporter$GifWriter;

    invoke-direct {v12, v8, v9, v10}, Lcom/deepseek/chat/GifExporter$GifWriter;-><init>(Ljava/io/OutputStream;II)V

    .line 130
    invoke-virtual {v12}, Lcom/deepseek/chat/GifExporter$GifWriter;->writeHeader()V

    .line 131
    mul-int v15, v9, v10

    new-array v14, v15, [I

    .line 132
    new-array v13, v15, [B

    .line 133
    nop

    :goto_8c
    cmp-long v16, v6, v2

    if-gez v16, :cond_14e

    .line 134
    const-wide/16 v16, 0x3e8

    move-object/from16 p1, v12

    mul-long v11, v6, v16

    invoke-virtual {v1, v11, v12, v5}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 135
    if-nez v11, :cond_a7

    move-wide/from16 v17, v2

    move v2, v5

    move-object v12, v13

    move-object/from16 v21, v14

    move v5, v15

    move-object/from16 v3, p1

    goto/16 :goto_141

    .line 136
    :cond_a7
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    if-ne v12, v9, :cond_b7

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    if-ne v12, v10, :cond_b7

    .line 137
    move-object/from16 p0, v11

    const/4 v12, 0x1

    goto :goto_be

    :cond_b7
    const/4 v12, 0x1

    invoke-static {v11, v9, v10, v12}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v16

    move-object/from16 p0, v16

    .line 138
    :goto_be
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    move-object v12, v13

    move-object/from16 v13, p0

    move-object/from16 v21, v14

    move v5, v15

    move/from16 v15, v16

    move/from16 v16, v9

    move/from16 v19, v9

    move/from16 v20, v10

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 139
    move-object/from16 v13, p0

    if-eq v13, v11, :cond_dc

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 140
    :cond_dc
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 142
    const/4 v11, 0x0

    :goto_e0
    if-ge v11, v5, :cond_139

    .line 143
    aget v13, v21, v11

    .line 144
    shr-int/lit8 v14, v13, 0x10

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v13, 0x8

    and-int/lit16 v15, v15, 0xff

    and-int/lit16 v13, v13, 0xff

    .line 145
    sub-int v16, v14, v15

    move-wide/from16 v17, v2

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_118

    sub-int v2, v15, v13

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-ge v2, v3, :cond_118

    sub-int v2, v14, v13

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-ge v2, v3, :cond_118

    .line 146
    add-int/2addr v14, v15

    add-int/2addr v14, v13

    const/4 v2, 0x3

    div-int/2addr v14, v2

    .line 147
    mul-int/lit8 v14, v14, 0x27

    div-int/lit16 v14, v14, 0xff

    add-int/lit16 v14, v14, 0xd8

    int-to-byte v3, v14

    aput-byte v3, v12, v11

    .line 148
    goto :goto_134

    .line 145
    :cond_118
    const/4 v2, 0x3

    .line 149
    mul-int/lit8 v14, v14, 0x5

    add-int/lit8 v14, v14, 0x7f

    div-int/lit16 v14, v14, 0xff

    .line 150
    mul-int/lit8 v15, v15, 0x5

    add-int/lit8 v15, v15, 0x7f

    div-int/lit16 v15, v15, 0xff

    .line 151
    mul-int/lit8 v13, v13, 0x5

    add-int/lit8 v13, v13, 0x7f

    div-int/lit16 v13, v13, 0xff

    .line 152
    mul-int/lit8 v14, v14, 0x24

    mul-int/lit8 v15, v15, 0x6

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    int-to-byte v3, v14

    aput-byte v3, v12, v11

    .line 142
    :goto_134
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v2, v17

    goto :goto_e0

    .line 155
    :cond_139
    move-wide/from16 v17, v2

    const/4 v2, 0x3

    move-object/from16 v3, p1

    invoke-virtual {v3, v12, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->writeFrame([BI)V

    .line 133
    :goto_141
    int-to-long v13, v4

    add-long/2addr v6, v13

    move v15, v5

    move-object v13, v12

    move-object/from16 v14, v21

    const/4 v11, 0x1

    move v5, v2

    move-object v12, v3

    move-wide/from16 v2, v17

    goto/16 :goto_8c

    .line 157
    :cond_14e
    move-object v3, v12

    invoke-virtual {v3}, Lcom/deepseek/chat/GifExporter$GifWriter;->finish()V
    :try_end_152
    .catchall {:try_start_7d .. :try_end_152} :catchall_15c

    .line 158
    :try_start_152
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_170

    .line 160
    :try_start_155
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_158
    .catchall {:try_start_155 .. :try_end_158} :catchall_159

    goto :goto_15b

    :catchall_159
    move-exception v0

    .line 161
    nop

    .line 162
    :goto_15b
    return-void

    .line 128
    :catchall_15c
    move-exception v0

    move-object v2, v0

    :try_start_15e
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_161
    .catchall {:try_start_15e .. :try_end_161} :catchall_162

    goto :goto_167

    :catchall_162
    move-exception v0

    move-object v3, v0

    :try_start_164
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_167
    throw v2

    .line 118
    :cond_168
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u65e0\u6cd5\u89e3\u7801\u89c6\u9891\u5e27"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_170
    .catchall {:try_start_164 .. :try_end_170} :catchall_170

    .line 160
    :catchall_170
    move-exception v0

    move-object v2, v0

    :try_start_172
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_175
    .catchall {:try_start_172 .. :try_end_175} :catchall_176

    goto :goto_177

    :catchall_176
    move-exception v0

    .line 161
    :goto_177
    throw v2
.end method

.method private static saveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 165
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v0, v1, :cond_8d

    .line 166
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 167
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 168
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string p2, "mime_type"

    const-string v1, "image/gif"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string p2, "relative_path"

    const-string v1, "DCIM/bili"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 172
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 173
    if-eqz p2, :cond_85

    .line 174
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_3d
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_7b

    .line 175
    if-eqz p1, :cond_68

    .line 176
    :try_start_43
    new-array v2, v2, [B

    .line 178
    :goto_45
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4f

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_66

    goto :goto_45

    .line 179
    :cond_4f
    if-eqz p1, :cond_54

    :try_start_51
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_7b

    :cond_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 180
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 181
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 182
    const/4 p1, 0x0

    invoke-virtual {p0, p2, v0, p1, p1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 183
    goto :goto_c4

    .line 174
    :catchall_66
    move-exception p0

    goto :goto_70

    .line 175
    :cond_68
    :try_start_68
    new-instance p0, Ljava/lang/Exception;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 174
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

    .line 173
    :cond_85
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa GIF \u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 184
    :cond_8d
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "bili"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 185
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 186
    :cond_a3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 187
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_ad
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_cf

    .line 188
    :try_start_b2
    new-array p2, v2, [B

    .line 190
    :goto_b4
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_be

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_c5

    goto :goto_b4

    .line 191
    :cond_be
    :try_start_be
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_cf

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 193
    :goto_c4
    return-void

    .line 187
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

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 41
    if-eqz p0, :cond_44

    if-eqz p1, :cond_44

    if-nez p2, :cond_7

    goto :goto_44

    .line 42
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 43
    const-string v0, "[\\\\/:*?\"<>|\\r\\n]"

    const-string v1, "_"

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "(?i)\\.(mp4|gif)$"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".gif"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 45
    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u5e76\u8f6c\u6362\u4e3a GIF\u2026"

    invoke-static {p0, v0}, Lcom/deepseek/chat/GifExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 46
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/deepseek/chat/GifExporter$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/deepseek/chat/GifExporter$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "dfy-gif-exp"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 65
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 66
    const/4 p0, 0x1

    return p0

    .line 41
    :cond_44
    :goto_44
    const/4 p0, 0x0

    return p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/deepseek/chat/GifExporter$1;

    invoke-direct {v1, p0, p1}, Lcom/deepseek/chat/GifExporter$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 38
    return-void
.end method
