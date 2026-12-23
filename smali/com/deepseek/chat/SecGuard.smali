.class public final Lcom/deepseek/chat/SecGuard;
.super Ljava/lang/Object;
.source "SecGuard.java"


# static fields
.field private static final KEY_ALIAS:Ljava/lang/String; = "dfy_vault_aes_v1"

.field private static final KS_PROVIDER:Ljava/lang/String; = "AndroidKeyStore"

.field private static final PREF:Ljava/lang/String; = "dfy_vault"

.field private static final PREFIX:Ljava/lang/String; = "v1:"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 62
    :try_start_3
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 63
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 64
    const-string v3, "dfy_vault_aes_v1"

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v1

    .line 65
    instance-of v2, v1, Ljava/security/KeyStore$SecretKeyEntry;

    if-eqz v2, :cond_1f

    .line 66
    check-cast v1, Ljava/security/KeyStore$SecretKeyEntry;

    invoke-virtual {v1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_56

    monitor-exit v0

    return-object v1

    .line 68
    :cond_1f
    :try_start_1f
    const-string v1, "AES"

    const-string v2, "AndroidKeyStore"

    invoke-static {v1, v2}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v1

    .line 69
    new-instance v2, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v3, "dfy_vault_aes_v1"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v3, "GCM"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 72
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    const-string v3, "NoPadding"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 73
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 74
    const/16 v3, 0x100

    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 75
    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    .line 69
    invoke-virtual {v1, v2}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 76
    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v1
    :try_end_54
    .catchall {:try_start_1f .. :try_end_54} :catchall_56

    monitor-exit v0

    return-object v1

    .line 61
    :catchall_56
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getSecret(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 104
    const-string v0, "v1:"

    const-string v1, ""

    if-eqz p0, :cond_6b

    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_6b

    .line 106
    :cond_f
    :try_start_f
    const-string v2, "dfy_vault"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 107
    const/4 v2, 0x0

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 108
    if-eqz p0, :cond_68

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_24

    goto :goto_68

    .line 109
    :cond_24
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 110
    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 111
    if-gtz p1, :cond_35

    return-object v1

    .line 112
    :cond_35
    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 113
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 114
    invoke-static {}, Lcom/deepseek/chat/SecGuard;->getOrCreateKey()Ljavax/crypto/SecretKey;

    move-result-object p1

    .line 115
    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 116
    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v5, 0x80

    invoke-direct {v4, v5, v0}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v3, v2, p1, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 117
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_67
    .catchall {:try_start_f .. :try_end_67} :catchall_69

    return-object p1

    .line 108
    :cond_68
    :goto_68
    return-object v1

    .line 118
    :catchall_69
    move-exception p0

    .line 119
    return-object v1

    .line 104
    :cond_6b
    :goto_6b
    return-object v1
.end method

.method public static isPublicUrl(Ljava/lang/String;)Z
    .registers 9

    .line 28
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 30
    :cond_4
    :try_start_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 31
    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p0

    .line 32
    const-string v2, "http"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "https"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v0

    .line 33
    :cond_1e
    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 34
    if-eqz p0, :cond_c3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2c

    goto/16 :goto_c3

    .line 35
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 36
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

    .line 37
    :cond_4a
    invoke-static {p0}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object p0

    .line 38
    if-eqz p0, :cond_c1

    array-length v1, p0

    if-nez v1, :cond_55

    goto/16 :goto_c1

    .line 39
    :cond_55
    array-length v1, p0

    move v2, v0

    :goto_57
    const/4 v3, 0x1

    if-ge v2, v1, :cond_c0

    aget-object v4, p0, v2

    .line 40
    invoke-virtual {v4}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    .line 41
    invoke-virtual {v4}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v5

    if-nez v5, :cond_bf

    invoke-virtual {v4}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v5

    if-eqz v5, :cond_7b

    goto :goto_bf

    .line 44
    :cond_7b
    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    .line 45
    const/16 v5, 0xfe

    if-eqz v4, :cond_aa

    array-length v6, v4

    const/4 v7, 0x4

    if-ne v6, v7, :cond_aa

    .line 46
    aget-byte v6, v4, v0

    and-int/lit16 v6, v6, 0xff

    aget-byte v3, v4, v3

    and-int/lit16 v3, v3, 0xff

    .line 47
    const/16 v4, 0x64

    if-ne v6, v4, :cond_9c

    const/16 v4, 0x40

    if-lt v3, v4, :cond_9c

    const/16 v4, 0x7f

    if-gt v3, v4, :cond_9c

    return v0

    .line 48
    :cond_9c
    const/16 v4, 0xa9

    if-ne v6, v4, :cond_a3

    if-ne v3, v5, :cond_a3

    return v0

    .line 49
    :cond_a3
    if-eqz v6, :cond_a9

    const/16 v3, 0xe0

    if-lt v6, v3, :cond_bb

    :cond_a9
    return v0

    .line 50
    :cond_aa
    if-eqz v4, :cond_bb

    array-length v3, v4

    const/16 v6, 0x10

    if-ne v3, v6, :cond_bb

    .line 51
    aget-byte v3, v4, v0
    :try_end_b3
    .catchall {:try_start_4 .. :try_end_b3} :catchall_c4

    and-int/lit16 v3, v3, 0xff

    .line 52
    and-int/2addr v3, v5

    const/16 v4, 0xfc

    if-ne v3, v4, :cond_bc

    return v0

    .line 50
    :cond_bb
    nop

    .line 39
    :cond_bc
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .line 42
    :cond_bf
    :goto_bf
    return v0

    .line 55
    :cond_c0
    return v3

    .line 38
    :cond_c1
    :goto_c1
    return v0

    .line 36
    :cond_c2
    :goto_c2
    return v0

    .line 34
    :cond_c3
    :goto_c3
    return v0

    .line 56
    :catchall_c4
    move-exception p0

    .line 57
    return v0
.end method

.method public static putSecret(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 80
    const/4 v0, 0x0

    if-eqz p0, :cond_78

    if-eqz p1, :cond_78

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_78

    .line 81
    :cond_c
    const-string v1, "dfy_vault"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 82
    const/4 v1, 0x1

    if-eqz p2, :cond_6c

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    goto :goto_6c

    .line 87
    :cond_1c
    :try_start_1c
    invoke-static {}, Lcom/deepseek/chat/SecGuard;->getOrCreateKey()Ljavax/crypto/SecretKey;

    move-result-object v2

    .line 88
    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 89
    invoke-virtual {v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 90
    invoke-virtual {v3}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    .line 91
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v3, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    .line 92
    nop

    .line 93
    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 95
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

    .line 96
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_69
    .catchall {:try_start_1c .. :try_end_69} :catchall_6a

    .line 97
    return v1

    .line 98
    :catchall_6a
    move-exception p0

    .line 99
    return v0

    .line 83
    :cond_6c
    :goto_6c
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 84
    return v1

    .line 80
    :cond_78
    :goto_78
    return v0
.end method
