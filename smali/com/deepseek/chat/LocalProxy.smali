.class public Lcom/deepseek/chat/LocalProxy;
.super Ljava/lang/Object;
.source "LocalProxy.java"


# static fields
.field private static final AWEME_PATTERNS:[Ljava/util/regex/Pattern;

.field private static final BV_PATTERN:Ljava/util/regex/Pattern;

.field public static final PORT:I = 0x22c3

.field public static TOKEN:Ljava/lang/String;

.field public static TOKEN_PARAM:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "DeepSeekChat"


# instance fields
.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private volatile running:Z

.field private serverSocket:Ljava/net/ServerSocket;


# direct methods
.method public static synthetic $r8$lambda$MXl113v8sOdTu2q3P7XDOiFVsHQ(Lcom/deepseek/chat/LocalProxy;)V
    .registers 1

    invoke-direct {p0}, Lcom/deepseek/chat/LocalProxy;->acceptLoop()V

    return-void
.end method

.method public static synthetic $r8$lambda$rVAx_loFLpFdFMit_KtlDztx5Go(Lcom/deepseek/chat/LocalProxy;Ljava/net/Socket;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/deepseek/chat/LocalProxy;->lambda$acceptLoop$0(Ljava/net/Socket;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/deepseek/chat/LocalProxy;->TOKEN:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "&t="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/deepseek/chat/LocalProxy;->TOKEN_PARAM:Ljava/lang/String;

    const-string v0, "BV[0-9A-Za-z]{10}"

    .line 36
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/deepseek/chat/LocalProxy;->BV_PATTERN:Ljava/util/regex/Pattern;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/util/regex/Pattern;

    const-string v1, "/(?:share/)?(?:video|note)/(\\d{8,})"

    .line 39
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "modal_id=(\\d{8,})"

    .line 40
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "\"itemId\"\\s*:\\s*\"(\\d{8,})\""

    .line 41
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "\"aweme_id\"\\s*:\\s*\"(\\d{8,})\""

    .line 42
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/deepseek/chat/LocalProxy;->AWEME_PATTERNS:[Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/deepseek/chat/LocalProxy;->running:Z

    .line 47
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/deepseek/chat/LocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private acceptLoop()V
    .registers 4

    .line 73
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/deepseek/chat/LocalProxy;->running:Z

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/deepseek/chat/LocalProxy;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_3d

    .line 75
    :try_start_e
    iget-object v0, p0, Lcom/deepseek/chat/LocalProxy;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/deepseek/chat/LocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;-><init>(Lcom/deepseek/chat/LocalProxy;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1e} :catch_1f

    goto :goto_0

    :catch_1f
    move-exception v0

    .line 78
    iget-boolean v1, p0, Lcom/deepseek/chat/LocalProxy;->running:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "accept \u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeepSeekChat"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_3d
    return-void
.end method

.method private static appendCors(Ljava/lang/StringBuilder;)V
    .registers 2

    const-string v0, "Access-Control-Allow-Origin: https://appassets.androidplatform.net\r\n"

    .line 423
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Access-Control-Allow-Methods: GET, POST, DELETE, OPTIONS\r\n"

    .line 424
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Access-Control-Allow-Headers: *\r\n"

    .line 425
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Access-Control-Max-Age: 86400\r\n"

    .line 426
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static escape(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, "proxy error"

    return-object p0

    :cond_5
    const-string v0, "\\"

    const-string v1, "\\\\"

    .line 460
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handle(Ljava/net/Socket;)V
    .registers 20

    move-object/from16 v1, p1

    const-string v0, "\r\n"

    const-string v2, "User-Agent"

    const v3, 0x2bf20

    const/4 v5, 0x0

    .line 89
    :try_start_a
    invoke-virtual {v1, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 90
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    .line 92
    invoke-static {v6}, Lcom/deepseek/chat/LocalProxy;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_390

    .line 93
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1f

    goto/16 :goto_390

    :cond_1f
    const-string v8, " "

    .line 97
    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 98
    array-length v8, v7
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_26} :catch_39e
    .catchall {:try_start_a .. :try_end_26} :catchall_39b

    const/4 v9, 0x2

    if-ge v8, v9, :cond_33

    .line 99
    :try_start_29
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_2c} :catch_30
    .catchall {:try_start_29 .. :try_end_2c} :catchall_39b

    .line 301
    :try_start_2c
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2f} :catch_2f

    :catch_2f
    return-void

    :catch_30
    move-exception v0

    goto/16 :goto_3a0

    .line 102
    :cond_33
    :try_start_33
    aget-object v8, v7, v5

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    .line 103
    aget-object v7, v7, v9

    .line 106
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    move v11, v5

    .line 109
    :catch_44
    :cond_44
    :goto_44
    invoke-static {v6}, Lcom/deepseek/chat/LocalProxy;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v12
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_48} :catch_39e
    .catchall {:try_start_33 .. :try_end_48} :catchall_39b

    if-eqz v12, :cond_85

    :try_start_4a
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_85

    const/16 v13, 0x3a

    .line 110
    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-lez v13, :cond_44

    .line 112
    invoke-virtual {v12, v5, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    .line 113
    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 114
    new-instance v13, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda0;

    invoke-direct {v13}, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v10, v14, v13}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v13, "Content-Length"

    .line 115
    invoke-virtual {v14, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_7e} :catch_30
    .catchall {:try_start_4a .. :try_end_7e} :catchall_39b

    if-eqz v13, :cond_44

    .line 117
    :try_start_80
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_84} :catch_44
    .catchall {:try_start_80 .. :try_end_84} :catchall_39b

    goto :goto_44

    :cond_85
    :try_start_85
    const-string v12, "OPTIONS"

    .line 124
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_8b} :catch_39e
    .catchall {:try_start_85 .. :try_end_8b} :catchall_39b

    const-string v13, "application/json"

    if-eqz v12, :cond_9f

    const/16 v0, 0xcc

    .line 125
    :try_start_91
    invoke-static {v1, v0, v13}, Lcom/deepseek/chat/LocalProxy;->writeHead(Ljava/net/Socket;ILjava/lang/String;)V

    .line 126
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_9b} :catch_30
    .catchall {:try_start_91 .. :try_end_9b} :catchall_39b

    .line 301
    :try_start_9b
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_9e} :catch_9e

    :catch_9e
    return-void

    :cond_9f
    :try_start_9f
    new-array v12, v5, [B
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_a1} :catch_39e
    .catchall {:try_start_9f .. :try_end_a1} :catchall_39b

    const/16 v14, 0x2000

    if-lez v11, :cond_c2

    .line 132
    :try_start_a5
    new-instance v12, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v12}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-array v15, v14, [B

    :goto_ac
    if-lez v11, :cond_be

    .line 136
    invoke-static {v14, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v6, v15, v5, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-gez v4, :cond_b9

    goto :goto_be

    .line 138
    :cond_b9
    invoke-virtual {v12, v15, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    sub-int/2addr v11, v4

    goto :goto_ac

    .line 141
    :cond_be
    :goto_be
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_c2} :catch_30
    .catchall {:try_start_a5 .. :try_end_c2} :catchall_39b

    .line 144
    :cond_c2
    :try_start_c2
    sget-object v4, Lcom/deepseek/chat/LocalProxy;->TOKEN_PARAM:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :dfy_ok

    const/4 v4, 0x0

    goto :dfy_skip

    :dfy_ok
    invoke-static {v7}, Lcom/deepseek/chat/LocalProxy;->parseTarget(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :dfy_skip

    invoke-static {v4}, Lcom/deepseek/chat/SecGuard;->isPublicUrl(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :dfy_skip

    const/4 v4, 0x0

    :dfy_skip
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_c2 .. :try_end_c6} :catch_39e
    .catchall {:try_start_c2 .. :try_end_c6} :catchall_39b

    const/16 v6, 0x190

    if-nez v4, :cond_d3

    :try_start_ca
    const-string v0, "invalid target url"

    .line 146
    invoke-static {v1, v6, v0}, Lcom/deepseek/chat/LocalProxy;->writeError(Ljava/net/Socket;ILjava/lang/String;)V
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_cf} :catch_30
    .catchall {:try_start_ca .. :try_end_cf} :catchall_39b

    .line 301
    :try_start_cf
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_d2} :catch_d2

    :catch_d2
    return-void

    .line 150
    :cond_d3
    :try_start_d3
    new-instance v11, Ljava/net/URL;

    invoke-direct {v11, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;
    :try_end_de
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_de} :catch_39e
    .catchall {:try_start_d3 .. :try_end_de} :catchall_39b

    .line 152
    :try_start_de
    invoke-virtual {v15, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v14, 0x7530

    .line 153
    invoke-virtual {v15, v14}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 154
    invoke-virtual {v15, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 155
    invoke-virtual {v15, v9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 158
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f4
    :goto_f4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_f8} :catch_38c
    .catchall {:try_start_de .. :try_end_f8} :catchall_389

    if-eqz v10, :cond_128

    :try_start_fa
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 159
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 160
    invoke-static {v14}, Lcom/deepseek/chat/LocalProxy;->isHopByHop(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_10d

    goto :goto_f4

    .line 161
    :cond_10d
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    if-eqz v10, :cond_f4

    .line 162
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_f4

    .line 163
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v15, v14, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_124
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_124} :catch_125
    .catchall {:try_start_fa .. :try_end_124} :catchall_389

    goto :goto_f4

    :catch_125
    move-exception v0

    goto/16 :goto_38e

    .line 166
    :cond_128
    :try_start_128
    invoke-virtual {v15, v2}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_12c
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_12c} :catch_38c
    .catchall {:try_start_128 .. :try_end_12c} :catchall_389

    if-nez v3, :cond_133

    :try_start_12e
    const-string v3, "DeepSeekChatProxy/1.0"

    .line 167
    invoke-virtual {v15, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_133
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_133} :catch_125
    .catchall {:try_start_12e .. :try_end_133} :catchall_389

    .line 172
    :cond_133
    :try_start_133
    invoke-virtual {v11}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3
    :try_end_137
    .catch Ljava/lang/Exception; {:try_start_133 .. :try_end_137} :catch_38c
    .catchall {:try_start_133 .. :try_end_137} :catchall_389

    const-string v10, ""

    if-nez v3, :cond_13d

    move-object v3, v10

    goto :goto_147

    :cond_13d
    :try_start_13d
    invoke-virtual {v11}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_147
    const-string v11, "bilibili.com"

    .line 173
    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_14d
    .catch Ljava/lang/Exception; {:try_start_13d .. :try_end_14d} :catch_38c
    .catchall {:try_start_13d .. :try_end_14d} :catchall_389

    if-nez v11, :cond_172

    :try_start_14f
    const-string v11, "biliapi.net"

    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_172

    const-string v11, "bilivideo.com"

    .line 174
    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_172

    const-string v11, "biliimg.com"

    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_172

    const-string v11, "hdslb.com"

    .line 175
    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_16d
    .catch Ljava/lang/Exception; {:try_start_14f .. :try_end_16d} :catch_125
    .catchall {:try_start_14f .. :try_end_16d} :catchall_389

    if-eqz v11, :cond_170

    goto :goto_172

    :cond_170
    move v11, v5

    goto :goto_173

    :cond_172
    :goto_172
    move v11, v9

    :goto_173
    :try_start_173
    const-string v14, "b23.tv"

    .line 176
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14
    :try_end_179
    .catch Ljava/lang/Exception; {:try_start_173 .. :try_end_179} :catch_38c
    .catchall {:try_start_173 .. :try_end_179} :catchall_389

    if-nez v14, :cond_196

    :try_start_17b
    const-string v14, ".b23.tv"

    invoke-virtual {v3, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_196

    const-string v14, "bili2233.cn"

    .line 177
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_196

    const-string v14, ".bili2233.cn"

    invoke-virtual {v3, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14
    :try_end_191
    .catch Ljava/lang/Exception; {:try_start_17b .. :try_end_191} :catch_125
    .catchall {:try_start_17b .. :try_end_191} :catchall_389

    if-eqz v14, :cond_194

    goto :goto_196

    :cond_194
    move v14, v5

    goto :goto_197

    :cond_196
    :goto_196
    move v14, v9

    :goto_197
    :try_start_197
    const-string v5, "v.douyin.com"

    .line 178
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_19d
    .catch Ljava/lang/Exception; {:try_start_197 .. :try_end_19d} :catch_385
    .catchall {:try_start_197 .. :try_end_19d} :catchall_389

    if-nez v5, :cond_1af

    :try_start_19f
    const-string v5, ".v.douyin.com"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_1a5
    .catch Ljava/lang/Exception; {:try_start_19f .. :try_end_1a5} :catch_1aa
    .catchall {:try_start_19f .. :try_end_1a5} :catchall_389

    if-eqz v5, :cond_1a8

    goto :goto_1af

    :cond_1a8
    const/4 v5, 0x0

    goto :goto_1b0

    :catch_1aa
    move-exception v0

    move-object v4, v15

    const/4 v5, 0x0

    goto/16 :goto_3a1

    :cond_1af
    :goto_1af
    move v5, v9

    :goto_1b0
    :try_start_1b0
    const-string v6, "www.douyin.com"

    .line 179
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1b6
    .catch Ljava/lang/Exception; {:try_start_1b0 .. :try_end_1b6} :catch_385
    .catchall {:try_start_1b0 .. :try_end_1b6} :catchall_389

    if-nez v6, :cond_1c3

    :try_start_1b8
    const-string v6, "douyin.com"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1be
    .catch Ljava/lang/Exception; {:try_start_1b8 .. :try_end_1be} :catch_1aa
    .catchall {:try_start_1b8 .. :try_end_1be} :catchall_389

    if-eqz v3, :cond_1c1

    goto :goto_1c3

    :cond_1c1
    const/4 v3, 0x0

    goto :goto_1c4

    :cond_1c3
    :goto_1c3
    move v3, v9

    :goto_1c4
    const-string v6, "Referer"

    const-string v9, "1"

    move-object/from16 v17, v4

    const-string v4, "Accept"

    if-nez v11, :cond_1ea

    if-nez v14, :cond_1ea

    if-eqz v5, :cond_1d3

    goto :goto_1ea

    :cond_1d3
    if-eqz v3, :cond_1fb

    :try_start_1d5
    const-string v3, "Mozilla/5.0 (compatible; Bingbot/2.0; +http://www.bing.com/bingbot.htm)"

    .line 194
    invoke-virtual {v15, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "https://www.douyin.com/"

    .line 196
    invoke-virtual {v15, v6, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "application/json, text/plain, */*"

    .line 197
    invoke-virtual {v15, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "x-tt-argus"

    .line 198
    invoke-virtual {v15, v2, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e9
    .catch Ljava/lang/Exception; {:try_start_1d5 .. :try_end_1e9} :catch_1aa
    .catchall {:try_start_1d5 .. :try_end_1e9} :catchall_389

    goto :goto_1fb

    :cond_1ea
    :goto_1ea
    :try_start_1ea
    const-string v3, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 183
    invoke-virtual {v15, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "application/json, text/plain, text/html, */*"

    .line 186
    invoke-virtual {v15, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1f4
    .catch Ljava/lang/Exception; {:try_start_1ea .. :try_end_1f4} :catch_385
    .catchall {:try_start_1ea .. :try_end_1f4} :catchall_389

    if-eqz v11, :cond_1fb

    :try_start_1f6
    const-string v2, "https://www.bilibili.com/"

    .line 188
    invoke-virtual {v15, v6, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v15}, Lcom/deepseek/chat/SecGuard;->attachBiliCookie(Ljava/net/HttpURLConnection;)V
    :try_end_1fb
    .catch Ljava/lang/Exception; {:try_start_1f6 .. :try_end_1fb} :catch_1aa
    .catchall {:try_start_1f6 .. :try_end_1fb} :catchall_389

    .line 201
    :cond_1fb
    :goto_1fb
    :try_start_1fb
    array-length v2, v12
    :try_end_1fc
    .catch Ljava/lang/Exception; {:try_start_1fb .. :try_end_1fc} :catch_385
    .catchall {:try_start_1fb .. :try_end_1fc} :catchall_389

    if-lez v2, :cond_225

    :try_start_1fe
    const-string v2, "GET"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_225

    const/4 v2, 0x1

    .line 202
    invoke-virtual {v15, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 203
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_1fe .. :try_end_20e} :catch_1aa
    .catchall {:try_start_1fe .. :try_end_20e} :catchall_389

    .line 204
    :try_start_20e
    invoke-virtual {v3, v12}, Ljava/io/OutputStream;->write([B)V
    :try_end_211
    .catchall {:try_start_20e .. :try_end_211} :catchall_217

    if-eqz v3, :cond_226

    .line 205
    :try_start_213
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_216
    .catch Ljava/lang/Exception; {:try_start_213 .. :try_end_216} :catch_1aa
    .catchall {:try_start_213 .. :try_end_216} :catchall_389

    goto :goto_226

    :catchall_217
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_224

    .line 203
    :try_start_21b
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_21e
    .catchall {:try_start_21b .. :try_end_21e} :catchall_21f

    goto :goto_224

    :catchall_21f
    move-exception v0

    move-object v3, v0

    :try_start_221
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_224
    :goto_224
    throw v2
    :try_end_225
    .catch Ljava/lang/Exception; {:try_start_221 .. :try_end_225} :catch_1aa
    .catchall {:try_start_221 .. :try_end_225} :catchall_389

    :cond_225
    const/4 v2, 0x1

    .line 208
    :cond_226
    :goto_226
    :try_start_226
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-static {v15}, Lcom/deepseek/chat/SecGuard;->captureBiliCookie(Ljava/net/HttpURLConnection;)V

    const-string v4, "resolve"

    .line 212
    invoke-static {v7, v4}, Lcom/deepseek/chat/LocalProxy;->parseParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_234
    .catch Ljava/lang/Exception; {:try_start_226 .. :try_end_234} :catch_385
    .catchall {:try_start_226 .. :try_end_234} :catchall_389

    const/16 v5, 0x1000

    const/4 v6, -0x1

    const/16 v7, 0xc8

    if-eqz v4, :cond_2e0

    .line 213
    :try_start_23b
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    if-nez v0, :cond_244

    move-object/from16 v4, v17

    goto :goto_24c

    :cond_244
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 214
    :goto_24c
    invoke-static {v4}, Lcom/deepseek/chat/LocalProxy;->matchBvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {v4}, Lcom/deepseek/chat/LocalProxy;->matchAwemeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v0, :cond_29c

    if-nez v8, :cond_29c

    if-lt v3, v7, :cond_263

    const/16 v9, 0x190

    if-ge v3, v9, :cond_263

    .line 221
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_267

    :cond_263
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    :goto_267
    if-eqz v3, :cond_29c

    .line 223
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-array v11, v5, [B
    :try_end_270
    .catch Ljava/lang/Exception; {:try_start_23b .. :try_end_270} :catch_1aa
    .catchall {:try_start_23b .. :try_end_270} :catchall_389

    const/4 v12, 0x0

    :goto_271
    const/high16 v13, 0x20000

    if-ge v12, v13, :cond_286

    sub-int/2addr v13, v12

    .line 229
    :try_start_276
    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v3, v11, v14, v13}, Ljava/io/InputStream;->read([BII)I

    move-result v13

    if-eq v13, v6, :cond_286

    .line 230
    invoke-virtual {v9, v11, v14, v13}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_284
    .catch Ljava/lang/Exception; {:try_start_276 .. :try_end_284} :catch_286
    .catchall {:try_start_276 .. :try_end_284} :catchall_389

    add-int/2addr v12, v13

    goto :goto_271

    .line 235
    :catch_286
    :cond_286
    :try_start_286
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v0, :cond_296

    .line 236
    invoke-static {v3}, Lcom/deepseek/chat/LocalProxy;->matchBvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_296
    if-nez v8, :cond_29c

    .line 237
    invoke-static {v3}, Lcom/deepseek/chat/LocalProxy;->matchAwemeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 240
    :cond_29c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"finalUrl\":\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4}, Lcom/deepseek/chat/LocalProxy;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\",\"bvid\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_2b8

    move-object v0, v10

    .line 241
    :cond_2b8
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\",\"awemeId\":\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v8, :cond_2c5

    goto :goto_2c6

    :cond_2c5
    move-object v10, v8

    .line 242
    :goto_2c6
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\"}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2d4
    .catch Ljava/lang/Exception; {:try_start_286 .. :try_end_2d4} :catch_1aa
    .catchall {:try_start_286 .. :try_end_2d4} :catchall_389

    .line 244
    :try_start_2d4
    invoke-static {v1, v7, v0}, Lcom/deepseek/chat/LocalProxy;->writeJson(Ljava/net/Socket;ILjava/lang/String;)V
    :try_end_2d7
    .catch Ljava/lang/Exception; {:try_start_2d4 .. :try_end_2d7} :catch_355
    .catchall {:try_start_2d4 .. :try_end_2d7} :catchall_389

    if-eqz v15, :cond_2dc

    .line 299
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 301
    :cond_2dc
    :try_start_2dc
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_2df
    .catch Ljava/lang/Exception; {:try_start_2dc .. :try_end_2df} :catch_2df

    :catch_2df
    return-void

    .line 248
    :cond_2e0
    :try_start_2e0
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4
    :try_end_2e4
    .catch Ljava/lang/Exception; {:try_start_2e0 .. :try_end_2e4} :catch_385
    .catchall {:try_start_2e0 .. :try_end_2e4} :catchall_389

    if-eqz v4, :cond_2ee

    .line 249
    :try_start_2e6
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2ed

    goto :goto_2ee

    :cond_2ed
    move-object v13, v4

    :cond_2ee
    :goto_2ee
    if-lt v3, v7, :cond_2f9

    const/16 v4, 0x190

    if-ge v3, v4, :cond_2f9

    .line 252
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_2f8
    .catch Ljava/lang/Exception; {:try_start_2e6 .. :try_end_2f8} :catch_1aa
    .catchall {:try_start_2e6 .. :try_end_2f8} :catchall_389

    goto :goto_2fd

    :cond_2f9
    :try_start_2f9
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    .line 257
    :goto_2fd
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "event-stream"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_309
    .catch Ljava/lang/Exception; {:try_start_2f9 .. :try_end_309} :catch_385
    .catchall {:try_start_2f9 .. :try_end_309} :catchall_389

    if-eqz v7, :cond_358

    .line 259
    :try_start_30b
    invoke-static {v1, v3, v13}, Lcom/deepseek/chat/LocalProxy;->writeHeadChunked(Ljava/net/Socket;ILjava/lang/String;)V
    :try_end_30e
    .catch Ljava/lang/Exception; {:try_start_30b .. :try_end_30e} :catch_1aa
    .catchall {:try_start_30b .. :try_end_30e} :catchall_389

    .line 261
    :try_start_30e
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    if-eqz v4, :cond_346

    new-array v5, v5, [B

    .line 265
    :goto_316
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-eq v7, v6, :cond_343

    .line 266
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/io/OutputStream;->write([B)V

    .line 267
    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/io/OutputStream;->write([B)V

    const/4 v8, 0x0

    .line 268
    invoke-virtual {v3, v5, v8, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 269
    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/io/OutputStream;->write([B)V

    .line 270
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    goto :goto_316

    .line 272
    :cond_343
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_346
    const-string v0, "0\r\n\r\n"

    .line 274
    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write([B)V

    .line 275
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_354
    .catch Ljava/lang/Exception; {:try_start_30e .. :try_end_354} :catch_355
    .catchall {:try_start_30e .. :try_end_354} :catchall_389

    goto :goto_37c

    :catch_355
    move-exception v0

    move v5, v2

    goto :goto_38e

    .line 278
    :cond_358
    :try_start_358
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    if-eqz v4, :cond_375

    const/16 v5, 0x2000

    new-array v5, v5, [B

    .line 282
    :goto_363
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7
    :try_end_367
    .catch Ljava/lang/Exception; {:try_start_358 .. :try_end_367} :catch_385
    .catchall {:try_start_358 .. :try_end_367} :catchall_389

    if-eq v7, v6, :cond_36e

    const/4 v8, 0x0

    :try_start_36a
    invoke-virtual {v0, v5, v8, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_363

    :cond_36e
    const/4 v8, 0x0

    .line 283
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_372
    .catch Ljava/lang/Exception; {:try_start_36a .. :try_end_372} :catch_373
    .catchall {:try_start_36a .. :try_end_372} :catchall_389

    goto :goto_375

    :catch_373
    move-exception v0

    goto :goto_387

    .line 286
    :cond_375
    :goto_375
    :try_start_375
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v1, v3, v13, v0}, Lcom/deepseek/chat/LocalProxy;->writeBody(Ljava/net/Socket;ILjava/lang/String;[B)V
    :try_end_37c
    .catch Ljava/lang/Exception; {:try_start_375 .. :try_end_37c} :catch_355
    .catchall {:try_start_375 .. :try_end_37c} :catchall_389

    :goto_37c
    if-eqz v15, :cond_381

    .line 299
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 301
    :cond_381
    :goto_381
    :try_start_381
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_384
    .catch Ljava/lang/Exception; {:try_start_381 .. :try_end_384} :catch_3ce

    goto :goto_3ce

    :catch_385
    move-exception v0

    const/4 v8, 0x0

    :goto_387
    move v5, v8

    goto :goto_38e

    :catchall_389
    move-exception v0

    move-object v4, v15

    goto :goto_3d0

    :catch_38c
    move-exception v0

    move v8, v5

    :goto_38e
    move-object v4, v15

    goto :goto_3a1

    :cond_390
    :goto_390
    move v8, v5

    .line 94
    :try_start_391
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_394
    .catch Ljava/lang/Exception; {:try_start_391 .. :try_end_394} :catch_398
    .catchall {:try_start_391 .. :try_end_394} :catchall_39b

    .line 301
    :try_start_394
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_397
    .catch Ljava/lang/Exception; {:try_start_394 .. :try_end_397} :catch_397

    :catch_397
    return-void

    :catch_398
    move-exception v0

    move v5, v8

    goto :goto_3a0

    :catchall_39b
    move-exception v0

    const/4 v4, 0x0

    goto :goto_3d0

    :catch_39e
    move-exception v0

    move v8, v5

    :goto_3a0
    const/4 v4, 0x0

    :goto_3a1
    :try_start_3a1
    const-string v2, "DeepSeekChat"

    .line 289
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4ee3\u7406\u8bf7\u6c42\u5931\u8d25: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3bd
    .catchall {:try_start_3a1 .. :try_end_3bd} :catchall_3cf

    if-nez v5, :cond_3c8

    .line 294
    :try_start_3bf
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x1f6

    invoke-static {v1, v2, v0}, Lcom/deepseek/chat/LocalProxy;->writeError(Ljava/net/Socket;ILjava/lang/String;)V
    :try_end_3c8
    .catch Ljava/lang/Exception; {:try_start_3bf .. :try_end_3c8} :catch_3c8
    .catchall {:try_start_3bf .. :try_end_3c8} :catchall_3cf

    :catch_3c8
    :cond_3c8
    if-eqz v4, :cond_381

    .line 299
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_381

    :catch_3ce
    :goto_3ce
    return-void

    :catchall_3cf
    move-exception v0

    :goto_3d0
    if-eqz v4, :cond_3d5

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 301
    :cond_3d5
    :try_start_3d5
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_3d8
    .catch Ljava/lang/Exception; {:try_start_3d5 .. :try_end_3d8} :catch_3d8

    .line 304
    :catch_3d8
    throw v0
.end method

.method private static isHopByHop(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "Host"

    .line 357
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Connection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Content-Length"

    .line 358
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Transfer-Encoding"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Accept-Encoding"

    .line 359
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Origin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Referer"

    .line 360
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Upgrade"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_41

    goto :goto_43

    :cond_41
    const/4 p0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 p0, 0x1

    :goto_44
    return p0
.end method

.method private synthetic lambda$acceptLoop$0(Ljava/net/Socket;)V
    .registers 2

    .line 76
    invoke-direct {p0, p1}, Lcom/deepseek/chat/LocalProxy;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic lambda$handle$1(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 114
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static matchAwemeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 349
    :cond_4
    sget-object v1, Lcom/deepseek/chat/LocalProxy;->AWEME_PATTERNS:[Ljava/util/regex/Pattern;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v2, :cond_1f

    aget-object v4, v1, v3

    .line 350
    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 351
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_1c

    const/4 p0, 0x1

    invoke-virtual {v4, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1f
    return-object v0
.end method

.method private static matchBvid(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 342
    :cond_4
    sget-object v1, Lcom/deepseek/chat/LocalProxy;->BV_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 343
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    :cond_14
    return-object v0
.end method

.method private static parseParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/16 v0, 0x3f

    .line 327
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_a

    return-object v1

    :cond_a
    add-int/lit8 v0, v0, 0x1

    .line 329
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    .line 331
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_2b
    if-ge v2, v0, :cond_41

    aget-object v3, p0, v2

    .line 332
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 333
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_41
    return-object v1
.end method

.method private static parseTarget(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "http"

    const/16 v1, 0x3f

    .line 308
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_c

    return-object v2

    :cond_c
    add-int/lit8 v1, v1, 0x1

    .line 310
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "&"

    .line 311
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v1, :cond_4c

    aget-object v4, p0, v3

    const-string v5, "u="

    .line 312
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_49

    const/4 p0, 0x2

    .line 314
    :try_start_27
    invoke-virtual {v4, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 315
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_39} :catch_3d

    if-eqz p0, :cond_3c

    move-object v2, v1

    :cond_3c
    return-object v2

    .line 317
    :catch_3d
    invoke-virtual {v4, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 318
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_48

    move-object v2, p0

    :cond_48
    return-object v2

    :cond_49
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_4c
    return-object v2
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 366
    :cond_5
    :goto_5
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_19

    const/16 v3, 0xa

    if-ne v1, v3, :cond_11

    goto :goto_19

    :cond_11
    const/16 v2, 0xd

    if-eq v1, v2, :cond_5

    .line 368
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_5

    :cond_19
    :goto_19
    if-ne v1, v2, :cond_23

    .line 370
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-nez p0, :cond_23

    const/4 p0, 0x0

    return-object p0

    .line 371
    :cond_23
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static reason(I)Ljava/lang/String;
    .registers 4

    const-string v0, "OK"

    const/16 v1, 0xc8

    if-eq p0, v1, :cond_41

    const/16 v2, 0xcc

    if-eq p0, v2, :cond_3e

    const/16 v2, 0x194

    if-eq p0, v2, :cond_3b

    const/16 v2, 0x1ad

    if-eq p0, v2, :cond_38

    const/16 v2, 0x1f4

    if-eq p0, v2, :cond_35

    const/16 v2, 0x1f6

    if-eq p0, v2, :cond_32

    const/16 v2, 0x190

    if-eq p0, v2, :cond_2f

    const/16 v2, 0x191

    if-eq p0, v2, :cond_2c

    if-lt p0, v1, :cond_29

    const/16 v1, 0x12c

    if-ge p0, v1, :cond_29

    goto :goto_2b

    :cond_29
    const-string v0, "Error"

    :goto_2b
    return-object v0

    :cond_2c
    const-string p0, "Unauthorized"

    return-object p0

    :cond_2f
    const-string p0, "Bad Request"

    return-object p0

    :cond_32
    const-string p0, "Bad Gateway"

    return-object p0

    :cond_35
    const-string p0, "Internal Server Error"

    return-object p0

    :cond_38
    const-string p0, "Too Many Requests"

    return-object p0

    :cond_3b
    const-string p0, "Not Found"

    return-object p0

    :cond_3e
    const-string p0, "No Content"

    return-object p0

    :cond_41
    return-object v0
.end method

.method private static writeBody(Ljava/net/Socket;ILjava/lang/String;[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    .line 401
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/deepseek/chat/LocalProxy;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    invoke-static {v0}, Lcom/deepseek/chat/LocalProxy;->appendCors(Ljava/lang/StringBuilder;)V

    const-string p1, "Content-Type: "

    .line 403
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Content-Length: "

    .line 404
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Connection: close\r\n\r\n"

    .line 405
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    .line 407
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 408
    invoke-virtual {p0, p3}, Ljava/io/OutputStream;->write([B)V

    .line 409
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method private static writeError(Ljava/net/Socket;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"error\":{\"message\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/deepseek/chat/LocalProxy;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\"}}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 431
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    .line 433
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/deepseek/chat/LocalProxy;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 434
    invoke-static {v0}, Lcom/deepseek/chat/LocalProxy;->appendCors(Ljava/lang/StringBuilder;)V

    const-string p1, "Content-Type: application/json\r\n"

    .line 435
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Content-Length: "

    .line 436
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v2, p2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Connection: close\r\n\r\n"

    .line 437
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    .line 439
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 440
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 441
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method private static writeHead(Ljava/net/Socket;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    .line 376
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/deepseek/chat/LocalProxy;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    invoke-static {v0}, Lcom/deepseek/chat/LocalProxy;->appendCors(Ljava/lang/StringBuilder;)V

    const-string p1, "Content-Type: "

    .line 378
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Content-Length: 0\r\n"

    .line 379
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Connection: close\r\n\r\n"

    .line 380
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method private static writeHeadChunked(Ljava/net/Socket;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    .line 414
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/deepseek/chat/LocalProxy;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    invoke-static {v0}, Lcom/deepseek/chat/LocalProxy;->appendCors(Ljava/lang/StringBuilder;)V

    const-string p1, "Content-Type: "

    .line 416
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Transfer-Encoding: chunked\r\n"

    .line 417
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Connection: close\r\n\r\n"

    .line 418
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method private static writeJson(Ljava/net/Socket;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    .line 387
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/deepseek/chat/LocalProxy;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    invoke-static {v0}, Lcom/deepseek/chat/LocalProxy;->appendCors(Ljava/lang/StringBuilder;)V

    const-string p1, "Content-Type: application/json; charset=utf-8\r\n"

    .line 389
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Content-Length: "

    .line 390
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v2, p2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Connection: close\r\n\r\n"

    .line 391
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    .line 393
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 394
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 395
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method


# virtual methods
.method public start()V
    .registers 7

    const-string v0, "DeepSeekChat"

    .line 52
    :try_start_2
    new-instance v1, Ljava/net/ServerSocket;

    invoke-direct {v1}, Ljava/net/ServerSocket;-><init>()V

    iput-object v1, p0, Lcom/deepseek/chat/LocalProxy;->serverSocket:Ljava/net/ServerSocket;

    const/4 v2, 0x1

    .line 53
    invoke-virtual {v1, v2}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 54
    iget-object v1, p0, Lcom/deepseek/chat/LocalProxy;->serverSocket:Ljava/net/ServerSocket;

    new-instance v3, Ljava/net/InetSocketAddress;

    const-string v4, "127.0.0.1"

    const/16 v5, 0x22c3

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    .line 55
    iput-boolean v2, p0, Lcom/deepseek/chat/LocalProxy;->running:Z

    const-string v1, "\u672c\u5730\u4ee3\u7406\u5df2\u542f\u52a8 127.0.0.1:8899"

    .line 56
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v1, p0, Lcom/deepseek/chat/LocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda2;-><init>(Lcom/deepseek/chat/LocalProxy;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2d

    goto :goto_44

    :catch_2d
    move-exception v1

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u672c\u5730\u4ee3\u7406\u542f\u52a8\u5931\u8d25: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_44
    return-void
.end method

.method public stop()V
    .registers 2

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/deepseek/chat/LocalProxy;->running:Z

    .line 66
    :try_start_3
    iget-object v0, p0, Lcom/deepseek/chat/LocalProxy;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_a} :catch_a

    .line 69
    :catch_a
    :cond_a
    iget-object v0, p0, Lcom/deepseek/chat/LocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method
