.class Lorg/mozilla/javascript/TokenStream;
.super Ljava/lang/Object;
.source "TokenStream.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final BYTE_ORDER_MARK:C = '\ufeff'

.field private static final EOF_CHAR:I = -0x1

.field private static final NUMERIC_SEPARATOR:C = '_'

.field private static final REPORT_NUMBER_FORMAT_ERROR:I = -0x2


# instance fields
.field private allStrings:Lorg/mozilla/javascript/ObjToIntMap;

.field private bigInt:Ljava/math/BigInteger;

.field private commentCursor:I

.field private commentPrefix:Ljava/lang/String;

.field commentType:Lorg/mozilla/javascript/Token$CommentType;

.field cursor:I

.field private dirtyLine:Z

.field private hitEOF:Z

.field private isBinary:Z

.field private isHex:Z

.field private isOctal:Z

.field private isOldOctal:Z

.field private lineEndChar:I

.field private lineStart:I

.field lineno:I

.field private number:D

.field private parser:Lorg/mozilla/javascript/Parser;

.field private quoteChar:I

.field private rawString:Ljava/lang/StringBuilder;

.field regExpFlags:Ljava/lang/String;

.field private sourceBuffer:[C

.field sourceCursor:I

.field private sourceEnd:I

.field private sourceReader:Ljava/io/Reader;

.field private sourceString:Ljava/lang/String;

.field private string:Ljava/lang/String;

.field private stringBuffer:[C

.field private stringBufferTop:I

.field tokenBeg:I

.field tokenEnd:I

.field private final ungetBuffer:[I

.field private ungetCursor:I

.field private xmlIsAttribute:Z

.field private xmlIsTagContent:Z

.field private xmlOpenTagsCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 22
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V
    .locals 3
    .param p1, "parser"    # Lorg/mozilla/javascript/Parser;
    .param p2, "sourceReader"    # Ljava/io/Reader;
    .param p3, "sourceString"    # Ljava/lang/String;
    .param p4, "lineno"    # I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    .line 2398
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2409
    const/16 v1, 0x80

    new-array v1, v1, [C

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    .line 2411
    new-instance v1, Lorg/mozilla/javascript/ObjToIntMap;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->allStrings:Lorg/mozilla/javascript/ObjToIntMap;

    .line 2414
    const/4 v1, 0x3

    new-array v1, v1, [I

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    .line 2417
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2419
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 2420
    const/4 v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2451
    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    .line 2452
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 40
    iput-object p1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 41
    iput p4, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 42
    if-eqz p2, :cond_1

    .line 43
    if-eqz p3, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 44
    :cond_0
    iput-object p2, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    .line 45
    const/16 v0, 0x200

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    .line 46
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    goto :goto_0

    .line 48
    :cond_1
    if-nez p3, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 49
    :cond_2
    iput-object p3, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    .line 50
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 52
    :goto_0
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 53
    return-void
.end method

.method private addToString(I)V
    .locals 5
    .param p1, "c"    # I

    .line 2064
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2065
    .local v0, "N":I
    invoke-static {p1}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    .line 2066
    .local v1, "codePointLen":I
    add-int v2, v0, v1

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    array-length v3, v3

    if-lt v2, v3, :cond_0

    .line 2067
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [C

    .line 2068
    .local v2, "tmp":[C
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2069
    iput-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    .line 2071
    .end local v2    # "tmp":[C
    :cond_0
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 2072
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    int-to-char v3, p1

    aput-char v3, v2, v0

    goto :goto_0

    .line 2074
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    invoke-static {p1}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v3

    aput-char v3, v2, v0

    .line 2075
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    add-int/lit8 v3, v0, 0x1

    invoke-static {p1}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v4

    aput-char v4, v2, v3

    .line 2077
    :goto_0
    add-int v2, v0, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2078
    return-void
.end method

.method private canUngetChar()Z
    .locals 3

    .line 2081
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    sub-int/2addr v2, v1

    aget v0, v0, v2

    const/16 v2, 0xa

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private final charAt(I)I
    .locals 3
    .param p1, "index"    # I

    .line 2202
    const/4 v0, -0x1

    if-gez p1, :cond_0

    .line 2203
    return v0

    .line 2205
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 2206
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-lt p1, v1, :cond_1

    .line 2207
    return v0

    .line 2209
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    .line 2211
    :cond_2
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-lt p1, v1, :cond_4

    .line 2212
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2214
    .local v1, "oldSourceCursor":I
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->fillSourceBuffer()Z

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_3

    .line 2215
    return v0

    .line 2220
    :cond_3
    nop

    .line 2223
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    sub-int v0, v1, v0

    sub-int/2addr p1, v0

    goto :goto_0

    .line 2217
    :catch_0
    move-exception v2

    .line 2219
    .local v2, "ioe":Ljava/io/IOException;
    return v0

    .line 2225
    .end local v1    # "oldSourceCursor":I
    .end local v2    # "ioe":Ljava/io/IOException;
    :cond_4
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    aget-char v0, v0, p1

    return v0
.end method

.method private static convertLastCharToHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "str"    # Ljava/lang/String;

    .line 2378
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 2379
    .local v0, "lastIndex":I
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2380
    .local v1, "buf":Ljava/lang/StringBuilder;
    const-string v2, "\\u"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2381
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 2382
    .local v2, "hexCode":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_0

    .line 2383
    const/16 v4, 0x30

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2382
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2385
    .end local v3    # "i":I
    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2386
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private fillSourceBuffer()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2300
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2301
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v1, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 2302
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2303
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v4, v5

    invoke-static {v0, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2304
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 2305
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2306
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    goto :goto_0

    .line 2308
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    .line 2309
    .local v0, "tmp":[C
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2310
    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    .line 2313
    .end local v0    # "tmp":[C
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v4, v4

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    sub-int/2addr v4, v5

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/Reader;->read([CII)I

    move-result v0

    .line 2314
    .local v0, "n":I
    if-gez v0, :cond_3

    .line 2315
    return v2

    .line 2317
    :cond_3
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 2318
    const/4 v1, 0x1

    return v1
.end method

.method private getChar()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2108
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2112
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(ZZ)I
    .locals 6
    .param p1, "skipFormattingChars"    # Z
    .param p2, "ignoreLineEnd"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2116
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2117
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2118
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aget v0, v0, v2

    return v0

    .line 2123
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    const/4 v2, -0x1

    if-eqz v0, :cond_2

    .line 2124
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-ne v0, v3, :cond_1

    .line 2125
    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2126
    return v2

    .line 2128
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2129
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    invoke-virtual {v0, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    .line 2130
    .local v0, "c":I
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    goto :goto_1

    .line 2132
    .end local v0    # "c":I
    :cond_2
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-ne v0, v3, :cond_3

    .line 2133
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->fillSourceBuffer()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2134
    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2135
    return v2

    .line 2138
    :cond_3
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2139
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    aget-char v0, v0, v3

    .line 2142
    .restart local v0    # "c":I
    :goto_1
    const/16 v3, 0xd

    const/16 v4, 0xa

    if-nez p2, :cond_5

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ltz v5, :cond_5

    .line 2143
    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ne v5, v3, :cond_4

    if-ne v0, v4, :cond_4

    .line 2144
    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2145
    goto :goto_0

    .line 2147
    :cond_4
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2148
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 2149
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2152
    :cond_5
    const/16 v2, 0x7f

    if-gt v0, v2, :cond_7

    .line 2153
    if-eq v0, v4, :cond_6

    if-ne v0, v3, :cond_a

    .line 2154
    :cond_6
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2155
    const/16 v0, 0xa

    goto :goto_2

    .line 2158
    :cond_7
    const v2, 0xfeff

    if-ne v0, v2, :cond_8

    return v0

    .line 2159
    :cond_8
    if-eqz p1, :cond_9

    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isJSFormatChar(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 2160
    goto :goto_0

    .line 2162
    :cond_9
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 2163
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2164
    const/16 v0, 0xa

    .line 2167
    :cond_a
    :goto_2
    return v0
.end method

.method private getCharIgnoreLineEnd()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2172
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getCharIgnoreLineEnd(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2176
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getStringFromBuffer()Ljava/lang/String;
    .locals 4

    .line 2059
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2060
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private getTemplateLiteralChar()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1539
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    move-result v1

    .line 1541
    .local v1, "c":I
    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 1542
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    .line 1553
    :sswitch_0
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 1554
    .end local v1    # "c":I
    .local v0, "c":I
    move v1, v0

    goto :goto_0

    .line 1545
    .end local v0    # "c":I
    .restart local v1    # "c":I
    :sswitch_1
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 1547
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    .line 1561
    :cond_0
    :goto_0
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 1562
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 1563
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1566
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    int-to-char v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1567
    return v1

    :sswitch_data_0
    .sparse-switch
        0xd -> :sswitch_1
        0x2028 -> :sswitch_0
        0x2029 -> :sswitch_0
    .end sparse-switch
.end method

.method private static isAlpha(I)Z
    .locals 3
    .param p0, "c"    # I

    .line 1407
    const/16 v0, 0x5a

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt p0, v0, :cond_1

    .line 1408
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 1410
    :cond_1
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private static isDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1429
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isDigit(II)Z
    .locals 1
    .param p0, "base"    # I
    .param p1, "c"    # I

    .line 1414
    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const/16 v0, 0x10

    if-ne p0, v0, :cond_1

    .line 1415
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isHexDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const/16 v0, 0x8

    if-ne p0, v0, :cond_2

    .line 1416
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isOctalDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_4

    .line 1417
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isDualDigit(I)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    .line 1414
    :goto_0
    return v0
.end method

.method private static isDualDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1421
    const/16 v0, 0x30

    if-eq v0, p0, :cond_1

    const/16 v0, 0x31

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static isHexDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1433
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-gt v0, p0, :cond_1

    const/16 v0, 0x66

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x41

    if-gt v0, p0, :cond_3

    const/16 v0, 0x46

    if-gt p0, v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSFormatChar(I)Z
    .locals 2
    .param p0, "c"    # I

    .line 1450
    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    int-to-char v0, p0

    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSSpace(I)Z
    .locals 4
    .param p0, "c"    # I

    .line 1441
    const/16 v0, 0x7f

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, 0x1

    if-gt p0, v0, :cond_2

    .line 1442
    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    if-eq p0, v2, :cond_0

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    return v1

    .line 1444
    :cond_2
    const/16 v0, 0xa0

    if-eq p0, v0, :cond_3

    const v0, 0xfeff

    if-eq p0, v0, :cond_3

    int-to-char v0, p0

    .line 1446
    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    if-ne v0, v2, :cond_4

    :cond_3
    move v1, v3

    .line 1444
    :cond_4
    return v1
.end method

.method static isKeyword(Ljava/lang/String;IZ)Z
    .locals 1
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "version"    # I
    .param p2, "isStrict"    # Z

    .line 82
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/TokenStream;->stringToKeyword(Ljava/lang/String;IZ)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMarkingComment()Z
    .locals 2

    .line 2362
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isOctalDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1425
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x37

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isValidIdentifierName(Ljava/lang/String;)Z
    .locals 8
    .param p0, "str"    # Ljava/lang/String;

    .line 580
    const/4 v0, 0x0

    .line 581
    .local v0, "i":I
    invoke-virtual {p0}, Ljava/lang/String;->codePoints()Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget v5, v1, v4

    .line 582
    .local v5, "c":I
    add-int/lit8 v6, v0, 0x1

    .end local v0    # "i":I
    .local v6, "i":I
    const/16 v7, 0x24

    if-nez v0, :cond_0

    .line 583
    if-eq v5, v7, :cond_1

    const/16 v0, 0x5f

    if-eq v5, v0, :cond_1

    invoke-static {v5}, Ljava/lang/Character;->isUnicodeIdentifierStart(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 584
    return v3

    .line 587
    :cond_0
    if-eq v5, v7, :cond_1

    const/16 v0, 0x200c

    if-eq v5, v0, :cond_1

    const/16 v0, 0x200d

    if-eq v5, v0, :cond_1

    .line 590
    invoke-static {v5}, Ljava/lang/Character;->isUnicodeIdentifierPart(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 591
    return v3

    .line 581
    .end local v5    # "c":I
    :cond_1
    add-int/lit8 v4, v4, 0x1

    move v0, v6

    goto :goto_0

    .line 595
    .end local v6    # "i":I
    .restart local v0    # "i":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private markCommentStart()V
    .locals 1

    .line 2351
    const-string v0, ""

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->markCommentStart(Ljava/lang/String;)V

    .line 2352
    return-void
.end method

.method private markCommentStart(Ljava/lang/String;)V
    .locals 1
    .param p1, "prefix"    # Ljava/lang/String;

    .line 2355
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingComments()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    if-eqz v0, :cond_0

    .line 2356
    iput-object p1, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    .line 2357
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 2359
    :cond_0
    return-void
.end method

.method private matchChar(I)Z
    .locals 2
    .param p1, "test"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2092
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd()I

    move-result v0

    .line 2093
    .local v0, "c":I
    if-ne v0, p1, :cond_0

    .line 2094
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2095
    const/4 v1, 0x1

    return v1

    .line 2097
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 2098
    const/4 v1, 0x0

    return v1
.end method

.method private matchTemplateLiteralChar(I)Z
    .locals 2
    .param p1, "test"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1576
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 1577
    .local v0, "c":I
    if-ne v0, p1, :cond_0

    .line 1578
    const/4 v1, 0x1

    return v1

    .line 1580
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetTemplateLiteralChar(I)V

    .line 1581
    const/4 v1, 0x0

    return v1
.end method

.method private peekChar()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2102
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2103
    .local v0, "c":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 2104
    return v0
.end method

.method private peekTemplateLiteralChar()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1585
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 1586
    .local v0, "c":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetTemplateLiteralChar(I)V

    .line 1587
    return v0
.end method

.method private readCDATA()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1998
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 1999
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2000
    const/16 v1, 0x5d

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 2001
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2002
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2003
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 2004
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2005
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2006
    const/4 v1, 0x1

    return v1

    .line 2010
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2013
    .end local v0    # "c":I
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2014
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2015
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2016
    return v0
.end method

.method private readDigits(II)I
    .locals 3
    .param p1, "base"    # I
    .param p2, "c"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1366
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1367
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1369
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1370
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 1371
    return v0

    .line 1375
    :cond_0
    :goto_0
    const/16 v1, 0x5f

    if-ne p2, v1, :cond_4

    .line 1378
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1381
    const/16 v2, 0xa

    if-eq p2, v2, :cond_3

    if-ne p2, v0, :cond_1

    goto :goto_1

    .line 1385
    :cond_1
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1387
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1388
    return v1

    .line 1390
    :cond_2
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_0

    .line 1382
    :cond_3
    :goto_1
    const/4 v0, -0x2

    return v0

    .line 1391
    :cond_4
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1392
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1393
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1394
    if-ne p2, v0, :cond_0

    .line 1395
    return v0

    .line 1398
    :cond_5
    return p2

    .line 1402
    :cond_6
    return p2
.end method

.method private readEntity()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2021
    const/4 v0, 0x1

    .line 2022
    .local v0, "declTags":I
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .local v1, "c":I
    :goto_0
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 2023
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2024
    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 2029
    :pswitch_1
    add-int/lit8 v0, v0, -0x1

    .line 2030
    if-nez v0, :cond_0

    const/4 v2, 0x1

    return v2

    .line 2026
    :pswitch_2
    add-int/lit8 v0, v0, 0x1

    .line 2027
    nop

    .line 2022
    :cond_0
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    goto :goto_0

    .line 2035
    .end local v1    # "c":I
    :cond_1
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2036
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2037
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.XML.bad.form"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2038
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x3c
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private readPI()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2043
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 2044
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2045
    const/16 v1, 0x3f

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 2046
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2047
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2048
    const/4 v1, 0x1

    return v1

    .line 2043
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2052
    .end local v0    # "c":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2053
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2054
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2055
    return v0
.end method

.method private readQuotedString(I)Z
    .locals 3
    .param p1, "quote"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1962
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 1963
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1964
    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    return v1

    .line 1962
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 1967
    .end local v0    # "c":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1968
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1969
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1970
    return v0
.end method

.method private readXmlComment()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1975
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 1976
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1977
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 1978
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1979
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1980
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 1981
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1982
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1983
    const/4 v1, 0x1

    return v1

    .line 1987
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 1990
    .end local v0    # "c":I
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1991
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1992
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1993
    return v0
.end method

.method private skipLine()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2187
    nop

    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    move v1, v0

    .local v1, "c":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/16 v0, 0xa

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 2188
    :cond_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 2189
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2190
    return-void
.end method

.method private static stringToKeyword(Ljava/lang/String;IZ)I
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "version"    # I
    .param p2, "isStrict"    # Z

    .line 86
    const/16 v0, 0xc8

    if-ge p1, v0, :cond_0

    .line 87
    invoke-static {p0}, Lorg/mozilla/javascript/TokenStream;->stringToKeywordForJS(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 89
    :cond_0
    invoke-static {p0, p2}, Lorg/mozilla/javascript/TokenStream;->stringToKeywordForES(Ljava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method private static stringToKeywordForES(Ljava/lang/String;Z)I
    .locals 50
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "isStrict"    # Z

    .line 359
    move-object/from16 v0, p0

    const/16 v1, 0x7c

    .line 360
    .local v1, "Id_break":I
    const/16 v2, 0x77

    .line 361
    .local v2, "Id_case":I
    const/16 v3, 0x80

    .line 362
    .local v3, "Id_catch":I
    const/16 v4, 0x83

    .line 363
    .local v4, "Id_class":I
    const/16 v5, 0x9e

    .line 364
    .local v5, "Id_const":I
    const/16 v6, 0x7d

    .line 365
    .local v6, "Id_continue":I
    const/16 v7, 0xa4

    .line 366
    .local v7, "Id_debugger":I
    const/16 v8, 0x78

    .line 367
    .local v8, "Id_default":I
    const/16 v9, 0x1f

    .line 368
    .local v9, "Id_delete":I
    const/16 v10, 0x7a

    .line 369
    .local v10, "Id_do":I
    const/16 v11, 0x75

    .line 370
    .local v11, "Id_else":I
    const/16 v12, 0x83

    .line 371
    .local v12, "Id_export":I
    const/16 v13, 0x83

    .line 372
    .local v13, "Id_extends":I
    const/16 v14, 0x81

    .line 373
    .local v14, "Id_finally":I
    const/16 v15, 0x7b

    .line 374
    .local v15, "Id_for":I
    const/16 v16, 0x71

    .line 375
    .local v16, "Id_function":I
    const/16 v17, 0x74

    .line 376
    .local v17, "Id_if":I
    const/16 v18, 0x83

    .line 377
    .local v18, "Id_import":I
    const/16 v19, 0x34

    .line 378
    .local v19, "Id_in":I
    const/16 v20, 0x35

    .line 379
    .local v20, "Id_instanceof":I
    const/16 v21, 0x1e

    .line 380
    .local v21, "Id_new":I
    const/16 v22, 0x4

    .line 381
    .local v22, "Id_return":I
    const/16 v23, 0x83

    .line 382
    .local v23, "Id_super":I
    const/16 v24, 0x76

    .line 383
    .local v24, "Id_switch":I
    const/16 v25, 0x2b

    .line 384
    .local v25, "Id_this":I
    const/16 v26, 0x32

    .line 385
    .local v26, "Id_throw":I
    const/16 v27, 0x54

    .line 386
    .local v27, "Id_try":I
    const/16 v28, 0x20

    .line 387
    .local v28, "Id_typeof":I
    const/16 v29, 0x7e

    .line 388
    .local v29, "Id_var":I
    const/16 v30, 0x82

    .line 389
    .local v30, "Id_void":I
    const/16 v31, 0x79

    .line 390
    .local v31, "Id_while":I
    const/16 v32, 0x7f

    .line 391
    .local v32, "Id_with":I
    const/16 v33, 0x49

    .line 394
    .local v33, "Id_yield":I
    const/16 v34, 0x83

    .line 395
    .local v34, "Id_await":I
    const/16 v35, 0x83

    .line 398
    .local v35, "Id_enum":I
    const/16 v36, 0x83

    .line 399
    .local v36, "Id_implements":I
    const/16 v37, 0x83

    .line 400
    .local v37, "Id_interface":I
    const/16 v38, 0x83

    .line 401
    .local v38, "Id_package":I
    const/16 v39, 0x83

    .line 402
    .local v39, "Id_private":I
    const/16 v40, 0x83

    .line 403
    .local v40, "Id_protected":I
    const/16 v41, 0x83

    .line 406
    .local v41, "Id_public":I
    const/16 v42, 0x2c

    .line 407
    .local v42, "Id_false":I
    const/16 v43, 0x2a

    .line 408
    .local v43, "Id_null":I
    const/16 v44, 0x2d

    .line 412
    .local v44, "Id_true":I
    const/16 v45, 0x9d

    .line 413
    .local v45, "Id_let":I
    const/16 v46, 0x83

    .line 415
    .local v46, "Id_static":I
    const/16 v47, 0x0

    .line 416
    .local v47, "id":I
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v48

    const/16 v49, 0x0

    sparse-switch v48, :sswitch_data_0

    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .local v48, "Id_break":I
    goto/16 :goto_0

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_0
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "function"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "instanceof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x13

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "debugger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_4
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "interface"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x24

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_5
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "yield"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_6
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "while"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1e

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_7
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "throw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x19

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_8
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "super"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x16

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_9
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x29

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "const"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "catch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "break"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move/from16 v1, v49

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_e
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "await"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x21

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_f
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "with"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_10
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "void"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1d

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_11
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2b

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_12
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "this"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x18

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_13
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_14
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "enum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x22

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_15
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "else"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_16
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "case"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_17
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "var"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_18
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "try"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1a

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_19
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "new"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "let"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2c

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "for"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "in"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "if"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1e
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "do"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1f
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "private"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x26

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_20
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "continue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_21
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "protected"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x27

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_22
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "package"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x25

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_23
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "finally"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_24
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "typeof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1b

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_25
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_26
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "static"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2d

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_27
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "implements"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_28
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "return"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x15

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_29
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "public"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "import"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "export"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "extends"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "delete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 570
    const/16 v47, 0x0

    move/from16 v1, v47

    goto/16 :goto_2

    .line 565
    :pswitch_0
    if-eqz p1, :cond_1

    .line 566
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 562
    :pswitch_1
    const/16 v47, 0x9d

    .line 563
    move/from16 v1, v47

    goto/16 :goto_2

    .line 559
    :pswitch_2
    const/16 v47, 0x2d

    .line 560
    move/from16 v1, v47

    goto/16 :goto_2

    .line 556
    :pswitch_3
    const/16 v47, 0x2a

    .line 557
    move/from16 v1, v47

    goto/16 :goto_2

    .line 553
    :pswitch_4
    const/16 v47, 0x2c

    .line 554
    move/from16 v1, v47

    goto/16 :goto_2

    .line 548
    :pswitch_5
    if-eqz p1, :cond_1

    .line 549
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 543
    :pswitch_6
    if-eqz p1, :cond_1

    .line 544
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 538
    :pswitch_7
    if-eqz p1, :cond_1

    .line 539
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 533
    :pswitch_8
    if-eqz p1, :cond_1

    .line 534
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 528
    :pswitch_9
    if-eqz p1, :cond_1

    .line 529
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 523
    :pswitch_a
    if-eqz p1, :cond_1

    .line 524
    const/16 v47, 0x83

    move/from16 v1, v47

    goto/16 :goto_2

    .line 573
    :cond_1
    move/from16 v1, v47

    goto/16 :goto_2

    .line 520
    :pswitch_b
    const/16 v47, 0x83

    .line 521
    move/from16 v1, v47

    goto/16 :goto_2

    .line 517
    :pswitch_c
    const/16 v47, 0x83

    .line 518
    move/from16 v1, v47

    goto/16 :goto_2

    .line 514
    :pswitch_d
    const/16 v47, 0x49

    .line 515
    move/from16 v1, v47

    goto/16 :goto_2

    .line 511
    :pswitch_e
    const/16 v47, 0x7f

    .line 512
    move/from16 v1, v47

    goto/16 :goto_2

    .line 508
    :pswitch_f
    const/16 v47, 0x79

    .line 509
    move/from16 v1, v47

    goto/16 :goto_2

    .line 505
    :pswitch_10
    const/16 v47, 0x82

    .line 506
    move/from16 v1, v47

    goto/16 :goto_2

    .line 502
    :pswitch_11
    const/16 v47, 0x7e

    .line 503
    move/from16 v1, v47

    goto/16 :goto_2

    .line 499
    :pswitch_12
    const/16 v47, 0x20

    .line 500
    move/from16 v1, v47

    goto/16 :goto_2

    .line 496
    :pswitch_13
    const/16 v47, 0x54

    .line 497
    move/from16 v1, v47

    goto/16 :goto_2

    .line 493
    :pswitch_14
    const/16 v47, 0x32

    .line 494
    move/from16 v1, v47

    goto/16 :goto_2

    .line 490
    :pswitch_15
    const/16 v47, 0x2b

    .line 491
    move/from16 v1, v47

    goto/16 :goto_2

    .line 487
    :pswitch_16
    const/16 v47, 0x76

    .line 488
    move/from16 v1, v47

    goto/16 :goto_2

    .line 484
    :pswitch_17
    const/16 v47, 0x83

    .line 485
    move/from16 v1, v47

    goto/16 :goto_2

    .line 481
    :pswitch_18
    const/16 v47, 0x4

    .line 482
    move/from16 v1, v47

    goto/16 :goto_2

    .line 478
    :pswitch_19
    const/16 v47, 0x1e

    .line 479
    move/from16 v1, v47

    goto/16 :goto_2

    .line 475
    :pswitch_1a
    const/16 v47, 0x35

    .line 476
    move/from16 v1, v47

    goto/16 :goto_2

    .line 472
    :pswitch_1b
    const/16 v47, 0x34

    .line 473
    move/from16 v1, v47

    goto/16 :goto_2

    .line 469
    :pswitch_1c
    const/16 v47, 0x83

    .line 470
    move/from16 v1, v47

    goto/16 :goto_2

    .line 466
    :pswitch_1d
    const/16 v47, 0x74

    .line 467
    move/from16 v1, v47

    goto/16 :goto_2

    .line 463
    :pswitch_1e
    const/16 v47, 0x71

    .line 464
    move/from16 v1, v47

    goto :goto_2

    .line 460
    :pswitch_1f
    const/16 v47, 0x7b

    .line 461
    move/from16 v1, v47

    goto :goto_2

    .line 457
    :pswitch_20
    const/16 v47, 0x81

    .line 458
    move/from16 v1, v47

    goto :goto_2

    .line 454
    :pswitch_21
    const/16 v47, 0x83

    .line 455
    move/from16 v1, v47

    goto :goto_2

    .line 451
    :pswitch_22
    const/16 v47, 0x83

    .line 452
    move/from16 v1, v47

    goto :goto_2

    .line 448
    :pswitch_23
    const/16 v47, 0x75

    .line 449
    move/from16 v1, v47

    goto :goto_2

    .line 445
    :pswitch_24
    const/16 v47, 0x7a

    .line 446
    move/from16 v1, v47

    goto :goto_2

    .line 442
    :pswitch_25
    const/16 v47, 0x1f

    .line 443
    move/from16 v1, v47

    goto :goto_2

    .line 439
    :pswitch_26
    const/16 v47, 0x78

    .line 440
    move/from16 v1, v47

    goto :goto_2

    .line 436
    :pswitch_27
    const/16 v47, 0xa4

    .line 437
    move/from16 v1, v47

    goto :goto_2

    .line 433
    :pswitch_28
    const/16 v47, 0x7d

    .line 434
    move/from16 v1, v47

    goto :goto_2

    .line 430
    :pswitch_29
    const/16 v47, 0x9e

    .line 431
    move/from16 v1, v47

    goto :goto_2

    .line 427
    :pswitch_2a
    const/16 v47, 0x83

    .line 428
    move/from16 v1, v47

    goto :goto_2

    .line 424
    :pswitch_2b
    const/16 v47, 0x80

    .line 425
    move/from16 v1, v47

    goto :goto_2

    .line 421
    :pswitch_2c
    const/16 v47, 0x77

    .line 422
    move/from16 v1, v47

    goto :goto_2

    .line 418
    :pswitch_2d
    const/16 v47, 0x7c

    .line 419
    move/from16 v1, v47

    .line 573
    .end local v47    # "id":I
    .local v1, "id":I
    :goto_2
    if-nez v1, :cond_2

    .line 574
    return v49

    .line 576
    :cond_2
    and-int/lit16 v0, v1, 0xff

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4f997a55 -> :sswitch_2d
        -0x4dd2db67 -> :sswitch_2c
        -0x4cd6ec4c -> :sswitch_2b
        -0x469e8c5b -> :sswitch_2a
        -0x3a424d97 -> :sswitch_29
        -0x37b1c2d0 -> :sswitch_28
        -0x368fa850 -> :sswitch_27
        -0x35323192 -> :sswitch_26
        -0x350448cc -> :sswitch_25
        -0x3330496f -> :sswitch_24
        -0x32dbb67d -> :sswitch_23
        -0x301acbba -> :sswitch_22
        -0x24459452 -> :sswitch_21
        -0x21ced359 -> :sswitch_20
        -0x12beda7d -> :sswitch_1f
        0xc8b -> :sswitch_1e
        0xd1d -> :sswitch_1d
        0xd25 -> :sswitch_1c
        0x18cc9 -> :sswitch_1b
        0x1a21b -> :sswitch_1a
        0x1a9a0 -> :sswitch_19
        0x1c1bb -> :sswitch_18
        0x1c727 -> :sswitch_17
        0x2e7b30 -> :sswitch_16
        0x2f8d39 -> :sswitch_15
        0x2f9501 -> :sswitch_14
        0x33c587 -> :sswitch_13
        0x364e9e -> :sswitch_12
        0x36758e -> :sswitch_11
        0x375194 -> :sswitch_10
        0x37b0c6 -> :sswitch_f
        0x58e7956 -> :sswitch_e
        0x59a58ff -> :sswitch_d
        0x5a0eebb -> :sswitch_c
        0x5a5a978 -> :sswitch_b
        0x5a73763 -> :sswitch_a
        0x5cb1923 -> :sswitch_9
        0x68b6f7b -> :sswitch_8
        0x693a6e6 -> :sswitch_7
        0x6bdcb31 -> :sswitch_6
        0x6da5f8d -> :sswitch_5
        0x1df56d39 -> :sswitch_4
        0x20a6f421 -> :sswitch_3
        0x35c3d12c -> :sswitch_2
        0x524f73d8 -> :sswitch_1
        0x5c13d641 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static stringToKeywordForJS(Ljava/lang/String;)I
    .locals 64
    .param p0, "name"    # Ljava/lang/String;

    .line 95
    move-object/from16 v0, p0

    const/16 v1, 0x7c

    .line 96
    .local v1, "Id_break":I
    const/16 v2, 0x77

    .line 97
    .local v2, "Id_case":I
    const/16 v3, 0x7d

    .line 98
    .local v3, "Id_continue":I
    const/16 v4, 0x78

    .line 99
    .local v4, "Id_default":I
    const/16 v5, 0x1f

    .line 100
    .local v5, "Id_delete":I
    const/16 v6, 0x7a

    .line 101
    .local v6, "Id_do":I
    const/16 v7, 0x75

    .line 102
    .local v7, "Id_else":I
    const/16 v8, 0x83

    .line 103
    .local v8, "Id_export":I
    const/16 v9, 0x2c

    .line 104
    .local v9, "Id_false":I
    const/16 v10, 0x7b

    .line 105
    .local v10, "Id_for":I
    const/16 v11, 0x71

    .line 106
    .local v11, "Id_function":I
    const/16 v12, 0x74

    .line 107
    .local v12, "Id_if":I
    const/16 v13, 0x34

    .line 108
    .local v13, "Id_in":I
    const/16 v14, 0x9d

    .line 109
    .local v14, "Id_let":I
    const/16 v15, 0x1e

    .line 110
    .local v15, "Id_new":I
    const/16 v16, 0x2a

    .line 111
    .local v16, "Id_null":I
    const/16 v17, 0x4

    .line 112
    .local v17, "Id_return":I
    const/16 v18, 0x76

    .line 113
    .local v18, "Id_switch":I
    const/16 v19, 0x2b

    .line 114
    .local v19, "Id_this":I
    const/16 v20, 0x2d

    .line 115
    .local v20, "Id_true":I
    const/16 v21, 0x20

    .line 116
    .local v21, "Id_typeof":I
    const/16 v22, 0x7e

    .line 117
    .local v22, "Id_var":I
    const/16 v23, 0x82

    .line 118
    .local v23, "Id_void":I
    const/16 v24, 0x79

    .line 119
    .local v24, "Id_while":I
    const/16 v25, 0x7f

    .line 120
    .local v25, "Id_with":I
    const/16 v26, 0x49

    .line 123
    .local v26, "Id_yield":I
    const/16 v27, 0x83

    .line 124
    .local v27, "Id_abstract":I
    const/16 v28, 0x83

    .line 125
    .local v28, "Id_boolean":I
    const/16 v29, 0x83

    .line 126
    .local v29, "Id_byte":I
    const/16 v30, 0x80

    .line 127
    .local v30, "Id_catch":I
    const/16 v31, 0x83

    .line 128
    .local v31, "Id_char":I
    const/16 v32, 0x83

    .line 129
    .local v32, "Id_class":I
    const/16 v33, 0x9e

    .line 130
    .local v33, "Id_const":I
    const/16 v34, 0xa4

    .line 131
    .local v34, "Id_debugger":I
    const/16 v35, 0x83

    .line 132
    .local v35, "Id_double":I
    const/16 v36, 0x83

    .line 133
    .local v36, "Id_enum":I
    const/16 v37, 0x83

    .line 134
    .local v37, "Id_extends":I
    const/16 v38, 0x83

    .line 135
    .local v38, "Id_final":I
    const/16 v39, 0x81

    .line 136
    .local v39, "Id_finally":I
    const/16 v40, 0x83

    .line 137
    .local v40, "Id_float":I
    const/16 v41, 0x83

    .line 138
    .local v41, "Id_goto":I
    const/16 v42, 0x83

    .line 139
    .local v42, "Id_implements":I
    const/16 v43, 0x83

    .line 140
    .local v43, "Id_import":I
    const/16 v44, 0x35

    .line 141
    .local v44, "Id_instanceof":I
    const/16 v45, 0x83

    .line 142
    .local v45, "Id_int":I
    const/16 v46, 0x83

    .line 143
    .local v46, "Id_interface":I
    const/16 v47, 0x83

    .line 144
    .local v47, "Id_long":I
    const/16 v48, 0x83

    .line 145
    .local v48, "Id_native":I
    const/16 v49, 0x83

    .line 146
    .local v49, "Id_package":I
    const/16 v50, 0x83

    .line 147
    .local v50, "Id_private":I
    const/16 v51, 0x83

    .line 148
    .local v51, "Id_protected":I
    const/16 v52, 0x83

    .line 149
    .local v52, "Id_public":I
    const/16 v53, 0x83

    .line 150
    .local v53, "Id_short":I
    const/16 v54, 0x83

    .line 151
    .local v54, "Id_static":I
    const/16 v55, 0x83

    .line 152
    .local v55, "Id_super":I
    const/16 v56, 0x83

    .line 153
    .local v56, "Id_synchronized":I
    const/16 v57, 0x32

    .line 154
    .local v57, "Id_throw":I
    const/16 v58, 0x83

    .line 155
    .local v58, "Id_throws":I
    const/16 v59, 0x83

    .line 156
    .local v59, "Id_transient":I
    const/16 v60, 0x54

    .line 157
    .local v60, "Id_try":I
    const/16 v61, 0x83

    .line 160
    .local v61, "Id_volatile":I
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v62

    const/16 v63, 0x0

    sparse-switch v62, :sswitch_data_0

    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .local v62, "Id_break":I
    goto/16 :goto_0

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_0
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "abstract"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1a

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "function"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "transient"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3a

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_4
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "instanceof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_5
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "debugger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x21

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_6
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "interface"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2d

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_7
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "yield"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x19

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_8
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "while"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_9
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "throw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x38

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "super"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x36

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "short"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x34

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "float"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x27

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "final"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x25

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "const"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_10
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_11
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "catch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1d

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_12
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "break"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move/from16 v1, v63

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_13
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "boolean"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_14
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "with"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x18

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_15
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "void"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x16

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_16
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x13

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_17
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "this"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_18
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_19
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "long"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2e

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "goto"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "enum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "else"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "char"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1e

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "case"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "byte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_20
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "var"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x15

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_21
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "try"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_22
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "new"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_23
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "let"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_24
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "int"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2c

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_25
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "for"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_26
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "in"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_27
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "if"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_28
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "do"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_29
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "private"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x31

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "continue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "protected"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x32

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "package"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x30

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "finally"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x26

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "typeof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "throws"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x39

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_30
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_31
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "static"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x35

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_32
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "implements"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x29

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_33
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "return"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_34
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "public"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x33

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_35
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "native"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2f

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_36
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "import"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_37
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "export"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_38
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "extends"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x24

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_39
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "double"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x22

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "delete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "synchronized"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x37

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "volatile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3c

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 345
    const/4 v1, 0x0

    .local v1, "id":I
    goto/16 :goto_2

    .line 342
    .end local v1    # "id":I
    :pswitch_0
    const/16 v1, 0x83

    .line 343
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 339
    .end local v1    # "id":I
    :pswitch_1
    const/16 v1, 0x54

    .line 340
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 336
    .end local v1    # "id":I
    :pswitch_2
    const/16 v1, 0x83

    .line 337
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 333
    .end local v1    # "id":I
    :pswitch_3
    const/16 v1, 0x83

    .line 334
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 330
    .end local v1    # "id":I
    :pswitch_4
    const/16 v1, 0x32

    .line 331
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 327
    .end local v1    # "id":I
    :pswitch_5
    const/16 v1, 0x83

    .line 328
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 324
    .end local v1    # "id":I
    :pswitch_6
    const/16 v1, 0x83

    .line 325
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 321
    .end local v1    # "id":I
    :pswitch_7
    const/16 v1, 0x83

    .line 322
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 318
    .end local v1    # "id":I
    :pswitch_8
    const/16 v1, 0x83

    .line 319
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 315
    .end local v1    # "id":I
    :pswitch_9
    const/16 v1, 0x83

    .line 316
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 312
    .end local v1    # "id":I
    :pswitch_a
    const/16 v1, 0x83

    .line 313
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 309
    .end local v1    # "id":I
    :pswitch_b
    const/16 v1, 0x83

    .line 310
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 306
    .end local v1    # "id":I
    :pswitch_c
    const/16 v1, 0x83

    .line 307
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 303
    .end local v1    # "id":I
    :pswitch_d
    const/16 v1, 0x83

    .line 304
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 300
    .end local v1    # "id":I
    :pswitch_e
    const/16 v1, 0x83

    .line 301
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 297
    .end local v1    # "id":I
    :pswitch_f
    const/16 v1, 0x83

    .line 298
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 294
    .end local v1    # "id":I
    :pswitch_10
    const/16 v1, 0x83

    .line 295
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 291
    .end local v1    # "id":I
    :pswitch_11
    const/16 v1, 0x35

    .line 292
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 288
    .end local v1    # "id":I
    :pswitch_12
    const/16 v1, 0x83

    .line 289
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 285
    .end local v1    # "id":I
    :pswitch_13
    const/16 v1, 0x83

    .line 286
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 282
    .end local v1    # "id":I
    :pswitch_14
    const/16 v1, 0x83

    .line 283
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 279
    .end local v1    # "id":I
    :pswitch_15
    const/16 v1, 0x83

    .line 280
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 276
    .end local v1    # "id":I
    :pswitch_16
    const/16 v1, 0x81

    .line 277
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 273
    .end local v1    # "id":I
    :pswitch_17
    const/16 v1, 0x83

    .line 274
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 270
    .end local v1    # "id":I
    :pswitch_18
    const/16 v1, 0x83

    .line 271
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 267
    .end local v1    # "id":I
    :pswitch_19
    const/16 v1, 0x83

    .line 268
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 264
    .end local v1    # "id":I
    :pswitch_1a
    const/16 v1, 0x83

    .line 265
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 261
    .end local v1    # "id":I
    :pswitch_1b
    const/16 v1, 0xa4

    .line 262
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 258
    .end local v1    # "id":I
    :pswitch_1c
    const/16 v1, 0x9e

    .line 259
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 255
    .end local v1    # "id":I
    :pswitch_1d
    const/16 v1, 0x83

    .line 256
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 252
    .end local v1    # "id":I
    :pswitch_1e
    const/16 v1, 0x83

    .line 253
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 249
    .end local v1    # "id":I
    :pswitch_1f
    const/16 v1, 0x80

    .line 250
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 246
    .end local v1    # "id":I
    :pswitch_20
    const/16 v1, 0x83

    .line 247
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 243
    .end local v1    # "id":I
    :pswitch_21
    const/16 v1, 0x83

    .line 244
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 240
    .end local v1    # "id":I
    :pswitch_22
    const/16 v1, 0x83

    .line 241
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 237
    .end local v1    # "id":I
    :pswitch_23
    const/16 v1, 0x49

    .line 238
    .restart local v1    # "id":I
    goto :goto_2

    .line 234
    .end local v1    # "id":I
    :pswitch_24
    const/16 v1, 0x7f

    .line 235
    .restart local v1    # "id":I
    goto :goto_2

    .line 231
    .end local v1    # "id":I
    :pswitch_25
    const/16 v1, 0x79

    .line 232
    .restart local v1    # "id":I
    goto :goto_2

    .line 228
    .end local v1    # "id":I
    :pswitch_26
    const/16 v1, 0x82

    .line 229
    .restart local v1    # "id":I
    goto :goto_2

    .line 225
    .end local v1    # "id":I
    :pswitch_27
    const/16 v1, 0x7e

    .line 226
    .restart local v1    # "id":I
    goto :goto_2

    .line 222
    .end local v1    # "id":I
    :pswitch_28
    const/16 v1, 0x20

    .line 223
    .restart local v1    # "id":I
    goto :goto_2

    .line 219
    .end local v1    # "id":I
    :pswitch_29
    const/16 v1, 0x2d

    .line 220
    .restart local v1    # "id":I
    goto :goto_2

    .line 216
    .end local v1    # "id":I
    :pswitch_2a
    const/16 v1, 0x2b

    .line 217
    .restart local v1    # "id":I
    goto :goto_2

    .line 213
    .end local v1    # "id":I
    :pswitch_2b
    const/16 v1, 0x76

    .line 214
    .restart local v1    # "id":I
    goto :goto_2

    .line 210
    .end local v1    # "id":I
    :pswitch_2c
    const/4 v1, 0x4

    .line 211
    .restart local v1    # "id":I
    goto :goto_2

    .line 207
    .end local v1    # "id":I
    :pswitch_2d
    const/16 v1, 0x2a

    .line 208
    .restart local v1    # "id":I
    goto :goto_2

    .line 204
    .end local v1    # "id":I
    :pswitch_2e
    const/16 v1, 0x1e

    .line 205
    .restart local v1    # "id":I
    goto :goto_2

    .line 201
    .end local v1    # "id":I
    :pswitch_2f
    const/16 v1, 0x9d

    .line 202
    .restart local v1    # "id":I
    goto :goto_2

    .line 198
    .end local v1    # "id":I
    :pswitch_30
    const/16 v1, 0x34

    .line 199
    .restart local v1    # "id":I
    goto :goto_2

    .line 195
    .end local v1    # "id":I
    :pswitch_31
    const/16 v1, 0x74

    .line 196
    .restart local v1    # "id":I
    goto :goto_2

    .line 192
    .end local v1    # "id":I
    :pswitch_32
    const/16 v1, 0x71

    .line 193
    .restart local v1    # "id":I
    goto :goto_2

    .line 189
    .end local v1    # "id":I
    :pswitch_33
    const/16 v1, 0x7b

    .line 190
    .restart local v1    # "id":I
    goto :goto_2

    .line 186
    .end local v1    # "id":I
    :pswitch_34
    const/16 v1, 0x2c

    .line 187
    .restart local v1    # "id":I
    goto :goto_2

    .line 183
    .end local v1    # "id":I
    :pswitch_35
    const/16 v1, 0x83

    .line 184
    .restart local v1    # "id":I
    goto :goto_2

    .line 180
    .end local v1    # "id":I
    :pswitch_36
    const/16 v1, 0x75

    .line 181
    .restart local v1    # "id":I
    goto :goto_2

    .line 177
    .end local v1    # "id":I
    :pswitch_37
    const/16 v1, 0x7a

    .line 178
    .restart local v1    # "id":I
    goto :goto_2

    .line 174
    .end local v1    # "id":I
    :pswitch_38
    const/16 v1, 0x1f

    .line 175
    .restart local v1    # "id":I
    goto :goto_2

    .line 171
    .end local v1    # "id":I
    :pswitch_39
    const/16 v1, 0x78

    .line 172
    .restart local v1    # "id":I
    goto :goto_2

    .line 168
    .end local v1    # "id":I
    :pswitch_3a
    const/16 v1, 0x7d

    .line 169
    .restart local v1    # "id":I
    goto :goto_2

    .line 165
    .end local v1    # "id":I
    :pswitch_3b
    const/16 v1, 0x77

    .line 166
    .restart local v1    # "id":I
    goto :goto_2

    .line 162
    .end local v1    # "id":I
    :pswitch_3c
    const/16 v1, 0x7c

    .line 163
    .restart local v1    # "id":I
    nop

    .line 348
    :goto_2
    if-nez v1, :cond_1

    .line 349
    return v63

    .line 351
    :cond_1
    and-int/lit16 v0, v1, 0xff

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x70890264 -> :sswitch_3c
        -0x576a7aec -> :sswitch_3b
        -0x4f997a55 -> :sswitch_3a
        -0x4f08842f -> :sswitch_39
        -0x4dd2db67 -> :sswitch_38
        -0x4cd6ec4c -> :sswitch_37
        -0x469e8c5b -> :sswitch_36
        -0x3ebdafe9 -> :sswitch_35
        -0x3a424d97 -> :sswitch_34
        -0x37b1c2d0 -> :sswitch_33
        -0x368fa850 -> :sswitch_32
        -0x35323192 -> :sswitch_31
        -0x350448cc -> :sswitch_30
        -0x341ec9b3 -> :sswitch_2f
        -0x3330496f -> :sswitch_2e
        -0x32dbb67d -> :sswitch_2d
        -0x301acbba -> :sswitch_2c
        -0x24459452 -> :sswitch_2b
        -0x21ced359 -> :sswitch_2a
        -0x12beda7d -> :sswitch_29
        0xc8b -> :sswitch_28
        0xd1d -> :sswitch_27
        0xd25 -> :sswitch_26
        0x18cc9 -> :sswitch_25
        0x197ef -> :sswitch_24
        0x1a21b -> :sswitch_23
        0x1a9a0 -> :sswitch_22
        0x1c1bb -> :sswitch_21
        0x1c727 -> :sswitch_20
        0x2e6108 -> :sswitch_1f
        0x2e7b30 -> :sswitch_1e
        0x2e9356 -> :sswitch_1d
        0x2f8d39 -> :sswitch_1c
        0x2f9501 -> :sswitch_1b
        0x308163 -> :sswitch_1a
        0x32c67c -> :sswitch_19
        0x33c587 -> :sswitch_18
        0x364e9e -> :sswitch_17
        0x36758e -> :sswitch_16
        0x375194 -> :sswitch_15
        0x37b0c6 -> :sswitch_14
        0x3db6c28 -> :sswitch_13
        0x59a58ff -> :sswitch_12
        0x5a0eebb -> :sswitch_11
        0x5a5a978 -> :sswitch_10
        0x5a73763 -> :sswitch_f
        0x5cb1923 -> :sswitch_e
        0x5cec176 -> :sswitch_d
        0x5d0225c -> :sswitch_c
        0x685847c -> :sswitch_b
        0x68b6f7b -> :sswitch_a
        0x693a6e6 -> :sswitch_9
        0x6bdcb31 -> :sswitch_8
        0x6da5f8d -> :sswitch_7
        0x1df56d39 -> :sswitch_6
        0x20a6f421 -> :sswitch_5
        0x35c3d12c -> :sswitch_4
        0x3ebfa28a -> :sswitch_3
        0x524f73d8 -> :sswitch_2
        0x5c13d641 -> :sswitch_1
        0x6749f022 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final substring(II)Ljava/lang/String;
    .locals 3
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 2229
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2230
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2232
    :cond_0
    sub-int v0, p2, p1

    .line 2233
    .local v0, "count":I
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    invoke-direct {v1, v2, p1, v0}, Ljava/lang/String;-><init>([CII)V

    return-object v1
.end method

.method private ungetChar(I)V
    .locals 3
    .param p1, "c"    # I

    .line 2086
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2087
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 2088
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2089
    return-void
.end method

.method private ungetCharIgnoreLineEnd(I)V
    .locals 3
    .param p1, "c"    # I

    .line 2180
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 2181
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2182
    return-void
.end method

.method private ungetTemplateLiteralChar(I)V
    .locals 2
    .param p1, "c"    # I

    .line 1571
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1572
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1573
    return-void
.end method


# virtual methods
.method final eof()Z
    .locals 1

    .line 639
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    return v0
.end method

.method final getAndResetCurrentComment()Ljava/lang/String;
    .locals 5

    .line 2366
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 2367
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2368
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2370
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2371
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2372
    .local v0, "comment":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 2373
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 2374
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method final getBigInt()Ljava/math/BigInteger;
    .locals 1

    .line 619
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->bigInt:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getCommentType()Lorg/mozilla/javascript/Token$CommentType;
    .locals 1

    .line 2347
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    return-object v0
.end method

.method public getCursor()I
    .locals 1

    .line 2323
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    return v0
.end method

.method getFirstXMLToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1802
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1803
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1804
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1805
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->canUngetChar()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 1806
    :cond_0
    const/16 v0, 0x3c

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1807
    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getNextXMLToken()I

    move-result v0

    return v0
.end method

.method final getLine()Ljava/lang/String;
    .locals 5

    .line 2237
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2238
    .local v0, "lineEnd":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/4 v2, -0x1

    if-ltz v1, :cond_0

    .line 2240
    add-int/2addr v0, v2

    .line 2241
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3

    add-int/lit8 v1, v0, -0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_3

    .line 2242
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 2246
    :cond_0
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int v1, v0, v1

    .line 2248
    .local v1, "lineLength":I
    :goto_0
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    add-int/2addr v3, v1

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v3

    .line 2249
    .local v3, "c":I
    if-eq v3, v2, :cond_2

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2250
    goto :goto_1

    .line 2247
    .end local v3    # "c":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2253
    :cond_2
    :goto_1
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    add-int v0, v2, v1

    .line 2255
    .end local v1    # "lineLength":I
    :cond_3
    :goto_2
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/TokenStream;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method final getLine(I[I)Ljava/lang/String;
    .locals 10
    .param p1, "position"    # I
    .param p2, "linep"    # [I

    .line 2259
    if-ltz p1, :cond_a

    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    if-gt p1, v0, :cond_a

    .line 2260
    array-length v0, p2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    .line 2261
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    .line 2262
    .local v0, "delta":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2263
    .local v1, "cur":I
    if-le v0, v1, :cond_0

    .line 2265
    const/4 v2, 0x0

    return-object v2

    .line 2268
    :cond_0
    const/4 v2, 0x0

    .local v2, "end":I
    const/4 v3, 0x0

    .line 2269
    .local v3, "lines":I
    :goto_0
    if-lez v0, :cond_4

    .line 2270
    if-lez v1, :cond_3

    .line 2271
    add-int/lit8 v4, v1, -0x1

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v4

    .line 2272
    .local v4, "c":I
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2273
    const/16 v5, 0xa

    if-ne v4, v5, :cond_1

    add-int/lit8 v5, v1, -0x2

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v5

    const/16 v6, 0xd

    if-ne v5, v6, :cond_1

    .line 2275
    add-int/lit8 v0, v0, -0x1

    .line 2276
    add-int/lit8 v1, v1, -0x1

    .line 2278
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 2279
    add-int/lit8 v2, v1, -0x1

    .line 2269
    .end local v4    # "c":I
    :cond_2
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 2270
    :cond_3
    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    throw v4

    .line 2283
    :cond_4
    const/4 v4, 0x0

    .local v4, "start":I
    const/4 v5, 0x0

    .line 2284
    .local v5, "offset":I
    :goto_1
    if-lez v1, :cond_6

    .line 2285
    add-int/lit8 v6, v1, -0x1

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v6

    .line 2286
    .local v6, "c":I
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 2287
    move v4, v1

    .line 2288
    goto :goto_2

    .line 2284
    .end local v6    # "c":I
    :cond_5
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2291
    :cond_6
    :goto_2
    iget v6, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    sub-int/2addr v6, v3

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ltz v7, :cond_7

    move v7, v9

    goto :goto_3

    :cond_7
    move v7, v8

    :goto_3
    add-int/2addr v6, v7

    aput v6, p2, v8

    .line 2292
    aput v5, p2, v9

    .line 2293
    if-nez v3, :cond_8

    .line 2294
    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getLine()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 2296
    :cond_8
    invoke-direct {p0, v4, v2}, Lorg/mozilla/javascript/TokenStream;->substring(II)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 2260
    .end local v0    # "delta":I
    .end local v1    # "cur":I
    .end local v2    # "end":I
    .end local v3    # "lines":I
    .end local v4    # "start":I
    .end local v5    # "offset":I
    :cond_9
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 2259
    :cond_a
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method final getLineno()I
    .locals 1

    .line 603
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    return v0
.end method

.method getNextXMLToken()I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1811
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1812
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1814
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .local v1, "c":I
    :goto_0
    const-string v2, "msg.XML.bad.form"

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v1, v4, :cond_6

    .line 1815
    iget-boolean v5, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    const/16 v6, 0x95

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    .line 1816
    sparse-switch v1, :sswitch_data_0

    .line 1851
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1852
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    goto :goto_1

    .line 1832
    :sswitch_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1833
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1834
    return v6

    .line 1818
    :sswitch_1
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1819
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1820
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1821
    goto :goto_1

    .line 1841
    :sswitch_2
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1842
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1843
    goto :goto_1

    .line 1823
    :sswitch_3
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1824
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    const/16 v3, 0x3e

    if-ne v2, v3, :cond_0

    .line 1825
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1826
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1827
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1828
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    sub-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    goto :goto_1

    .line 1837
    :sswitch_4
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1838
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->readQuotedString(I)Z

    move-result v2

    if-nez v2, :cond_0

    return v4

    .line 1848
    :sswitch_5
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1849
    nop

    .line 1856
    :cond_0
    :goto_1
    iget-boolean v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    if-nez v2, :cond_5

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    if-nez v2, :cond_5

    .line 1857
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1858
    const/16 v0, 0x98

    return v0

    .line 1861
    :cond_1
    sparse-switch v1, :sswitch_data_1

    .line 1947
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_2

    .line 1943
    :sswitch_6
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1944
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1945
    return v6

    .line 1863
    :sswitch_7
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1864
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    .line 1865
    sparse-switch v1, :sswitch_data_2

    .line 1937
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1938
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    add-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1939
    goto/16 :goto_2

    .line 1917
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1918
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1919
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readPI()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1923
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1924
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1925
    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    if-nez v5, :cond_2

    .line 1927
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1928
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1929
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1930
    return v4

    .line 1932
    :cond_2
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1933
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    sub-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1934
    goto/16 :goto_2

    .line 1867
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1868
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1869
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    .line 1870
    sparse-switch v1, :sswitch_data_3

    .line 1912
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readEntity()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1887
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1888
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1889
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v6, 0x43

    if-ne v5, v6, :cond_3

    .line 1890
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v7, 0x44

    if-ne v5, v7, :cond_3

    .line 1891
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v8, 0x41

    if-ne v5, v8, :cond_3

    .line 1892
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v9, 0x54

    if-ne v5, v9, :cond_3

    .line 1893
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    if-ne v5, v8, :cond_3

    .line 1894
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v10, 0x5b

    if-ne v5, v10, :cond_3

    .line 1895
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1896
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1897
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1898
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1899
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1900
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1901
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readCDATA()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1905
    :cond_3
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1906
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1907
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1908
    return v4

    .line 1872
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1873
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1874
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1875
    const/16 v5, 0x2d

    if-ne v1, v5, :cond_4

    .line 1876
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1877
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readXmlComment()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1880
    :cond_4
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1881
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1882
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1883
    return v4

    .line 1814
    :cond_5
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    goto/16 :goto_0

    .line 1953
    .end local v1    # "c":I
    :cond_6
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1954
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1955
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1956
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1957
    return v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_5
        0xa -> :sswitch_5
        0xd -> :sswitch_5
        0x20 -> :sswitch_5
        0x22 -> :sswitch_4
        0x27 -> :sswitch_4
        0x2f -> :sswitch_3
        0x3d -> :sswitch_2
        0x3e -> :sswitch_1
        0x7b -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x3c -> :sswitch_7
        0x7b -> :sswitch_6
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x21 -> :sswitch_a
        0x2f -> :sswitch_9
        0x3f -> :sswitch_8
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        0x2d -> :sswitch_c
        0x5b -> :sswitch_b
    .end sparse-switch
.end method

.method final getNumber()D
    .locals 2

    .line 615
    iget-wide v0, p0, Lorg/mozilla/javascript/TokenStream;->number:D

    return-wide v0
.end method

.method final getOffset()I
    .locals 2

    .line 2194
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    .line 2195
    .local v0, "n":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ltz v1, :cond_0

    .line 2196
    add-int/lit8 v0, v0, -0x1

    .line 2198
    :cond_0
    return v0
.end method

.method final getQuoteChar()C
    .locals 1

    .line 611
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    int-to-char v0, v0

    return v0
.end method

.method getRawString()Ljava/lang/String;
    .locals 1

    .line 1527
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 1528
    const-string v0, ""

    return-object v0

    .line 1530
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final getSourceString()Ljava/lang/String;
    .locals 1

    .line 599
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    return-object v0
.end method

.method final getString()Ljava/lang/String;
    .locals 1

    .line 607
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    return-object v0
.end method

.method final getToken()I
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 648
    move-object/from16 v1, p0

    :cond_0
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 649
    .local v0, "c":I
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v0, v3, :cond_1

    .line 650
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v3, v4

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 651
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 652
    return v2

    .line 653
    :cond_1
    const/16 v5, 0xa

    if-ne v0, v5, :cond_2

    .line 654
    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 655
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v2, v4

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 656
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 657
    return v4

    .line 658
    :cond_2
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isJSSpace(I)Z

    move-result v6

    if-nez v6, :cond_0

    .line 659
    const/16 v6, 0x2d

    if-eq v0, v6, :cond_3

    .line 660
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 667
    :cond_3
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v7, v4

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 668
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 670
    const/16 v7, 0x40

    if-ne v0, v7, :cond_4

    const/16 v2, 0x97

    return v2

    .line 675
    :cond_4
    const/4 v7, 0x0

    .line 676
    .local v7, "isUnicodeEscapeStart":Z
    const/16 v8, 0x75

    const/16 v9, 0x5f

    const/16 v10, 0x5c

    if-ne v0, v10, :cond_6

    .line 677
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 678
    if-ne v0, v8, :cond_5

    .line 679
    const/4 v11, 0x1

    .line 680
    .local v11, "identifierStart":Z
    const/4 v7, 0x1

    .line 681
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    goto :goto_2

    .line 683
    .end local v11    # "identifierStart":Z
    :cond_5
    const/4 v11, 0x0

    .line 684
    .restart local v11    # "identifierStart":Z
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 685
    const/16 v0, 0x5c

    goto :goto_2

    .line 688
    .end local v11    # "identifierStart":Z
    :cond_6
    invoke-static {v0}, Ljava/lang/Character;->isUnicodeIdentifierStart(I)Z

    move-result v11

    if-nez v11, :cond_8

    const/16 v11, 0x24

    if-eq v0, v11, :cond_8

    if-ne v0, v9, :cond_7

    goto :goto_0

    :cond_7
    move v11, v2

    goto :goto_1

    :cond_8
    :goto_0
    move v11, v4

    .line 689
    .restart local v11    # "identifierStart":Z
    :goto_1
    if-eqz v11, :cond_9

    .line 690
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 691
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 695
    :cond_9
    :goto_2
    const/4 v12, 0x4

    const-string v13, "msg.invalid.escape"

    const/16 v14, 0xc8

    if-eqz v11, :cond_1f

    .line 696
    move v2, v7

    .line 698
    .local v2, "containsEscape":Z
    :goto_3
    if-eqz v7, :cond_11

    .line 705
    const/4 v4, 0x0

    .line 706
    .local v4, "escapeVal":I
    const/16 v5, 0x7b

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 708
    :cond_a
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 710
    const/16 v5, 0x7d

    if-ne v0, v5, :cond_b

    .line 711
    goto :goto_4

    .line 713
    :cond_b
    invoke-static {v0, v4}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v4

    .line 714
    if-gez v4, :cond_a

    .line 715
    nop

    .line 719
    :goto_4
    if-ltz v4, :cond_c

    const v5, 0x10ffff

    if-le v4, v5, :cond_f

    .line 720
    :cond_c
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 721
    goto :goto_7

    .line 724
    :cond_d
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_5
    if-eq v5, v12, :cond_f

    .line 725
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 726
    invoke-static {v0, v4}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v4

    .line 728
    if-gez v4, :cond_e

    .line 729
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 730
    goto :goto_6

    .line 724
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 734
    .end local v5    # "i":I
    :cond_f
    :goto_6
    if-gez v4, :cond_10

    .line 735
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 736
    return v3

    .line 738
    :cond_10
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 739
    const/4 v7, 0x0

    .line 740
    .end local v4    # "escapeVal":I
    goto :goto_3

    .line 741
    :cond_11
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 742
    if-ne v0, v10, :cond_13

    .line 743
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 744
    if-ne v0, v8, :cond_12

    .line 745
    const/4 v7, 0x1

    .line 746
    const/4 v2, 0x1

    goto :goto_3

    .line 748
    :cond_12
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "msg.illegal.character"

    invoke-virtual {v4, v5, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;I)V

    .line 749
    return v3

    .line 752
    :cond_13
    if-eq v0, v3, :cond_15

    const v4, 0xfeff

    if-eq v0, v4, :cond_15

    .line 754
    invoke-static {v0}, Ljava/lang/Character;->isUnicodeIdentifierPart(I)Z

    move-result v4

    if-nez v4, :cond_14

    const/16 v4, 0x24

    if-eq v0, v4, :cond_14

    .line 755
    goto :goto_7

    .line 757
    :cond_14
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_3

    .line 761
    :cond_15
    :goto_7
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 763
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    .line 764
    .local v4, "str":Ljava/lang/String;
    if-eqz v2, :cond_17

    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 765
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    if-lt v5, v14, :cond_16

    goto :goto_8

    .line 793
    :cond_16
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 795
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 796
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser;->inUseStrictDirective()Z

    move-result v6

    .line 793
    invoke-static {v4, v5, v6}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 799
    invoke-static {v4}, Lorg/mozilla/javascript/TokenStream;->convertLastCharToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    .line 770
    :cond_17
    :goto_8
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 773
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 774
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser;->inUseStrictDirective()Z

    move-result v6

    .line 771
    invoke-static {v4, v5, v6}, Lorg/mozilla/javascript/TokenStream;->stringToKeyword(Ljava/lang/String;IZ)I

    move-result v5

    .line 775
    .local v5, "result":I
    if-eqz v5, :cond_1d

    .line 776
    const/16 v6, 0x9d

    if-eq v5, v6, :cond_18

    const/16 v6, 0x49

    if-ne v5, v6, :cond_1a

    :cond_18
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 777
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    const/16 v8, 0xaa

    if-ge v6, v8, :cond_1a

    .line 779
    const/16 v6, 0x9d

    if-ne v5, v6, :cond_19

    const-string v6, "let"

    goto :goto_9

    :cond_19
    const-string v6, "yield"

    :goto_9
    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 780
    const/16 v5, 0x27

    .line 784
    :cond_1a
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->allStrings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ObjToIntMap;->intern(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 785
    const/16 v6, 0x83

    if-eq v5, v6, :cond_1b

    .line 786
    return v5

    .line 787
    :cond_1b
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    if-lt v6, v14, :cond_1c

    .line 788
    return v5

    .line 789
    :cond_1c
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v6

    if-nez v6, :cond_1d

    .line 790
    return v5

    .line 793
    .end local v5    # "result":I
    :cond_1d
    nop

    .line 802
    :goto_a
    if-eqz v2, :cond_1e

    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 803
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    if-lt v5, v14, :cond_1e

    .line 804
    invoke-static {v4}, Lorg/mozilla/javascript/TokenStream;->isValidIdentifierName(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 805
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 806
    return v3

    .line 809
    :cond_1e
    iget-object v3, v1, Lorg/mozilla/javascript/TokenStream;->allStrings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ObjToIntMap;->intern(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 810
    const/16 v3, 0x27

    return v3

    .line 814
    .end local v2    # "containsEscape":Z
    .end local v4    # "str":Ljava/lang/String;
    :cond_1f
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v15

    const/16 v8, 0x2e

    const/16 v2, 0x30

    if-nez v15, :cond_5d

    if-ne v0, v8, :cond_20

    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v15

    invoke-static {v15}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v15

    if-eqz v15, :cond_20

    goto/16 :goto_15

    .line 954
    :cond_20
    const/16 v15, 0x22

    if-eq v0, v15, :cond_4d

    const/16 v15, 0x27

    if-ne v0, v15, :cond_21

    goto/16 :goto_d

    .line 1120
    :cond_21
    const/16 v2, 0x23

    const/16 v13, 0xa5

    if-ne v0, v2, :cond_22

    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    if-ne v2, v4, :cond_22

    .line 1122
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    const/16 v15, 0x21

    if-ne v2, v15, :cond_22

    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-boolean v2, v2, Lorg/mozilla/javascript/Parser;->calledByCompileFunction:Z

    if-nez v2, :cond_22

    .line 1125
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1126
    return v13

    .line 1129
    :cond_22
    const/16 v2, 0x2a

    const/16 v15, 0x3e

    const/16 v14, 0x3d

    sparse-switch v0, :sswitch_data_0

    .line 1355
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v4, "msg.illegal.character"

    invoke-virtual {v2, v4, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;I)V

    .line 1356
    return v3

    .line 1319
    :sswitch_0
    const/16 v2, 0x1b

    return v2

    .line 1139
    :sswitch_1
    const/16 v2, 0x59

    return v2

    .line 1167
    :sswitch_2
    const/16 v2, 0x7c

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 1168
    const/16 v2, 0x6c

    return v2

    .line 1169
    :cond_23
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 1170
    const/16 v2, 0x5e

    return v2

    .line 1172
    :cond_24
    const/16 v2, 0x9

    return v2

    .line 1137
    :sswitch_3
    const/16 v2, 0x58

    return v2

    .line 1352
    :sswitch_4
    const/16 v2, 0xaa

    return v2

    .line 1176
    :sswitch_5
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1177
    return v9

    .line 1179
    :cond_25
    return v5

    .line 1135
    :sswitch_6
    const/16 v2, 0x57

    return v2

    .line 1133
    :sswitch_7
    const/16 v2, 0x56

    return v2

    .line 1147
    :sswitch_8
    const/16 v2, 0x6a

    return v2

    .line 1237
    :sswitch_9
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 1238
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 1239
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1240
    const/16 v2, 0x63

    return v2

    .line 1242
    :cond_26
    const/16 v2, 0x14

    return v2

    .line 1244
    :cond_27
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 1245
    const/16 v2, 0x62

    return v2

    .line 1247
    :cond_28
    const/16 v2, 0x13

    return v2

    .line 1249
    :cond_29
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 1250
    const/16 v2, 0x11

    return v2

    .line 1252
    :cond_2a
    const/16 v2, 0x10

    return v2

    .line 1191
    :sswitch_a
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 1192
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 1193
    return v8

    .line 1195
    :cond_2b
    const/16 v2, 0xc

    return v2

    .line 1196
    :cond_2c
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 1197
    const/16 v2, 0xa8

    return v2

    .line 1199
    :cond_2d
    const/16 v2, 0x5d

    return v2

    .line 1213
    :sswitch_b
    const/16 v2, 0x21

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 1214
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 1215
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1216
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v2, v12

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1217
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1218
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->HTML:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1219
    return v13

    .line 1221
    :cond_2e
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1223
    :cond_2f
    const/16 v2, 0x21

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1225
    :cond_30
    const/16 v2, 0x3c

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1226
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 1227
    const/16 v2, 0x61

    return v2

    .line 1229
    :cond_31
    const/16 v2, 0x12

    return v2

    .line 1231
    :cond_32
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 1232
    const/16 v2, 0xf

    return v2

    .line 1234
    :cond_33
    const/16 v2, 0xe

    return v2

    .line 1131
    :sswitch_c
    const/16 v2, 0x55

    return v2

    .line 1149
    :sswitch_d
    const/16 v2, 0x3a

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1150
    const/16 v2, 0x94

    return v2

    .line 1152
    :cond_34
    const/16 v2, 0x6b

    return v2

    .line 1269
    :sswitch_e
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->markCommentStart()V

    .line 1271
    const/16 v5, 0x2f

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_35

    .line 1272
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x2

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1273
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1274
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->LINE:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1275
    return v13

    .line 1278
    :cond_35
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_3b

    .line 1279
    const/4 v5, 0x0

    .line 1280
    .local v5, "lookForSlash":Z
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v6, v6, -0x2

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1281
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 1282
    const/4 v5, 0x1

    .line 1283
    sget-object v6, Lorg/mozilla/javascript/Token$CommentType;->JSDOC:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    goto :goto_b

    .line 1285
    :cond_36
    sget-object v6, Lorg/mozilla/javascript/Token$CommentType;->BLOCK_COMMENT:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1288
    :cond_37
    :goto_b
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1289
    if-ne v0, v3, :cond_38

    .line 1290
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v2, v4

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1291
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.unterminated.comment"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1292
    return v13

    .line 1293
    :cond_38
    if-ne v0, v2, :cond_39

    .line 1294
    const/4 v5, 0x1

    goto :goto_b

    .line 1295
    :cond_39
    const/16 v6, 0x2f

    if-ne v0, v6, :cond_3a

    .line 1296
    if-eqz v5, :cond_37

    .line 1297
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1298
    return v13

    .line 1301
    :cond_3a
    const/4 v5, 0x0

    .line 1302
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    goto :goto_b

    .line 1307
    .end local v5    # "lookForSlash":Z
    :cond_3b
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 1308
    const/16 v2, 0x67

    return v2

    .line 1310
    :cond_3c
    const/16 v2, 0x18

    return v2

    .line 1154
    :sswitch_f
    invoke-direct {v1, v8}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 1155
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v2, v2, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    const/16 v3, 0xb4

    if-lt v2, v3, :cond_3d

    .line 1156
    invoke-direct {v1, v8}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 1157
    const/16 v2, 0xae

    return v2

    .line 1159
    :cond_3d
    const/16 v2, 0x93

    return v2

    .line 1160
    :cond_3e
    const/16 v2, 0x28

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 1161
    const/16 v2, 0x96

    return v2

    .line 1163
    :cond_3f
    const/16 v2, 0x70

    return v2

    .line 1331
    :sswitch_10
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_40

    .line 1332
    const/16 v0, 0x65

    goto :goto_c

    .line 1333
    :cond_40
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 1334
    iget-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    if-nez v2, :cond_41

    .line 1337
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 1338
    const-string v2, "--"

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->markCommentStart(Ljava/lang/String;)V

    .line 1339
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1340
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->HTML:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1341
    return v13

    .line 1344
    :cond_41
    const/16 v0, 0x6f

    goto :goto_c

    .line 1346
    :cond_42
    const/16 v0, 0x16

    .line 1348
    :goto_c
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 1349
    return v0

    .line 1145
    :sswitch_11
    return v10

    .line 1322
    :sswitch_12
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 1323
    const/16 v2, 0x64

    return v2

    .line 1324
    :cond_43
    const/16 v2, 0x2b

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 1325
    const/16 v2, 0x6e

    return v2

    .line 1327
    :cond_44
    const/16 v2, 0x15

    return v2

    .line 1255
    :sswitch_13
    iget-object v3, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v3

    const/16 v4, 0xc8

    if-lt v3, v4, :cond_46

    .line 1256
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 1257
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 1258
    const/16 v2, 0x69

    return v2

    .line 1260
    :cond_45
    const/16 v2, 0x4b

    return v2

    .line 1263
    :cond_46
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_47

    .line 1264
    const/16 v2, 0x66

    return v2

    .line 1266
    :cond_47
    const/16 v2, 0x17

    return v2

    .line 1143
    :sswitch_14
    const/16 v2, 0x5b

    return v2

    .line 1141
    :sswitch_15
    const/16 v2, 0x5a

    return v2

    .line 1182
    :sswitch_16
    const/16 v2, 0x26

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 1183
    const/16 v2, 0x6d

    return v2

    .line 1184
    :cond_48
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 1185
    const/16 v2, 0x60

    return v2

    .line 1187
    :cond_49
    const/16 v2, 0xb

    return v2

    .line 1313
    :sswitch_17
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 1314
    const/16 v2, 0x68

    return v2

    .line 1316
    :cond_4a
    const/16 v2, 0x19

    return v2

    .line 1203
    :sswitch_18
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1204
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 1205
    const/16 v2, 0x2f

    return v2

    .line 1207
    :cond_4b
    const/16 v2, 0xd

    return v2

    .line 1209
    :cond_4c
    const/16 v2, 0x1a

    return v2

    .line 960
    :cond_4d
    :goto_d
    iput v0, v1, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    .line 961
    const/4 v4, 0x0

    iput v4, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 963
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    move-result v0

    .line 965
    :cond_4e
    :goto_e
    iget v4, v1, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    if-eq v0, v4, :cond_5c

    .line 966
    const/4 v4, 0x0

    .line 967
    .local v4, "unterminated":Z
    if-ne v0, v3, :cond_4f

    .line 968
    const/4 v4, 0x1

    goto :goto_f

    .line 969
    :cond_4f
    if-ne v0, v5, :cond_50

    .line 970
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    sparse-switch v6, :sswitch_data_1

    goto :goto_f

    .line 978
    :sswitch_19
    iget v0, v1, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 979
    goto :goto_f

    .line 973
    :sswitch_1a
    const/4 v4, 0x1

    .line 974
    nop

    .line 985
    :cond_50
    :goto_f
    if-eqz v4, :cond_51

    .line 986
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 987
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 988
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "msg.unterminated.string.lit"

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 989
    return v3

    .line 992
    :cond_51
    if-ne v0, v10, :cond_5b

    .line 996
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 997
    sparse-switch v0, :sswitch_data_2

    .line 1093
    if-gt v2, v0, :cond_5b

    const/16 v6, 0x38

    if-ge v0, v6, :cond_5b

    .line 1094
    add-int/lit8 v8, v0, -0x30

    .line 1095
    .local v8, "val":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1096
    if-gt v2, v0, :cond_5a

    if-ge v0, v6, :cond_5a

    .line 1097
    mul-int/lit8 v9, v8, 0x8

    add-int/2addr v9, v0

    add-int/lit8 v8, v9, -0x30

    .line 1098
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1099
    if-gt v2, v0, :cond_5a

    if-ge v0, v6, :cond_5a

    const/16 v6, 0x1f

    if-gt v8, v6, :cond_5a

    .line 1102
    mul-int/lit8 v6, v8, 0x8

    add-int/2addr v6, v0

    add-int/lit8 v8, v6, -0x30

    .line 1103
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto/16 :goto_13

    .line 1068
    .end local v8    # "val":I
    :sswitch_1b
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1069
    const/4 v6, 0x0

    invoke-static {v0, v6}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v8

    .line 1070
    .local v8, "escapeVal":I
    if-gez v8, :cond_52

    .line 1071
    const/16 v6, 0x78

    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1072
    goto :goto_e

    .line 1074
    :cond_52
    move v6, v0

    .line 1075
    .local v6, "c1":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1076
    invoke-static {v0, v8}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v8

    .line 1077
    if-gez v8, :cond_53

    .line 1078
    const/16 v9, 0x78

    invoke-direct {v1, v9}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1079
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1080
    goto/16 :goto_e

    .line 1083
    :cond_53
    move v0, v8

    .line 1084
    goto/16 :goto_14

    .line 1017
    .end local v6    # "c1":I
    .end local v8    # "escapeVal":I
    :sswitch_1c
    const/16 v0, 0xb

    .line 1018
    goto/16 :goto_14

    .line 1024
    :sswitch_1d
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1025
    .local v6, "escapeStart":I
    const/16 v8, 0x75

    invoke-direct {v1, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1026
    const/4 v9, 0x0

    .line 1027
    .local v9, "escapeVal":I
    const/16 v14, 0x7b

    invoke-direct {v1, v14}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v14

    if-eqz v14, :cond_57

    .line 1029
    :goto_10
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1031
    const/16 v14, 0x7d

    if-ne v0, v14, :cond_54

    .line 1032
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1033
    goto :goto_11

    .line 1035
    :cond_54
    invoke-static {v0, v9}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v9

    .line 1036
    if-gez v9, :cond_56

    .line 1037
    nop

    .line 1042
    :goto_11
    if-ltz v9, :cond_55

    const v14, 0x10ffff

    if-le v9, v14, :cond_59

    .line 1043
    :cond_55
    iget-object v14, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v14, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1044
    goto/16 :goto_e

    .line 1039
    :cond_56
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_10

    .line 1047
    :cond_57
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_12
    if-eq v14, v12, :cond_59

    .line 1048
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1049
    invoke-static {v0, v9}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v9

    .line 1050
    if-gez v9, :cond_58

    .line 1051
    iget-object v15, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v15, v15, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v15}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v15

    const/16 v8, 0xc8

    if-lt v15, v8, :cond_4e

    .line 1053
    iget-object v8, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v8, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 1057
    :cond_58
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1047
    add-int/lit8 v14, v14, 0x1

    const/16 v8, 0x75

    goto :goto_12

    .line 1062
    .end local v14    # "i":I
    :cond_59
    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1063
    move v0, v9

    .line 1064
    goto :goto_14

    .line 1011
    .end local v6    # "escapeStart":I
    .end local v9    # "escapeVal":I
    :sswitch_1e
    const/16 v0, 0x9

    .line 1012
    goto :goto_14

    .line 1008
    :sswitch_1f
    const/16 v0, 0xd

    .line 1009
    goto :goto_14

    .line 1005
    :sswitch_20
    const/16 v0, 0xa

    .line 1006
    goto :goto_14

    .line 1002
    :sswitch_21
    const/16 v0, 0xc

    .line 1003
    goto :goto_14

    .line 999
    :sswitch_22
    const/16 v0, 0x8

    .line 1000
    goto :goto_14

    .line 1089
    :sswitch_23
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1090
    goto/16 :goto_e

    .line 1106
    .local v8, "val":I
    :cond_5a
    :goto_13
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1107
    move v0, v8

    .line 1111
    .end local v8    # "val":I
    :cond_5b
    :goto_14
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1112
    const/4 v6, 0x0

    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->getChar(Z)I

    move-result v0

    .line 1113
    .end local v4    # "unterminated":Z
    goto/16 :goto_e

    .line 1115
    :cond_5c
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v2

    .line 1116
    .local v2, "str":Ljava/lang/String;
    iget-object v3, v1, Lorg/mozilla/javascript/TokenStream;->allStrings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ObjToIntMap;->intern(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1117
    const/16 v3, 0x29

    return v3

    .line 815
    .end local v2    # "str":Ljava/lang/String;
    :cond_5d
    :goto_15
    const/4 v10, 0x0

    iput v10, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 816
    const/16 v12, 0xa

    .line 817
    .local v12, "base":I
    iput-boolean v10, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    iput-boolean v10, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    iput-boolean v10, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    iput-boolean v10, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    .line 818
    iget-object v10, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v10, v10, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v10

    const/16 v13, 0xc8

    if-lt v10, v13, :cond_5e

    move v10, v4

    goto :goto_16

    :cond_5e
    const/4 v10, 0x0

    .line 820
    .local v10, "es6":Z
    :goto_16
    if-ne v0, v2, :cond_66

    .line 821
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 822
    const/16 v13, 0x78

    if-eq v0, v13, :cond_65

    const/16 v13, 0x58

    if-ne v0, v13, :cond_5f

    goto :goto_17

    .line 826
    :cond_5f
    if-eqz v10, :cond_61

    const/16 v13, 0x6f

    if-eq v0, v13, :cond_60

    const/16 v13, 0x4f

    if-ne v0, v13, :cond_61

    .line 827
    :cond_60
    const/16 v12, 0x8

    .line 828
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    .line 829
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_18

    .line 830
    :cond_61
    if-eqz v10, :cond_63

    const/16 v13, 0x62

    if-eq v0, v13, :cond_62

    const/16 v13, 0x42

    if-ne v0, v13, :cond_63

    .line 831
    :cond_62
    const/4 v12, 0x2

    .line 832
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    .line 833
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_18

    .line 834
    :cond_63
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v13

    if-eqz v13, :cond_64

    .line 835
    const/16 v12, 0x8

    .line 836
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    goto :goto_18

    .line 838
    :cond_64
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_18

    .line 823
    :cond_65
    :goto_17
    const/16 v12, 0x10

    .line 824
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    .line 825
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 842
    :cond_66
    :goto_18
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 843
    .local v2, "emptyDetector":I
    const/4 v4, -0x2

    const-string v13, "msg.caught.nfe"

    if-eq v12, v5, :cond_6b

    const/16 v14, 0x10

    if-eq v12, v14, :cond_6b

    const/16 v14, 0x8

    if-ne v12, v14, :cond_67

    iget-boolean v14, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    if-eqz v14, :cond_6b

    :cond_67
    const/4 v14, 0x2

    if-ne v12, v14, :cond_68

    goto :goto_1b

    .line 850
    :cond_68
    :goto_19
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v14

    if-eqz v14, :cond_6c

    .line 852
    const/16 v14, 0x38

    if-lt v0, v14, :cond_6a

    .line 859
    iget-object v15, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    if-ne v0, v14, :cond_69

    const-string v14, "8"

    goto :goto_1a

    :cond_69
    const-string v14, "9"

    :goto_1a
    const-string v9, "msg.bad.octal.literal"

    invoke-virtual {v15, v9, v14}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;)V

    .line 860
    const/16 v12, 0xa

    .line 862
    invoke-direct {v1, v12, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 863
    if-ne v0, v4, :cond_6c

    .line 864
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 865
    return v3

    .line 869
    :cond_6a
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 870
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    const/16 v9, 0x5f

    goto :goto_19

    .line 844
    :cond_6b
    :goto_1b
    invoke-direct {v1, v12, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 845
    if-ne v0, v4, :cond_6c

    .line 846
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 847
    return v3

    .line 873
    :cond_6c
    iget v9, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    if-ne v9, v2, :cond_6e

    iget-boolean v9, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    if-nez v9, :cond_6d

    iget-boolean v9, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    if-nez v9, :cond_6d

    iget-boolean v9, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    if-eqz v9, :cond_6e

    .line 874
    :cond_6d
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 875
    return v3

    .line 878
    :cond_6e
    const/4 v9, 0x1

    .line 879
    .local v9, "isInteger":Z
    const/4 v14, 0x0

    .line 881
    .local v14, "isBigInt":Z
    if-eqz v10, :cond_6f

    const/16 v15, 0x6e

    if-ne v0, v15, :cond_6f

    .line 882
    const/4 v14, 0x1

    .line 883
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    move v4, v0

    goto :goto_1d

    .line 884
    :cond_6f
    if-ne v12, v5, :cond_79

    if-eq v0, v8, :cond_70

    const/16 v15, 0x65

    if-eq v0, v15, :cond_70

    const/16 v15, 0x45

    if-ne v0, v15, :cond_79

    .line 885
    :cond_70
    const/4 v9, 0x0

    .line 886
    if-ne v0, v8, :cond_72

    .line 887
    const/4 v8, 0x0

    .line 888
    .end local v9    # "isInteger":Z
    .local v8, "isInteger":Z
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 889
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 890
    invoke-direct {v1, v12, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 891
    if-ne v0, v4, :cond_71

    .line 892
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 893
    return v3

    .line 891
    :cond_71
    move v9, v8

    .line 896
    .end local v8    # "isInteger":Z
    .restart local v9    # "isInteger":Z
    :cond_72
    const/16 v8, 0x65

    if-eq v0, v8, :cond_74

    const/16 v8, 0x45

    if-ne v0, v8, :cond_73

    goto :goto_1c

    :cond_73
    move v4, v0

    goto :goto_1d

    .line 897
    :cond_74
    :goto_1c
    const/4 v9, 0x0

    .line 898
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 899
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 900
    const/16 v8, 0x2b

    if-eq v0, v8, :cond_75

    if-ne v0, v6, :cond_76

    .line 901
    :cond_75
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 902
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 904
    :cond_76
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v6

    if-nez v6, :cond_77

    .line 905
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "msg.missing.exponent"

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 906
    return v3

    .line 908
    :cond_77
    invoke-direct {v1, v12, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 909
    if-ne v0, v4, :cond_78

    .line 910
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 911
    return v3

    .line 909
    :cond_78
    move v4, v0

    goto :goto_1d

    .line 915
    :cond_79
    move v4, v0

    .end local v0    # "c":I
    .local v4, "c":I
    :goto_1d
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 916
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    .line 917
    .local v0, "numString":Ljava/lang/String;
    iput-object v0, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 920
    const/16 v6, 0x5f

    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 921
    .local v8, "pos":I
    if-eq v8, v3, :cond_7c

    .line 922
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    .line 923
    .local v6, "chars":[C
    add-int/lit8 v15, v8, 0x1

    .local v15, "i":I
    :goto_1e
    array-length v3, v6

    if-ge v15, v3, :cond_7b

    .line 924
    aget-char v3, v6, v15

    const/16 v5, 0x5f

    if-eq v3, v5, :cond_7a

    .line 925
    add-int/lit8 v3, v8, 0x1

    .end local v8    # "pos":I
    .local v3, "pos":I
    aget-char v16, v6, v15

    aput-char v16, v6, v8

    move v8, v3

    .line 923
    .end local v3    # "pos":I
    .restart local v8    # "pos":I
    :cond_7a
    add-int/lit8 v15, v15, 0x1

    const/4 v3, -0x1

    const/16 v5, 0xa

    goto :goto_1e

    .line 928
    .end local v15    # "i":I
    :cond_7b
    new-instance v3, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v3, v6, v5, v8}, Ljava/lang/String;-><init>([CII)V

    move-object v0, v3

    goto :goto_1f

    .line 921
    .end local v6    # "chars":[C
    :cond_7c
    move-object v3, v0

    .line 931
    .end local v0    # "numString":Ljava/lang/String;
    .local v3, "numString":Ljava/lang/String;
    :goto_1f
    if-eqz v14, :cond_7d

    .line 932
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v3, v12}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    iput-object v0, v1, Lorg/mozilla/javascript/TokenStream;->bigInt:Ljava/math/BigInteger;

    .line 933
    const/16 v0, 0x53

    return v0

    .line 937
    :cond_7d
    const/16 v0, 0xa

    if-ne v12, v0, :cond_7e

    if-nez v9, :cond_7e

    .line 940
    :try_start_0
    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 944
    .local v5, "dval":D
    goto :goto_20

    .line 941
    .end local v5    # "dval":D
    :catch_0
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 942
    .local v0, "ex":Ljava/lang/NumberFormatException;
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 943
    const/4 v5, -0x1

    return v5

    .line 946
    .end local v0    # "ex":Ljava/lang/NumberFormatException;
    :cond_7e
    const/4 v0, 0x0

    invoke-static {v3, v0, v12}, Lorg/mozilla/javascript/ScriptRuntime;->stringPrefixToNumber(Ljava/lang/String;II)D

    move-result-wide v5

    .line 949
    .restart local v5    # "dval":D
    :goto_20
    iput-wide v5, v1, Lorg/mozilla/javascript/TokenStream;->number:D

    .line 950
    const/16 v0, 0x28

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_18
        0x25 -> :sswitch_17
        0x26 -> :sswitch_16
        0x28 -> :sswitch_15
        0x29 -> :sswitch_14
        0x2a -> :sswitch_13
        0x2b -> :sswitch_12
        0x2c -> :sswitch_11
        0x2d -> :sswitch_10
        0x2e -> :sswitch_f
        0x2f -> :sswitch_e
        0x3a -> :sswitch_d
        0x3b -> :sswitch_c
        0x3c -> :sswitch_b
        0x3d -> :sswitch_a
        0x3e -> :sswitch_9
        0x3f -> :sswitch_8
        0x5b -> :sswitch_7
        0x5d -> :sswitch_6
        0x5e -> :sswitch_5
        0x60 -> :sswitch_4
        0x7b -> :sswitch_3
        0x7c -> :sswitch_2
        0x7d -> :sswitch_1
        0x7e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0xa -> :sswitch_1a
        0xd -> :sswitch_1a
        0x2028 -> :sswitch_19
        0x2029 -> :sswitch_19
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0xa -> :sswitch_23
        0x62 -> :sswitch_22
        0x66 -> :sswitch_21
        0x6e -> :sswitch_20
        0x72 -> :sswitch_1f
        0x74 -> :sswitch_1e
        0x75 -> :sswitch_1d
        0x76 -> :sswitch_1c
        0x78 -> :sswitch_1b
    .end sparse-switch
.end method

.method public getTokenBeg()I
    .locals 1

    .line 2328
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    return v0
.end method

.method public getTokenEnd()I
    .locals 1

    .line 2333
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    return v0
.end method

.method public getTokenLength()I
    .locals 2

    .line 2338
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v0, v1

    return v0
.end method

.method final isNumericBinary()Z
    .locals 1

    .line 623
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    return v0
.end method

.method final isNumericHex()Z
    .locals 1

    .line 635
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    return v0
.end method

.method final isNumericOctal()Z
    .locals 1

    .line 631
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    return v0
.end method

.method final isNumericOldOctal()Z
    .locals 1

    .line 627
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    return v0
.end method

.method isXMLAttribute()Z
    .locals 1

    .line 1798
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    return v0
.end method

.method readAndClearRegExpFlags()Ljava/lang/String;
    .locals 2

    .line 1519
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1520
    .local v0, "flags":Ljava/lang/String;
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1521
    return-object v0
.end method

.method readRegExp(I)V
    .locals 9
    .param p1, "startToken"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1455
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1456
    .local v0, "start":I
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1457
    const-string v2, "msg.unterminated.re.lit"

    const/16 v3, 0x67

    if-ne p1, v3, :cond_0

    .line 1459
    const/16 v4, 0x3d

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_0

    .line 1461
    :cond_0
    const/16 v4, 0x18

    if-eq p1, v4, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1462
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v4

    const/16 v5, 0x2a

    if-ne v4, v5, :cond_2

    .line 1463
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1464
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v3, v4, v1, v5}, Ljava/lang/String;-><init>([CII)V

    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1465
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1466
    return-void

    .line 1470
    :cond_2
    :goto_0
    const/4 v4, 0x0

    .line 1472
    .local v4, "inCharSet":Z
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    move v6, v5

    .local v6, "c":I
    const/16 v7, 0x2f

    if-ne v5, v7, :cond_a

    if-eqz v4, :cond_3

    goto/16 :goto_3

    .line 1497
    :cond_3
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1500
    .local v2, "reEnd":I
    :goto_2
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1501
    :cond_4
    const/16 v5, 0x69

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1502
    :cond_5
    const/16 v5, 0x6d

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1503
    :cond_6
    const/16 v5, 0x73

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1504
    :cond_7
    const/16 v5, 0x79

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1507
    :cond_8
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    add-int/2addr v3, v0

    add-int/lit8 v3, v3, 0x2

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1509
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v3

    invoke-static {v3}, Lorg/mozilla/javascript/TokenStream;->isAlpha(I)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1510
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 1511
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v5

    .line 1510
    const-string v7, "msg.invalid.re.flag"

    invoke-virtual {v3, v7, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1514
    :cond_9
    new-instance v3, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    invoke-direct {v3, v5, v1, v2}, Ljava/lang/String;-><init>([CII)V

    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1515
    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    sub-int/2addr v5, v2

    invoke-direct {v1, v3, v2, v5}, Ljava/lang/String;-><init>([CII)V

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1516
    return-void

    .line 1473
    .end local v2    # "reEnd":I
    :cond_a
    :goto_3
    const/16 v5, 0xa

    if-eq v6, v5, :cond_10

    const/4 v7, -0x1

    if-ne v6, v7, :cond_b

    goto :goto_5

    .line 1480
    :cond_b
    const/16 v8, 0x5c

    if-ne v6, v8, :cond_d

    .line 1481
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1482
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v6

    .line 1483
    if-eq v6, v5, :cond_c

    if-ne v6, v7, :cond_f

    .line 1484
    :cond_c
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1485
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1486
    new-instance v3, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v3, v5, v1, v7}, Ljava/lang/String;-><init>([CII)V

    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1487
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1488
    return-void

    .line 1490
    :cond_d
    const/16 v5, 0x5b

    if-ne v6, v5, :cond_e

    .line 1491
    const/4 v4, 0x1

    goto :goto_4

    .line 1492
    :cond_e
    const/16 v5, 0x5d

    if-ne v6, v5, :cond_f

    .line 1493
    const/4 v4, 0x0

    .line 1495
    :cond_f
    :goto_4
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_1

    .line 1474
    :cond_10
    :goto_5
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1475
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1476
    new-instance v3, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v3, v5, v1, v7}, Ljava/lang/String;-><init>([CII)V

    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1477
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1478
    return-void
.end method

.method readTemplateLiteral(Z)I
    .locals 9
    .param p1, "isTaggedLiteral"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1591
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1592
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1593
    const/4 v0, 0x0

    .line 1596
    .local v0, "hasInvalidEscapeSequences":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1597
    .local v1, "c":I
    const/4 v2, 0x2

    const/16 v3, 0x7b

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v1, :sswitch_data_0

    .line 1791
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_c

    .line 1604
    :sswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1605
    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_1
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1606
    const/16 v2, 0xaa

    return v2

    .line 1637
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1638
    const/16 v4, 0x60

    const-string v6, "msg.syntax"

    sparse-switch v1, :sswitch_data_1

    goto/16 :goto_9

    .line 1668
    :sswitch_2
    const/4 v3, 0x0

    .line 1669
    .local v3, "escapeVal":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-ge v7, v2, :cond_2

    .line 1670
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v8

    if-ne v8, v4, :cond_1

    .line 1671
    const/4 v3, -0x1

    .line 1672
    goto :goto_3

    .line 1674
    :cond_1
    nop

    .line 1675
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v8

    invoke-static {v8, v3}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v3

    .line 1669
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1678
    .end local v7    # "i":I
    :cond_2
    :goto_3
    if-gez v3, :cond_4

    .line 1679
    if-eqz p1, :cond_3

    .line 1680
    const/4 v0, 0x1

    .line 1681
    goto :goto_0

    .line 1683
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1684
    return v5

    .line 1687
    :cond_4
    move v1, v3

    .line 1688
    goto/16 :goto_9

    .line 1664
    .end local v3    # "escapeVal":I
    :sswitch_3
    const/16 v1, 0xb

    .line 1665
    goto/16 :goto_9

    .line 1692
    :sswitch_4
    const/4 v2, 0x0

    .line 1694
    .local v2, "escapeVal":I
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1696
    :goto_4
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v3

    if-ne v3, v4, :cond_5

    .line 1697
    const/4 v2, -0x1

    .line 1698
    goto :goto_5

    .line 1701
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1702
    if-ne v1, v5, :cond_6

    .line 1703
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1704
    return v5

    .line 1707
    :cond_6
    const/16 v3, 0x7d

    if-ne v1, v3, :cond_b

    .line 1708
    nop

    .line 1713
    :goto_5
    if-ltz v2, :cond_9

    const v3, 0x10ffff

    if-le v2, v3, :cond_7

    goto :goto_6

    .line 1723
    :cond_7
    const v3, 0xffff

    if-le v2, v3, :cond_8

    .line 1724
    invoke-static {v2}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1725
    invoke-static {v2}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1726
    goto/16 :goto_0

    .line 1728
    :cond_8
    move v1, v2

    .line 1729
    goto/16 :goto_9

    .line 1714
    :cond_9
    :goto_6
    if-eqz p1, :cond_a

    .line 1715
    const/4 v0, 0x1

    .line 1716
    goto/16 :goto_0

    .line 1718
    :cond_a
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1719
    return v5

    .line 1710
    :cond_b
    invoke-static {v1, v2}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v2

    goto :goto_4

    .line 1732
    :cond_c
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    const/4 v7, 0x4

    if-ge v3, v7, :cond_e

    .line 1733
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v7

    if-ne v7, v4, :cond_d

    .line 1734
    const/4 v2, -0x1

    .line 1735
    goto :goto_8

    .line 1737
    :cond_d
    nop

    .line 1738
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v7

    invoke-static {v7, v2}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v2

    .line 1732
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1741
    .end local v3    # "i":I
    :cond_e
    :goto_8
    if-gez v2, :cond_10

    .line 1742
    if-eqz p1, :cond_f

    .line 1743
    const/4 v0, 0x1

    .line 1744
    goto/16 :goto_0

    .line 1746
    :cond_f
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1747
    return v5

    .line 1750
    :cond_10
    move v1, v2

    .line 1751
    goto :goto_9

    .line 1661
    .end local v2    # "escapeVal":I
    :sswitch_5
    const/16 v1, 0x9

    .line 1662
    goto :goto_9

    .line 1658
    :sswitch_6
    const/16 v1, 0xd

    .line 1659
    goto :goto_9

    .line 1655
    :sswitch_7
    const/16 v1, 0xa

    .line 1656
    goto :goto_9

    .line 1652
    :sswitch_8
    const/16 v1, 0xc

    .line 1653
    goto :goto_9

    .line 1649
    :sswitch_9
    const/16 v1, 0x8

    .line 1650
    goto :goto_9

    .line 1777
    :sswitch_a
    if-eqz p1, :cond_11

    .line 1778
    const/4 v0, 0x1

    .line 1779
    goto/16 :goto_0

    .line 1781
    :cond_11
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1782
    return v5

    .line 1755
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v2

    .line 1756
    .local v2, "d":I
    const/16 v3, 0x30

    if-lt v2, v3, :cond_13

    const/16 v3, 0x39

    if-gt v2, v3, :cond_13

    .line 1757
    if-eqz p1, :cond_12

    .line 1758
    const/4 v0, 0x1

    .line 1759
    goto/16 :goto_0

    .line 1761
    :cond_12
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1762
    return v5

    .line 1765
    :cond_13
    const/4 v1, 0x0

    .line 1766
    goto :goto_9

    .line 1647
    .end local v2    # "d":I
    :sswitch_c
    goto :goto_9

    .line 1642
    :sswitch_d
    goto/16 :goto_0

    .line 1788
    :goto_9
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1789
    goto :goto_c

    .line 1608
    :sswitch_e
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 1609
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1610
    if-eqz v0, :cond_14

    goto :goto_a

    :cond_14
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_a
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1611
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1612
    const/16 v2, 0xac

    return v2

    .line 1614
    :cond_15
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1615
    goto :goto_c

    .line 1599
    :sswitch_f
    if-eqz v0, :cond_16

    goto :goto_b

    :cond_16
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_b
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1600
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1601
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.unexpected.eof"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1602
    return v5

    .line 1794
    .end local v1    # "c":I
    :goto_c
    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_f
        0x24 -> :sswitch_e
        0x5c -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0xa -> :sswitch_d
        0x22 -> :sswitch_c
        0x27 -> :sswitch_c
        0x30 -> :sswitch_b
        0x31 -> :sswitch_a
        0x32 -> :sswitch_a
        0x33 -> :sswitch_a
        0x34 -> :sswitch_a
        0x35 -> :sswitch_a
        0x36 -> :sswitch_a
        0x37 -> :sswitch_a
        0x38 -> :sswitch_a
        0x39 -> :sswitch_a
        0x5c -> :sswitch_c
        0x62 -> :sswitch_9
        0x66 -> :sswitch_8
        0x6e -> :sswitch_7
        0x72 -> :sswitch_6
        0x74 -> :sswitch_5
        0x75 -> :sswitch_4
        0x76 -> :sswitch_3
        0x78 -> :sswitch_2
        0x2028 -> :sswitch_d
        0x2029 -> :sswitch_d
    .end sparse-switch
.end method

.method tokenToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "token"    # I

    .line 78
    const-string v0, ""

    return-object v0
.end method
