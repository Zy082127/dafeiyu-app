.class final Lcom/deepseek/chat/GifExporter$GifWriter;
.super Ljava/lang/Object;
.source "GifExporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/deepseek/chat/GifExporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GifWriter"
.end annotation


# instance fields
.field private final h:I

.field private final out:Ljava/io/OutputStream;

.field private final w:I


# direct methods
.method constructor <init>(Ljava/io/OutputStream;II)V
    .registers 4

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    iput-object p1, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    iput p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->w:I

    iput p3, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->h:I

    .line 201
    return-void
.end method

.method private lzwEncode([B)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x138b

    new-array v3, v2, [I

    .line 249
    new-array v4, v2, [I

    .line 250
    const/4 v5, 0x0

    move v6, v5

    :goto_c
    const/4 v7, -0x1

    if-ge v6, v2, :cond_14

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    .line 252
    :cond_14
    nop

    .line 253
    const/16 v6, 0xff

    new-array v8, v6, [B

    .line 254
    nop

    .line 257
    move v12, v5

    const/16 v11, 0x9

    const/16 v13, 0x100

    .line 258
    :goto_1f
    const/16 v14, 0x8

    if-lt v11, v14, :cond_3e

    .line 259
    add-int/lit8 v14, v12, 0x1

    and-int/lit16 v15, v13, 0xff

    int-to-byte v15, v15

    aput-byte v15, v8, v12

    shr-int/lit8 v13, v13, 0x8

    add-int/lit8 v11, v11, -0x8

    .line 260
    if-ne v14, v6, :cond_3c

    iget-object v12, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v12, v6}, Ljava/io/OutputStream;->write(I)V

    iget-object v12, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v12, v8, v5, v6}, Ljava/io/OutputStream;->write([BII)V

    move v12, v5

    goto :goto_1f

    :cond_3c
    move v12, v14

    goto :goto_1f

    .line 263
    :cond_3e
    aget-byte v15, v1, v5

    and-int/2addr v15, v6

    .line 264
    const/16 v16, 0x200

    const/16 v17, 0x102

    const/16 v18, 0x1

    move/from16 v20, v16

    move/from16 v19, v17

    move/from16 v10, v18

    const/16 v9, 0x9

    :goto_4f
    array-length v5, v1

    if-ge v10, v5, :cond_113

    .line 265
    aget-byte v5, v1, v10

    and-int/2addr v5, v6

    .line 266
    shl-int/lit8 v21, v15, 0x8

    or-int v6, v21, v5

    .line 267
    shl-int/lit8 v21, v5, 0x4

    xor-int v14, v21, v15

    rem-int/2addr v14, v2

    .line 268
    if-gez v14, :cond_62

    add-int/lit16 v14, v14, 0x138b

    .line 269
    :cond_62
    nop

    .line 270
    :goto_63
    aget v2, v3, v14

    if-eq v2, v7, :cond_76

    .line 271
    aget v2, v3, v14

    if-ne v2, v6, :cond_70

    aget v15, v4, v14

    move/from16 v2, v18

    goto :goto_77

    .line 272
    :cond_70
    add-int/lit8 v14, v14, 0x1

    const/16 v2, 0x138b

    rem-int/2addr v14, v2

    goto :goto_63

    .line 270
    :cond_76
    const/4 v2, 0x0

    .line 274
    :goto_77
    if-eqz v2, :cond_7f

    const/16 v6, 0x100

    const/16 v14, 0x138b

    goto/16 :goto_109

    .line 277
    :cond_7f
    shl-int v2, v15, v11

    or-int/2addr v2, v13

    add-int/2addr v11, v9

    .line 278
    :goto_83
    const/16 v13, 0x8

    if-lt v11, v13, :cond_a5

    .line 279
    add-int/lit8 v13, v12, 0x1

    and-int/lit16 v15, v2, 0xff

    int-to-byte v15, v15

    aput-byte v15, v8, v12

    shr-int/lit8 v2, v2, 0x8

    add-int/lit8 v11, v11, -0x8

    .line 280
    const/16 v12, 0xff

    if-ne v13, v12, :cond_a3

    iget-object v13, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v13, v12}, Ljava/io/OutputStream;->write(I)V

    iget-object v13, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v15, 0x0

    invoke-virtual {v13, v8, v15, v12}, Ljava/io/OutputStream;->write([BII)V

    const/4 v12, 0x0

    goto :goto_83

    :cond_a3
    move v12, v13

    goto :goto_83

    .line 283
    :cond_a5
    const/16 v13, 0x1000

    move/from16 v15, v19

    if-ge v15, v13, :cond_cf

    .line 284
    aput v6, v3, v14

    .line 285
    add-int/lit8 v6, v15, 0x1

    aput v15, v4, v14

    .line 286
    move/from16 v13, v20

    if-le v6, v13, :cond_c6

    const/16 v14, 0xc

    if-ge v9, v14, :cond_c6

    add-int/lit8 v9, v9, 0x1

    shl-int/lit8 v13, v13, 0x1

    move/from16 v19, v6

    move/from16 v20, v13

    const/16 v6, 0x100

    const/16 v14, 0x138b

    goto :goto_107

    .line 297
    :cond_c6
    move/from16 v19, v6

    move/from16 v20, v13

    const/16 v6, 0x100

    const/16 v14, 0x138b

    goto :goto_107

    .line 289
    :cond_cf
    const/16 v6, 0x100

    shl-int v13, v6, v11

    or-int/2addr v2, v13

    add-int/2addr v11, v9

    .line 290
    :goto_d5
    const/16 v9, 0x8

    if-lt v11, v9, :cond_f7

    .line 291
    add-int/lit8 v9, v12, 0x1

    and-int/lit16 v13, v2, 0xff

    int-to-byte v13, v13

    aput-byte v13, v8, v12

    shr-int/lit8 v2, v2, 0x8

    add-int/lit8 v11, v11, -0x8

    .line 292
    const/16 v12, 0xff

    if-ne v9, v12, :cond_f5

    iget-object v9, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v9, v12}, Ljava/io/OutputStream;->write(I)V

    iget-object v9, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v13, 0x0

    invoke-virtual {v9, v8, v13, v12}, Ljava/io/OutputStream;->write([BII)V

    const/4 v12, 0x0

    goto :goto_d5

    :cond_f5
    move v12, v9

    goto :goto_d5

    .line 294
    :cond_f7
    const/4 v9, 0x0

    :goto_f8
    const/16 v14, 0x138b

    if-ge v9, v14, :cond_101

    aput v7, v3, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_f8

    .line 295
    :cond_101
    move/from16 v20, v16

    move/from16 v19, v17

    const/16 v9, 0x9

    .line 297
    :goto_107
    move v13, v2

    move v15, v5

    .line 264
    :goto_109
    add-int/lit8 v10, v10, 0x1

    move v2, v14

    const/4 v5, 0x0

    const/16 v6, 0xff

    const/16 v14, 0x8

    goto/16 :goto_4f

    .line 301
    :cond_113
    const/16 v1, 0x101

    filled-new-array {v15, v1}, [I

    move-result-object v1

    .line 302
    const/4 v15, 0x0

    :goto_11a
    const/4 v2, 0x2

    if-ge v15, v2, :cond_148

    aget v2, v1, v15

    .line 303
    shl-int/2addr v2, v11

    or-int/2addr v2, v13

    add-int/2addr v11, v9

    move v13, v2

    .line 304
    :goto_123
    const/16 v2, 0x8

    if-lt v11, v2, :cond_145

    .line 305
    add-int/lit8 v3, v12, 0x1

    and-int/lit16 v4, v13, 0xff

    int-to-byte v4, v4

    aput-byte v4, v8, v12

    shr-int/lit8 v13, v13, 0x8

    add-int/lit8 v11, v11, -0x8

    .line 306
    const/16 v4, 0xff

    if-ne v3, v4, :cond_143

    iget-object v3, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write(I)V

    iget-object v3, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v5, 0x0

    invoke-virtual {v3, v8, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    const/4 v12, 0x0

    goto :goto_123

    :cond_143
    move v12, v3

    goto :goto_123

    .line 302
    :cond_145
    add-int/lit8 v15, v15, 0x1

    goto :goto_11a

    .line 309
    :cond_148
    if-lez v11, :cond_153

    .line 310
    add-int/lit8 v1, v12, 0x1

    const/16 v2, 0xff

    and-int/2addr v2, v13

    int-to-byte v2, v2

    aput-byte v2, v8, v12

    move v12, v1

    .line 312
    :cond_153
    if-lez v12, :cond_160

    iget-object v1, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v12}, Ljava/io/OutputStream;->write(I)V

    iget-object v1, v0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v2, 0x0

    invoke-virtual {v1, v8, v2, v12}, Ljava/io/OutputStream;->write([BII)V

    .line 313
    :cond_160
    return-void
.end method

.method private u16(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 205
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 206
    return-void
.end method


# virtual methods
.method finish()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 317
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 318
    return-void
.end method

.method writeFrame([BI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0xf9

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 232
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 233
    invoke-direct {p0, p2}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    .line 234
    iget-object p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 235
    iget-object p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 237
    iget-object p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x2c

    invoke-virtual {p2, v1}, Ljava/io/OutputStream;->write(I)V

    .line 238
    invoke-direct {p0, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    invoke-direct {p0, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    iget p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->w:I

    invoke-direct {p0, p2}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    iget p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->h:I

    invoke-direct {p0, p2}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    .line 239
    iget-object p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 241
    iget-object p2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Ljava/io/OutputStream;->write(I)V

    .line 242
    invoke-direct {p0, p1}, Lcom/deepseek/chat/GifExporter$GifWriter;->lzwEncode([B)V

    .line 243
    iget-object p1, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 244
    return-void
.end method

.method writeHeader()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const-string v1, "GIF89a"

    const-string v2, "ASCII"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 210
    iget v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->w:I

    invoke-direct {p0, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    iget v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->h:I

    invoke-direct {p0, v0}, Lcom/deepseek/chat/GifExporter$GifWriter;->u16(I)V

    .line 211
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0xf7

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 212
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 213
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 215
    move v0, v1

    :goto_2a
    const/4 v2, 0x6

    if-ge v0, v2, :cond_51

    .line 216
    move v3, v1

    :goto_2e
    if-ge v3, v2, :cond_4e

    .line 217
    move v4, v1

    :goto_31
    if-ge v4, v2, :cond_4b

    .line 218
    iget-object v5, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    mul-int/lit8 v6, v0, 0x33

    invoke-virtual {v5, v6}, Ljava/io/OutputStream;->write(I)V

    iget-object v5, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    mul-int/lit8 v6, v3, 0x33

    invoke-virtual {v5, v6}, Ljava/io/OutputStream;->write(I)V

    iget-object v5, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    mul-int/lit8 v6, v4, 0x33

    invoke-virtual {v5, v6}, Ljava/io/OutputStream;->write(I)V

    .line 217
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 216
    :cond_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    .line 215
    :cond_4e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 221
    :cond_51
    nop

    :goto_52
    const/16 v0, 0x28

    if-ge v1, v0, :cond_6c

    .line 222
    mul-int/lit16 v0, v1, 0xff

    div-int/lit8 v0, v0, 0x27

    .line 223
    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 221
    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    .line 226
    :cond_6c
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$GifWriter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x13

    new-array v1, v1, [B

    fill-array-data v1, :array_7a

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 227
    return-void

    nop

    :array_7a
    .array-data 1
        0x21t
        -0x1t
        0xbt
        0x4et
        0x45t
        0x54t
        0x53t
        0x43t
        0x41t
        0x50t
        0x45t
        0x32t
        0x2et
        0x30t
        0x3t
        0x1t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method
