.class public final Lcom/deepseek/chat/DashMuxer;
.super Ljava/lang/Object;
.source "DashMuxer.java"


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"


# direct methods
.method static bridge synthetic -$$Nest$smdownloadAny(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V
    .registers 8

    invoke-static/range {p0 .. p7}, Lcom/deepseek/chat/DashMuxer;->downloadAny(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V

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

    .line 186
    nop

    :goto_1
    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v1

    .line 187
    if-gez v1, :cond_9

    .line 196
    return-void

    .line 188
    :cond_9
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 189
    iput v1, p4, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 190
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v1

    iput-wide v1, p4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 191
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v1

    .line 192
    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_1c

    move v0, v2

    :cond_1c
    iput v0, p4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 193
    invoke-virtual {p1, p2, p3, p4}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 194
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->advance()Z

    .line 195
    goto :goto_1
.end method

.method private static downloadAny(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    move-object/from16 v1, p3

    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u65e0\u53ef\u7528\u8282\u70b9"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 80
    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_34

    aget-object v4, v1, v3

    .line 81
    if-eqz v4, :cond_16

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_18

    :cond_16
    const-string v4, ""

    :goto_18
    move-object v8, v4

    .line 82
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_20

    goto :goto_31

    .line 84
    :cond_20
    move-object v5, p0

    move v6, p1

    move-object v7, p2

    move-object/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move-object/from16 v12, p7

    :try_start_2b
    invoke-static/range {v5 .. v12}, Lcom/deepseek/chat/DashMuxer;->downloadTo(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2f

    .line 85
    return-void

    .line 86
    :catch_2f
    move-exception v0

    .line 87
    nop

    .line 80
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 90
    :cond_34
    throw v0
.end method

.method private static downloadTo(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    move-object/from16 v0, p7

    .line 95
    const/4 v1, 0x0

    move-object/from16 v2, p3

    move v3, v1

    :goto_6
    const/4 v4, 0x5

    if-ge v3, v4, :cond_194

    .line 96
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 97
    const-string v5, "GET"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 98
    const/16 v5, 0x4e20

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 99
    const v5, 0xea60

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 100
    invoke-virtual {v4, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 101
    const-string v5, "Referer"

    const-string v6, "https://www.bilibili.com/"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string v5, "Origin"

    const-string v6, "https://www.bilibili.com"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string v5, "User-Agent"

    const-string v6, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    const-string v5, "Accept"

    const-string v6, "*/*"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 106
    const/16 v6, 0x12d

    const-string v7, "HTTP "

    if-eq v5, v6, :cond_154

    const/16 v6, 0x12e

    if-eq v5, v6, :cond_154

    const/16 v6, 0x12f

    if-eq v5, v6, :cond_154

    const/16 v6, 0x133

    if-eq v5, v6, :cond_154

    const/16 v6, 0x134

    if-ne v5, v6, :cond_63

    move-object/from16 v9, p0

    move-object/from16 v8, p4

    goto/16 :goto_158

    .line 113
    :cond_63
    const/16 v2, 0xc8

    if-lt v5, v2, :cond_13a

    const/16 v2, 0x12c

    if-ge v5, v2, :cond_13a

    .line 117
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2

    .line 118
    nop

    .line 119
    :try_start_70
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_135

    :try_start_74
    new-instance v6, Ljava/io/FileOutputStream;

    move-object/from16 v8, p4

    invoke-direct {v6, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_127

    .line 120
    const v7, 0x8000

    :try_start_7e
    new-array v7, v7, [B

    const-wide/16 v8, 0x0

    move-wide v10, v8

    move-wide v12, v10

    .line 122
    :goto_84
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v14

    if-lez v14, :cond_10e

    .line 123
    invoke-virtual {v6, v7, v1, v14}, Ljava/io/FileOutputStream;->write([BII)V

    .line 124
    int-to-long v14, v14

    add-long/2addr v10, v14

    .line 125
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 126
    sub-long v16, v14, v12

    const-wide/16 v18, 0x15e

    cmp-long v16, v16, v18

    if-ltz v16, :cond_107

    .line 127
    nop

    .line 128
    cmp-long v12, v2, v8

    if-lez v12, :cond_a9

    sub-int v13, p6, p5

    int-to-long v8, v13

    mul-long/2addr v8, v10

    div-long/2addr v8, v2

    long-to-int v8, v8

    add-int v8, p5, v8

    goto :goto_ab

    :cond_a9
    move/from16 v8, p5

    .line 129
    :goto_ab
    if-lez v12, :cond_e1

    .line 130
    invoke-static {v10, v11}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v3}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v1, " "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v13, "% \u00b7 "

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, " / "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_fc

    .line 131
    :cond_e1
    invoke-static {v10, v11}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " \u00b7 "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 132
    :goto_fc
    move-object/from16 v9, p0

    move/from16 v12, p1

    move-object/from16 v13, p2

    invoke-static {v9, v12, v13, v8, v1}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V
    :try_end_105
    .catchall {:try_start_7e .. :try_end_105} :catchall_11b

    move-wide v12, v14

    goto :goto_109

    .line 126
    :cond_107
    move-object/from16 v9, p0

    .line 134
    :goto_109
    const/4 v1, 0x0

    const-wide/16 v8, 0x0

    goto/16 :goto_84

    .line 135
    :cond_10e
    :try_start_10e
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_127

    if-eqz v5, :cond_116

    :try_start_113
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_116
    .catchall {:try_start_113 .. :try_end_116} :catchall_135

    .line 136
    :cond_116
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    nop

    .line 138
    return-void

    .line 119
    :catchall_11b
    move-exception v0

    move-object v1, v0

    :try_start_11d
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_120
    .catchall {:try_start_11d .. :try_end_120} :catchall_121

    goto :goto_126

    :catchall_121
    move-exception v0

    move-object v2, v0

    :try_start_123
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_126
    throw v1
    :try_end_127
    .catchall {:try_start_123 .. :try_end_127} :catchall_127

    :catchall_127
    move-exception v0

    move-object v1, v0

    if-eqz v5, :cond_134

    :try_start_12b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_12e
    .catchall {:try_start_12b .. :try_end_12e} :catchall_12f

    goto :goto_134

    :catchall_12f
    move-exception v0

    move-object v2, v0

    :try_start_131
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_134
    :goto_134
    throw v1
    :try_end_135
    .catchall {:try_start_131 .. :try_end_135} :catchall_135

    .line 136
    :catchall_135
    move-exception v0

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    throw v0

    .line 114
    :cond_13a
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 115
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_154
    move-object/from16 v9, p0

    move-object/from16 v8, p4

    .line 107
    :goto_158
    const-string v1, "Location"

    invoke-virtual {v4, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 109
    if-eqz v1, :cond_17d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_17d

    .line 110
    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    .line 111
    nop

    .line 95
    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x0

    goto/16 :goto_6

    .line 109
    :cond_17d
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_194
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u91cd\u5b9a\u5411\u6b21\u6570\u8fc7\u591a"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .registers 6

    .line 176
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    .line 177
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_1d

    .line 178
    invoke-virtual {p0, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 179
    if-eqz v2, :cond_1a

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v1

    .line 177
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 181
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

    .line 144
    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    .line 145
    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    .line 146
    nop

    .line 148
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 150
    const-string p0, "video/"

    invoke-static {v0, p0}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p0

    .line 151
    const-string p1, "audio/"

    invoke-static {v1, p1}, Lcom/deepseek/chat/DashMuxer;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p1

    .line 152
    if-ltz p0, :cond_7a

    .line 153
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 154
    invoke-virtual {v0, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p0

    .line 155
    new-instance v3, Landroid/media/MediaMuxer;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_82

    .line 156
    :try_start_39
    invoke-virtual {v3, p0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p0

    .line 157
    nop

    .line 158
    if-ltz p1, :cond_4c

    .line 159
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 160
    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    goto :goto_4d

    .line 158
    :cond_4c
    const/4 p1, -0x1

    .line 162
    :goto_4d
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->start()V

    .line 163
    const/high16 p2, 0x100000

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 164
    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 165
    invoke-static {v0, v3, p0, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 166
    if-ltz p1, :cond_63

    invoke-static {v1, v3, p1, p2, v2}, Lcom/deepseek/chat/DashMuxer;->copyTrack(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 167
    :cond_63
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->stop()V
    :try_end_66
    .catchall {:try_start_39 .. :try_end_66} :catchall_77

    .line 169
    :try_start_66
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6b

    :catchall_6a
    move-exception p0

    .line 170
    :goto_6b
    :try_start_6b
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_6f

    goto :goto_70

    :catchall_6f
    move-exception p0

    .line 171
    :goto_70
    :try_start_70
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_76

    :catchall_74
    move-exception p0

    .line 172
    nop

    .line 173
    :goto_76
    return-void

    .line 169
    :catchall_77
    move-exception p0

    move-object v2, v3

    goto :goto_83

    .line 152
    :cond_7a
    :try_start_7a
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u672a\u627e\u5230\u89c6\u9891\u8f68"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_82
    .catchall {:try_start_7a .. :try_end_82} :catchall_82

    .line 169
    :catchall_82
    move-exception p0

    :goto_83
    if-eqz v2, :cond_8a

    :try_start_85
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8a

    :catchall_89
    move-exception p1

    .line 170
    :cond_8a
    :goto_8a
    :try_start_8a
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    goto :goto_8f

    :catchall_8e
    move-exception p1

    .line 171
    :goto_8f
    :try_start_8f
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_93

    goto :goto_94

    :catchall_93
    move-exception p1

    .line 172
    :goto_94
    throw p0
.end method

.method private static saveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v0, v1, :cond_8d

    .line 200
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 201
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 202
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string p2, "mime_type"

    const-string v1, "video/mp4"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string p2, "relative_path"

    const-string v1, "DCIM/bili"

    invoke-virtual {v0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 206
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 207
    if-eqz p2, :cond_85

    .line 208
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_3d
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_7b

    .line 209
    if-eqz p1, :cond_68

    .line 210
    :try_start_43
    new-array v2, v2, [B

    .line 212
    :goto_45
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4f

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_66

    goto :goto_45

    .line 213
    :cond_4f
    if-eqz p1, :cond_54

    :try_start_51
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_7b

    :cond_54
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 214
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 215
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 216
    const/4 p1, 0x0

    invoke-virtual {p0, p2, v0, p1, p1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 217
    goto :goto_c4

    .line 208
    :catchall_66
    move-exception p0

    goto :goto_70

    .line 209
    :cond_68
    :try_start_68
    new-instance p0, Ljava/lang/Exception;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 208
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

    .line 207
    :cond_85
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u5a92\u4f53\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_8d
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "bili"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 220
    :cond_a3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 221
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_ad
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_cf

    .line 222
    :try_start_b2
    new-array p2, v2, [B

    .line 224
    :goto_b4
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_be

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_c5

    goto :goto_b4

    .line 225
    :cond_be
    :try_start_be
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_cf

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 227
    :goto_c4
    return-void

    .line 221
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
    .registers 10

    .line 42
    if-eqz p0, :cond_32

    if-eqz p1, :cond_32

    if-eqz p2, :cond_32

    if-nez p3, :cond_9

    goto :goto_32

    .line 43
    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 44
    const-string p0, "[\\\\/:*?\"<>|\\r\\n]"

    const-string v0, "_"

    invoke-virtual {p3, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 45
    invoke-static {v1, v3}, Lcom/deepseek/chat/DlProgress;->start(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 46
    const-string p0, "\u5f00\u59cb\u4e0b\u8f7d\u5e76\u5408\u5e76 1080P \u89c6\u9891\u2026"

    invoke-static {v1, p0}, Lcom/deepseek/chat/DashMuxer;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 47
    new-instance p0, Ljava/lang/Thread;

    new-instance p3, Lcom/deepseek/chat/DashMuxer$2;

    move-object v0, p3

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/deepseek/chat/DashMuxer$2;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "dfy-dash-mux"

    invoke-direct {p0, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 75
    const/4 p0, 0x1

    return p0

    .line 42
    :cond_32
    :goto_32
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
