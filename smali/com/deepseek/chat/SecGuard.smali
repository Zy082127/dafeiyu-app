.class public final Lcom/deepseek/chat/SecGuard;
.super Ljava/lang/Object;
.source "SecGuard.java"


# static fields
.field private static final KEY_ALIAS:Ljava/lang/String; = "dfy_vault_aes_v1"

.field private static final KS_PROVIDER:Ljava/lang/String; = "AndroidKeyStore"

.field private static final PREF:Ljava/lang/String; = "dfy_vault"

.field private static final PREFIX:Ljava/lang/String; = "v1:"

.field private static volatile appCtx:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachBiliCookie(Ljava/net/HttpURLConnection;)V
    .registers 5

    .line 38
    if-eqz p0, :cond_56

    sget-object v0, Lcom/deepseek/chat/SecGuard;->appCtx:Landroid/content/Context;

    if-nez v0, :cond_7

    goto :goto_56

    .line 40
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    .line 41
    if-nez v0, :cond_e

    return-void

    .line 42
    :cond_e
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 43
    if-nez v0, :cond_15

    return-void

    .line 44
    :cond_15
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 45
    const-string v1, "api.bilibili.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "www.bilibili.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    return-void

    .line 46
    :cond_2a
    sget-object v0, Lcom/deepseek/chat/SecGuard;->appCtx:Landroid/content/Context;

    const-string v1, "bili_sessdata"

    invoke-static {v0, v1}, Lcom/deepseek/chat/SecGuard;->getSecret(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_54

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_54

    .line 48
    const-string v1, "Cookie"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SESSDATA="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_7 .. :try_end_52} :catchall_53

    goto :goto_54

    .line 50
    :catchall_53
    move-exception p0

    :cond_54
    :goto_54
    nop

    .line 51
    return-void

    .line 38
    :cond_56
    :goto_56
    return-void
.end method

.method public static captureBiliCookie(Ljava/net/HttpURLConnection;)V
    .registers 9

    .line 54
    if-eqz p0, :cond_af

    sget-object v0, Lcom/deepseek/chat/SecGuard;->appCtx:Landroid/content/Context;

    if-nez v0, :cond_8

    goto/16 :goto_af

    .line 56
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    .line 57
    if-nez v0, :cond_f

    return-void

    .line 58
    :cond_f
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 59
    if-nez v0, :cond_16

    return-void

    .line 60
    :cond_16
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 61
    const-string v1, "passport.bilibili.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string v1, "passport.biligame.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    return-void

    .line 62
    :cond_2b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p0

    .line 63
    if-nez p0, :cond_32

    return-void

    .line 64
    :cond_32
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3a
    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ad

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 65
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 66
    if-eqz v1, :cond_3a

    const-string v2, "set-cookie"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_57

    goto :goto_3a

    .line 67
    :cond_57
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 68
    if-nez v0, :cond_60

    goto :goto_3a

    .line 69
    :cond_60
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ab

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 70
    if-nez v1, :cond_73

    goto :goto_64

    .line 71
    :cond_73
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 72
    const-string v5, "SESSDATA="

    const/4 v6, 0x0

    const/16 v7, 0x9

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v2, v1

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 73
    const/16 v2, 0x3b

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 74
    const/16 v3, 0x9

    if-lez v2, :cond_94

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_98

    :cond_94
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :goto_98
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_aa

    .line 76
    sget-object p0, Lcom/deepseek/chat/SecGuard;->appCtx:Landroid/content/Context;

    const-string v0, "bili_sessdata"

    invoke-static {p0, v0, v1}, Lcom/deepseek/chat/SecGuard;->putSecret(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_a9
    .catchall {:try_start_8 .. :try_end_a9} :catchall_ac

    .line 77
    return-void

    .line 80
    :cond_aa
    goto :goto_64

    .line 81
    :cond_ab
    goto :goto_3a

    .line 82
    :catchall_ac
    move-exception p0

    :cond_ad
    nop

    .line 83
    return-void

    .line 54
    :cond_af
    :goto_af
    return-void
.end method

.method private static declared-synchronized getOrCreateKey()Ljavax/crypto/SecretKey;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/deepseek/chat/SecGuard;

    monitor-enter v0

    .line 120
    :try_start_3
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 121
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 122
    const-string v3, "dfy_vault_aes_v1"

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v1

    .line 123
    instance-of v2, v1, Ljava/security/KeyStore$SecretKeyEntry;

    if-eqz v2, :cond_1f

    .line 124
    check-cast v1, Ljava/security/KeyStore$SecretKeyEntry;

    invoke-virtual {v1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_56

    monitor-exit v0

    return-object v1

    .line 126
    :cond_1f
    :try_start_1f
    const-string v1, "AES"

    const-string v2, "AndroidKeyStore"

    invoke-static {v1, v2}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v1

    .line 127
    new-instance v2, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v3, "dfy_vault_aes_v1"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v3, "GCM"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    const-string v3, "NoPadding"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 131
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 132
    const/16 v3, 0x100

    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 133
    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    .line 127
    invoke-virtual {v1, v2}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 134
    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v1
    :try_end_54
    .catchall {:try_start_1f .. :try_end_54} :catchall_56

    monitor-exit v0

    return-object v1

    .line 119
    :catchall_56
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getSecret(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 162
    const-string v0, "v1:"

    const-string v1, ""

    if-eqz p0, :cond_6b

    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_6b

    .line 164
    :cond_f
    :try_start_f
    const-string v2, "dfy_vault"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 165
    const/4 v2, 0x0

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 166
    if-eqz p0, :cond_68

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_24

    goto :goto_68

    .line 167
    :cond_24
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 168
    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 169
    if-gtz p1, :cond_35

    return-object v1

    .line 170
    :cond_35
    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 171
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 172
    invoke-static {}, Lcom/deepseek/chat/SecGuard;->getOrCreateKey()Ljavax/crypto/SecretKey;

    move-result-object p1

    .line 173
    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 174
    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v5, 0x80

    invoke-direct {v4, v5, v0}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v3, v2, p1, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 175
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_67
    .catchall {:try_start_f .. :try_end_67} :catchall_69

    return-object p1

    .line 166
    :cond_68
    :goto_68
    return-object v1

    .line 176
    :catchall_69
    move-exception p0

    .line 177
    return-object v1

    .line 162
    :cond_6b
    :goto_6b
    return-object v1
.end method

.method public static init(Landroid/content/Context;)V
    .registers 1

    .line 32
    if-eqz p0, :cond_8

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/deepseek/chat/SecGuard;->appCtx:Landroid/content/Context;

    .line 35
    :cond_8
    return-void
.end method

.method public static isPublicUrl(Ljava/lang/String;)Z
    .registers 9

    .line 86
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 88
    :cond_4
    :try_start_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p0

    .line 90
    const-string v2, "http"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "https"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v0

    .line 91
    :cond_1e
    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 92
    if-eqz p0, :cond_c3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2c

    goto/16 :goto_c3

    .line 93
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 94
    const-string v2, "localhost"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c2

    const-string v2, ".localhost"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c2

    const-string v2, "0.0.0.0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    goto/16 :goto_c2

    .line 95
    :cond_4a
    invoke-static {p0}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object p0

    .line 96
    if-eqz p0, :cond_c1

    array-length v1, p0

    if-nez v1, :cond_55

    goto/16 :goto_c1

    .line 97
    :cond_55
    array-length v1, p0

    move v2, v0

    :goto_57
    const/4 v3, 0x1

    if-ge v2, v1, :cond_c0

    aget-object v4, p0, v2

    .line 98
    invoke-virtual {v4}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    .line 99
    invoke-virtual {v4}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v5

    if-eqz v5, :cond_7b

    goto :goto_bf

    .line 102
    :cond_7b
    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    .line 103
    const/16 v5, 0xfe

    if-eqz v4, :cond_aa

    array-length v6, v4

    const/4 v7, 0x4

    if-ne v6, v7, :cond_aa

    .line 104
    aget-byte v6, v4, v0

    and-int/lit16 v6, v6, 0xff

    aget-byte v3, v4, v3

    and-int/lit16 v3, v3, 0xff

    .line 105
    const/16 v4, 0x64

    if-ne v6, v4, :cond_9c

    const/16 v4, 0x40

    if-lt v3, v4, :cond_9c

    const/16 v4, 0x7f

    if-gt v3, v4, :cond_9c

    return v0

    .line 106
    :cond_9c
    const/16 v4, 0xa9

    if-ne v6, v4, :cond_a3

    if-ne v3, v5, :cond_a3

    return v0

    .line 107
    :cond_a3
    if-eqz v6, :cond_a9

    const/16 v3, 0xe0

    if-lt v6, v3, :cond_bb

    :cond_a9
    return v0

    .line 108
    :cond_aa
    if-eqz v4, :cond_bb

    array-length v3, v4

    const/16 v6, 0x10

    if-ne v3, v6, :cond_bb

    .line 109
    aget-byte v3, v4, v0
    :try_end_b3
    .catchall {:try_start_4 .. :try_end_b3} :catchall_c4

    and-int/lit16 v3, v3, 0xff

    .line 110
    and-int/2addr v3, v5

    const/16 v4, 0xfc

    if-ne v3, v4, :cond_bc

    return v0

    .line 108
    :cond_bb
    nop

    .line 97
    :cond_bc
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .line 100
    :cond_bf
    :goto_bf
    return v0

    .line 113
    :cond_c0
    return v3

    .line 96
    :cond_c1
    :goto_c1
    return v0

    .line 94
    :cond_c2
    :goto_c2
    return v0

    .line 92
    :cond_c3
    :goto_c3
    return v0

    .line 114
    :catchall_c4
    move-exception p0

    .line 115
    return v0
.end method

.method public static putSecret(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 138
    const/4 v0, 0x0

    if-eqz p0, :cond_78

    if-eqz p1, :cond_78

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_78

    .line 139
    :cond_c
    const-string v1, "dfy_vault"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 140
    const/4 v1, 0x1

    if-eqz p2, :cond_6c

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    goto :goto_6c

    .line 145
    :cond_1c
    :try_start_1c
    invoke-static {}, Lcom/deepseek/chat/SecGuard;->getOrCreateKey()Ljavax/crypto/SecretKey;

    move-result-object v2

    .line 146
    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 147
    invoke-virtual {v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 148
    invoke-virtual {v3}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    .line 149
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v3, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    .line 150
    nop

    .line 151
    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-static {p2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v1:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 154
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_69
    .catchall {:try_start_1c .. :try_end_69} :catchall_6a

    .line 155
    return v1

    .line 156
    :catchall_6a
    move-exception p0

    .line 157
    return v0

    .line 141
    :cond_6c
    :goto_6c
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 142
    return v1

    .line 138
    :cond_78
    :goto_78
    return v0
.end method
