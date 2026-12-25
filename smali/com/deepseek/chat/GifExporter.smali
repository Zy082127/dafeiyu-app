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

.method static bridge synthetic -$$Nest$smmp4ToGif(Landroid/content/Context;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/deepseek/chat/GifExporter;->mp4ToGif(Landroid/content/Context;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)V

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

    .line 75
    nop

    .line 76
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/4 v2, 0x5

    if-ge v1, v2, :cond_f1

    .line 77
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 78
    const-string v3, "GET"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 79
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 80
    const v3, 0xea60

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 81
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 82
    const-string v3, "Referer"

    const-string v4, "https://x.com/"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 86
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

    .line 93
    :cond_54
    const/16 p0, 0xc8

    if-lt v3, p0, :cond_9c

    const/16 p0, 0x12c

    if-ge v3, p0, :cond_9c

    .line 97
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

    .line 98
    const p1, 0x8000

    :try_start_68
    new-array p1, p1, [B

    .line 100
    :goto_6a
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_74

    invoke-virtual {v1, p1, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_73
    .catchall {:try_start_68 .. :try_end_73} :catchall_81

    goto :goto_6a

    .line 101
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

    .line 102
    :cond_7c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 103
    nop

    .line 104
    return-void

    .line 97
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

    .line 102
    :catchall_97
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 103
    throw p0

    .line 94
    :cond_9c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 95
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

    .line 87
    :cond_b6
    :goto_b6
    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 88
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 89
    if-eqz v4, :cond_da

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_da

    .line 90
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 91
    nop

    .line 76
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 89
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

    .line 106
    :cond_f1
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u91cd\u5b9a\u5411\u6b21\u6570\u8fc7\u591a"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static mp4ToGif(Landroid/content/Context;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)V
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 112
    :try_start_5
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 113
    const/16 v0, 0x9

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    .line 114
    const-wide/16 v2, 0x7d0

    if-eqz v0, :cond_1b

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_1c

    :cond_1b
    move-wide v4, v2

    .line 115
    :goto_1c
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_23

    goto :goto_24

    :cond_23
    move-wide v2, v4

    .line 116
    :goto_24
    const-wide/16 v4, 0x3a98

    cmp-long v0, v2, v4

    if-lez v0, :cond_2b

    move-wide v2, v4

    .line 118
    :cond_2b
    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_34

    const/16 v0, 0xf

    goto :goto_36

    :cond_34
    const/16 v0, 0xa

    .line 119
    :goto_36
    const/16 v4, 0x3e8

    div-int/2addr v4, v0

    .line 120
    div-int/lit8 v0, v4, 0xa

    const/4 v5, 0x2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 122
    const/4 v5, 0x3

    invoke-virtual {v1, v6, v7, v5}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 123
    if-eqz v8, :cond_1c1

    .line 124
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 125
    nop

    .line 126
    nop

    .line 127
    const/4 v11, 0x1

    const/16 v12, 0x1e0

    if-gt v9, v12, :cond_58

    if-le v10, v12, :cond_6b

    .line 128
    :cond_58
    if-lt v9, v10, :cond_63

    mul-int/lit16 v10, v10, 0x1e0

    div-int/2addr v10, v9

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v9, v12

    goto :goto_6b

    .line 129
    :cond_63
    mul-int/lit16 v9, v9, 0x1e0

    div-int/2addr v9, v10

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    move v10, v12

    .line 131
    :cond_6b
    :goto_6b
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 133
    new-instance v8, Ljava/io/BufferedOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    move-object/from16 v13, p4

    invoke-direct {v12, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const v13, 0x8000

    invoke-direct {v8, v12, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_7d
    .catchall {:try_start_5 .. :try_end_7d} :catchall_1c9

    .line 134
    :try_start_7d
    new-instance v12, Lcom/deepseek/chat/GifExporter$GifWriter;

    invoke-direct {v12, v8, v9, v10}, Lcom/deepseek/chat/GifExporter$GifWriter;-><init>(Ljava/io/OutputStream;II)V

    .line 135
    invoke-virtual {v12}, Lcom/deepseek/chat/GifExporter$GifWriter;->writeHeader()V

    .line 136
    mul-int v15, v9, v10

    new-array v14, v15, [I

    .line 137
    new-array v13, v15, [B

    .line 138
    nop

    .line 139
    move-wide/from16 v21, v6

    :goto_8e
    cmp-long v16, v6, v2

    if-gez v16, :cond_1a7

    .line 140
    const-wide/16 v16, 0x3e8

    move-object/from16 p4, v12

    mul-long v11, v6, v16

    invoke-virtual {v1, v11, v12, v5}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 141
    if-nez v11, :cond_b1

    move/from16 v11, p1

    move/from16 v16, v9

    move-object v12, v13

    move-object/from16 v23, v14

    move/from16 v17, v15

    move-object/from16 v15, p2

    move-object/from16 v9, p4

    move-wide/from16 p3, v6

    move-object/from16 v7, p0

    goto/16 :goto_196

    .line 142
    :cond_b1
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    if-ne v12, v9, :cond_c1

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    if-ne v12, v10, :cond_c1

    .line 143
    move-object/from16 p3, v11

    const/4 v12, 0x1

    goto :goto_c8

    :cond_c1
    const/4 v12, 0x1

    invoke-static {v11, v9, v10, v12}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v16

    move-object/from16 p3, v16

    .line 144
    :goto_c8
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    move-object v12, v13

    move-object/from16 v13, p3

    move-object/from16 v23, v14

    move v5, v15

    move/from16 v15, v16

    move/from16 v16, v9

    move/from16 v19, v9

    move/from16 v20, v10

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 145
    move-object/from16 v13, p3

    if-eq v13, v11, :cond_e6

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 146
    :cond_e6
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 147
    const/4 v11, 0x0

    :goto_ea
    if-ge v11, v5, :cond_147

    .line 148
    aget v13, v23, v11

    .line 149
    shr-int/lit8 v14, v13, 0x10

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v13, 0x8

    and-int/lit16 v15, v15, 0xff

    and-int/lit16 v13, v13, 0xff

    .line 150
    sub-int v16, v14, v15

    move/from16 v17, v5

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v5

    move/from16 v16, v9

    const/16 v9, 0x8

    if-ge v5, v9, :cond_124

    sub-int v5, v15, v13

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v9, :cond_124

    sub-int v5, v14, v13

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v9, :cond_124

    .line 151
    add-int/2addr v14, v15

    add-int/2addr v14, v13

    const/4 v5, 0x3

    div-int/2addr v14, v5

    .line 152
    mul-int/lit8 v14, v14, 0x27

    div-int/lit16 v14, v14, 0xff

    add-int/lit16 v14, v14, 0xd8

    int-to-byte v9, v14

    aput-byte v9, v12, v11

    .line 153
    goto :goto_140

    .line 150
    :cond_124
    const/4 v5, 0x3

    .line 154
    mul-int/lit8 v14, v14, 0x5

    add-int/lit8 v14, v14, 0x7f

    div-int/lit16 v14, v14, 0xff

    .line 155
    mul-int/lit8 v15, v15, 0x5

    add-int/lit8 v15, v15, 0x7f

    div-int/lit16 v15, v15, 0xff

    .line 156
    mul-int/lit8 v13, v13, 0x5

    add-int/lit8 v13, v13, 0x7f

    div-int/lit16 v13, v13, 0xff

    .line 157
    mul-int/lit8 v14, v14, 0x24

    mul-int/lit8 v15, v15, 0x6

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    int-to-byte v9, v14

    aput-byte v9, v12, v11

    .line 147
    :goto_140
    add-int/lit8 v11, v11, 0x1

    move/from16 v9, v16

    move/from16 v5, v17

    goto :goto_ea

    .line 160
    :cond_147
    move/from16 v17, v5

    move/from16 v16, v9

    const/4 v5, 0x3

    move-object/from16 v9, p4

    invoke-virtual {v9, v12, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->writeFrame([BI)V

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 162
    sub-long v18, v13, v21

    const-wide/16 v24, 0x15e

    cmp-long v11, v18, v24

    if-ltz v11, :cond_18e

    .line 163
    nop

    .line 164
    const-wide/16 v18, 0x41

    mul-long v18, v18, v6

    move-wide/from16 p3, v6

    div-long v5, v18, v2

    long-to-int v5, v5

    add-int/lit8 v5, v5, 0x1e

    .line 165
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6b63\u5728\u7f16\u7801 GIF "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "%\u2026"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p0

    move/from16 v11, p1

    move-object/from16 v15, p2

    invoke-static {v7, v11, v15, v5, v6}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    move-wide/from16 v21, v13

    goto :goto_196

    .line 162
    :cond_18e
    move/from16 v11, p1

    move-object/from16 v15, p2

    move-wide/from16 p3, v6

    move-object/from16 v7, p0

    .line 139
    :goto_196
    int-to-long v5, v4

    move-wide/from16 v13, p3

    add-long/2addr v5, v13

    move-wide v6, v5

    move-object v13, v12

    move/from16 v15, v17

    move-object/from16 v14, v23

    const/4 v5, 0x3

    const/4 v11, 0x1

    move-object v12, v9

    move/from16 v9, v16

    goto/16 :goto_8e

    .line 168
    :cond_1a7
    move-object v9, v12

    invoke-virtual {v9}, Lcom/deepseek/chat/GifExporter$GifWriter;->finish()V
    :try_end_1ab
    .catchall {:try_start_7d .. :try_end_1ab} :catchall_1b5

    .line 169
    :try_start_1ab
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1ae
    .catchall {:try_start_1ab .. :try_end_1ae} :catchall_1c9

    .line 171
    :try_start_1ae
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1b1
    .catchall {:try_start_1ae .. :try_end_1b1} :catchall_1b2

    goto :goto_1b4

    :catchall_1b2
    move-exception v0

    .line 172
    nop

    .line 173
    :goto_1b4
    return-void

    .line 133
    :catchall_1b5
    move-exception v0

    move-object v2, v0

    :try_start_1b7
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1ba
    .catchall {:try_start_1b7 .. :try_end_1ba} :catchall_1bb

    goto :goto_1c0

    :catchall_1bb
    move-exception v0

    move-object v3, v0

    :try_start_1bd
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1c0
    throw v2

    .line 123
    :cond_1c1
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u65e0\u6cd5\u89e3\u7801\u89c6\u9891\u5e27"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1c9
    .catchall {:try_start_1bd .. :try_end_1c9} :catchall_1c9

    .line 171
    :catchall_1c9
    move-exception v0

    move-object v2, v0

    :try_start_1cb
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1ce
    .catchall {:try_start_1cb .. :try_end_1ce} :catchall_1cf

    goto :goto_1d0

    :catchall_1cf
    move-exception v0

    .line 172
    :goto_1d0
    throw v2
.end method

.method private static saveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 176
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v0, v1, :cond_8d

    .line 177
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 178
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 179
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string p2, "mime_type"

    const-string v1, "image/gif"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string p2, "relative_path"

    const-string v1, "DCIM/bili"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 183
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 184
    if-eqz p2, :cond_85

    .line 185
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_3d
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_7b

    .line 186
    if-eqz p1, :cond_68

    .line 187
    :try_start_43
    new-array v2, v2, [B

    .line 189
    :goto_45
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4f

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_66

    goto :goto_45

    .line 190
    :cond_4f
    if-eqz p1, :cond_54

    :try_start_51
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_7b

    :cond_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 191
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 192
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 193
    const/4 p1, 0x0

    invoke-virtual {p0, p2, v0, p1, p1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 194
    goto :goto_c4

    .line 185
    :catchall_66
    move-exception p0

    goto :goto_70

    .line 186
    :cond_68
    :try_start_68
    new-instance p0, Ljava/lang/Exception;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 185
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

    .line 184
    :cond_85
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa GIF \u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 195
    :cond_8d
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "bili"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 197
    :cond_a3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 198
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_ad
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_cf

    .line 199
    :try_start_b2
    new-array p2, v2, [B

    .line 201
    :goto_b4
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_be

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_c5

    goto :goto_b4

    .line 202
    :cond_be
    :try_start_be
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_cf

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 204
    :goto_c4
    return-void

    .line 198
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
    .registers 6

    .line 41
    if-eqz p0, :cond_48

    if-eqz p1, :cond_48

    if-nez p2, :cond_7

    goto :goto_48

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
    invoke-static {p0, p2}, Lcom/deepseek/chat/DlProgress;->start(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 46
    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u5e76\u8f6c\u6362\u4e3a GIF\u2026"

    invoke-static {p0, v1}, Lcom/deepseek/chat/GifExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 47
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/deepseek/chat/GifExporter$2;

    invoke-direct {v2, p0, v0, p2, p1}, Lcom/deepseek/chat/GifExporter$2;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    const-string p0, "dfy-gif-exp"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 71
    const/4 p0, 0x1

    return p0

    .line 41
    :cond_48
    :goto_48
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
