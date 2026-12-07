.class public Lcom/mimax/ai/Md;
.super Ljava/lang/Object;
.source "Md.java"


# static fields
.field static final INLINE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    const-string v0, "\\*\\*([^*\\n]+)\\*\\*|`([^`\\n]+)`"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/Md;->INLINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V
    .locals 5
    .param p0, "out"    # Landroid/text/SpannableStringBuilder;
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "codeBg"    # I

    .line 55
    sget-object v0, Lcom/mimax/ai/Md;->INLINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 56
    .local v0, "m":Ljava/util/regex/Matcher;
    const/4 v1, 0x0

    .line 57
    .local v1, "pos":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 58
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    invoke-virtual {p0, p1, v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;

    .line 59
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    .line 60
    .local v2, "st":I
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 61
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 62
    new-instance v4, Landroid/text/style/StyleSpan;

    invoke-direct {v4, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {p0, v4, v2}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_1

    .line 64
    :cond_0
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 65
    new-instance v3, Landroid/text/style/TypefaceSpan;

    const-string v4, "monospace"

    invoke-direct {v3, v4}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v3, v2}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 66
    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    invoke-direct {v3, p2}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-static {p0, v3, v2}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 68
    :goto_1
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    .line 69
    .end local v2    # "st":I
    goto :goto_0

    .line 70
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, p1, v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;

    .line 71
    return-void
.end method

.method public static render(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .locals 12
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "codeBg"    # I

    .line 18
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 19
    .local v0, "out":Landroid/text/SpannableStringBuilder;
    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 20
    .local v1, "lines":[Ljava/lang/String;
    const/4 v2, 0x0

    .line 21
    .local v2, "code":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_7

    .line 22
    aget-object v4, v1, v3

    .line 23
    .local v4, "ln":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "```"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    move v2, v6

    goto/16 :goto_4

    .line 24
    :cond_1
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 25
    .local v5, "start":I
    if-eqz v2, :cond_2

    .line 26
    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 27
    new-instance v7, Landroid/text/style/TypefaceSpan;

    const-string v8, "monospace"

    invoke-direct {v7, v8}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v7, v5}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 28
    new-instance v7, Landroid/text/style/BackgroundColorSpan;

    invoke-direct {v7, p1}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-static {v0, v7, v5}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 29
    new-instance v7, Landroid/text/style/RelativeSizeSpan;

    const v8, 0x3f666666    # 0.9f

    invoke-direct {v7, v8}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v0, v7, v5}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_3

    .line 31
    :cond_2
    move-object v7, v4

    .line 32
    .local v7, "t":Ljava/lang/String;
    const/4 v8, 0x0

    .line 33
    .local v8, "head":Z
    const-string v9, "^#{1,4}\\s+.*"

    invoke-virtual {v7, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    const-string v10, ""

    if-eqz v9, :cond_3

    .line 34
    const-string v9, "^#{1,4}\\s+"

    invoke-virtual {v7, v9, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 35
    const/4 v8, 0x1

    goto :goto_2

    .line 36
    :cond_3
    const-string v9, "^\\s*[-*\u2022]\\s+.*"

    invoke-virtual {v7, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 37
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u2022 "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "^\\s*[-*\u2022]\\s+"

    invoke-virtual {v7, v11, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 39
    :cond_4
    :goto_2
    invoke-static {v0, v7, p1}, Lcom/mimax/ai/Md;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    .line 40
    if-eqz v8, :cond_5

    .line 41
    new-instance v9, Landroid/text/style/StyleSpan;

    invoke-direct {v9, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v0, v9, v5}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 42
    new-instance v9, Landroid/text/style/RelativeSizeSpan;

    const v10, 0x3f8f5c29    # 1.12f

    invoke-direct {v9, v10}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v0, v9, v5}, Lcom/mimax/ai/Md;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 45
    .end local v7    # "t":Ljava/lang/String;
    .end local v8    # "head":Z
    :cond_5
    :goto_3
    array-length v7, v1

    sub-int/2addr v7, v6

    if-ge v3, v7, :cond_6

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 21
    .end local v4    # "ln":Ljava/lang/String;
    .end local v5    # "start":I
    :cond_6
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 47
    .end local v3    # "i":I
    :cond_7
    return-object v0
.end method

.method static span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V
    .locals 2
    .param p0, "sb"    # Landroid/text/SpannableStringBuilder;
    .param p1, "what"    # Ljava/lang/Object;
    .param p2, "start"    # I

    .line 51
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-le v0, p2, :cond_0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 52
    :cond_0
    return-void
.end method
