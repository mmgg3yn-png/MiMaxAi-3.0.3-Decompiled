.class public final Lcom/mimax/ai/engine/CobaltClient;
.super Ljava/lang/Object;
.source "CobaltClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/CobaltClient$Status;,
        Lcom/mimax/ai/engine/CobaltClient$Err;,
        Lcom/mimax/ai/engine/CobaltClient$Result;,
        Lcom/mimax/ai/engine/CobaltClient$Item;
    }
.end annotation


# static fields
.field public static final DEFAULT_SERVER:Ljava/lang/String; = "https://rue-cobalt.xenon.zone"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static arabic(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "code"    # Ljava/lang/String;

    .line 170
    if-nez p0, :cond_0

    const-string p0, ""

    .line 171
    :cond_0
    const-string v0, "error.api.link.invalid"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0627\u0644\u0631\u0627\u0628\u0637 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d. \u062a\u0623\u0643\u062f \u0623\u0646\u0647 \u0631\u0627\u0628\u0637 \u0643\u0627\u0645\u0644 \u0644\u0641\u064a\u062f\u064a\u0648 \u0623\u0648 \u0645\u0646\u0634\u0648\u0631"

    return-object v0

    .line 172
    :cond_1
    const-string v0, "error.api.link.unsupported"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "error.api.service.unsupported"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_4

    .line 173
    :cond_2
    const-string v0, "error.api.service.disabled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\u062a\u0645 \u062a\u0639\u0637\u064a\u0644 \u0647\u0630\u0647 \u0627\u0644\u062e\u062f\u0645\u0629 \u0645\u0624\u0642\u062a\u0627\u064b \u0641\u064a \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0

    .line 174
    :cond_3
    const-string v0, "error.api.content.video.live"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u0647\u0630\u0627 \u0628\u062b \u0645\u0628\u0627\u0634\u0631 \u0648\u0644\u0627 \u064a\u0645\u0643\u0646 \u062a\u0646\u0632\u064a\u0644\u0647"

    return-object v0

    .line 175
    :cond_4
    const-string v0, "error.api.content.video.private"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u062e\u0627\u0635 \u0648\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u064a\u0647"

    return-object v0

    .line 176
    :cond_5
    const-string v0, "error.api.content.video.age"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0645\u0642\u064a\u0651\u062f \u0628\u0627\u0644\u0639\u0645\u0631 \u0648\u064a\u062d\u062a\u0627\u062c \u062a\u0633\u062c\u064a\u0644 \u062f\u062e\u0648\u0644"

    return-object v0

    .line 177
    :cond_6
    const-string v0, "error.api.content.video.region"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d \u0641\u064a \u0645\u0646\u0637\u0642\u0629 \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0

    .line 178
    :cond_7
    const-string v0, "error.api.content.video.unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d (\u0645\u062d\u0630\u0648\u0641 \u0623\u0648 \u0645\u0642\u064a\u0651\u062f)"

    return-object v0

    .line 179
    :cond_8
    const-string v0, "error.api.content.too_long"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0623\u0637\u0648\u0644 \u0645\u0646 \u0627\u0644\u062d\u062f \u0627\u0644\u0630\u064a \u064a\u0633\u0645\u062d \u0628\u0647 \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0

    .line 180
    :cond_9
    const-string v0, "error.api.content.post.private"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "\u0627\u0644\u0645\u0646\u0634\u0648\u0631 \u062e\u0627\u0635"

    return-object v0

    .line 181
    :cond_a
    const-string v0, "error.api.content.post.age"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "\u0627\u0644\u0645\u0646\u0634\u0648\u0631 \u0645\u0642\u064a\u0651\u062f \u0628\u0627\u0644\u0639\u0645\u0631"

    return-object v0

    .line 182
    :cond_b
    const-string v0, "error.api.content.post.unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "\u0627\u0644\u0645\u0646\u0634\u0648\u0631 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    return-object v0

    .line 183
    :cond_c
    const-string v0, "error.api.fetch.empty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "\u0644\u0645 \u064a\u062c\u062f \u0627\u0644\u062e\u0627\u062f\u0645 \u0623\u064a \u0648\u0633\u0627\u0626\u0637 \u0642\u0627\u0628\u0644\u0629 \u0644\u0644\u062a\u0646\u0632\u064a\u0644 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0631\u0627\u0628\u0637"

    return-object v0

    .line 184
    :cond_d
    const-string v0, "error.api.fetch.rate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "\u0627\u0644\u062e\u062f\u0645\u0629 \u0627\u0644\u0645\u0635\u062f\u0631 \u062a\u062d\u062f\u0651 \u0637\u0644\u0628\u0627\u062a \u0627\u0644\u062e\u0627\u062f\u0645 \u062d\u0627\u0644\u064a\u0627\u064b\u060c \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    return-object v0

    .line 185
    :cond_e
    const-string v0, "error.api.fetch.critical"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "error.api.fetch.fail"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto/16 :goto_3

    .line 186
    :cond_f
    const-string v0, "error.api.rate_exceeded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "\u062a\u062c\u0627\u0648\u0632\u062a \u062d\u062f \u0627\u0644\u0637\u0644\u0628\u0627\u062a \u0627\u0644\u0645\u0633\u0645\u0648\u062d. \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u0627\u064b \u062b\u0645 \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629"

    return-object v0

    .line 187
    :cond_10
    const-string v0, "error.api.capacity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "\u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0645\u062a\u0644\u0626 \u062d\u0627\u0644\u064a\u0627\u064b. \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    return-object v0

    .line 188
    :cond_11
    const-string v0, "error.api.auth.key.missing"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "error.api.auth.jwt.missing"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_2

    .line 189
    :cond_12
    const-string v0, "error.api.auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0647\u0648\u064a\u0629 \u0639\u0644\u0649 \u0627\u0644\u062e\u0627\u062f\u0645 (\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0623\u0648 \u063a\u064a\u0631 \u0645\u0633\u0645\u0648\u062d)"

    return-object v0

    .line 190
    :cond_13
    const-string v0, "error.api.youtube.login"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "\u064a\u0648\u062a\u064a\u0648\u0628 \u0637\u0644\u0628 \u062a\u0633\u062c\u064a\u0644 \u062f\u062e\u0648\u0644 \u0645\u0646 \u0627\u0644\u062e\u0627\u062f\u0645 \u0644\u0647\u0630\u0627 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    return-object v0

    .line 191
    :cond_14
    const-string v0, "error.api.youtube"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "\u062a\u0639\u0630\u0631 \u0639\u0644\u0649 \u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0639\u0627\u0644\u062c\u0629 \u0647\u0630\u0627 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0645\u0646 \u064a\u0648\u062a\u064a\u0648\u0628 \u062d\u0627\u0644\u064a\u0627\u064b"

    return-object v0

    .line 192
    :cond_15
    const-string v0, "error.api.invalid_body"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "error.api.header"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_1

    .line 193
    :cond_16
    const-string v0, "error.api.generic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0639\u0627\u0645 \u0641\u064a \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0

    .line 194
    :cond_17
    const-string v0, "error.api.unknown_response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "\u0627\u0644\u062e\u062f\u0645\u0629 \u0627\u0644\u0645\u0635\u062f\u0631 \u0623\u0639\u0627\u062f\u062a \u0631\u062f\u0651\u0627\u064b \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639"

    return-object v0

    .line 195
    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0631\u0641\u0636 \u0627\u0644\u062e\u0627\u062f\u0645 \u0627\u0644\u0637\u0644\u0628: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "\u0628\u0644\u0627 \u0631\u0645\u0632 \u062e\u0637\u0623"

    goto :goto_0

    :cond_19
    move-object v1, p0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 192
    :cond_1a
    :goto_1
    const-string v0, "\u0637\u0644\u0628 \u063a\u064a\u0631 \u0645\u062a\u0648\u0627\u0641\u0642 \u0645\u0639 \u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062e\u0627\u062f\u0645. \u062d\u062f\u0651\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0623\u0648 \u063a\u064a\u0651\u0631 \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0

    .line 188
    :cond_1b
    :goto_2
    const-string v0, "\u0647\u0630\u0627 \u0627\u0644\u062e\u0627\u062f\u0645 \u064a\u062a\u0637\u0644\u0628 \u0645\u0641\u062a\u0627\u062d API. \u0623\u0636\u0641\u0647 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u062e\u0627\u062f\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    return-object v0

    .line 185
    :cond_1c
    :goto_3
    const-string v0, "\u0641\u0634\u0644 \u0627\u0644\u062e\u0627\u062f\u0645 \u0641\u064a \u062c\u0644\u0628 \u0627\u0644\u0648\u0633\u0627\u0626\u0637 \u0645\u0646 \u0627\u0644\u0645\u0648\u0642\u0639 \u0627\u0644\u0645\u0635\u062f\u0631. \u062c\u0631\u0651\u0628 \u0644\u0627\u062d\u0642\u0627\u064b"

    return-object v0

    .line 172
    :cond_1d
    :goto_4
    const-string v0, "\u0647\u0630\u0627 \u0627\u0644\u0645\u0648\u0642\u0639 \u0623\u0648 \u0646\u0648\u0639 \u0627\u0644\u0631\u0627\u0628\u0637 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u062e\u0627\u062f\u0645"

    return-object v0
.end method

.method static esc(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "s"    # Ljava/lang/String;

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .local v0, "b":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x22

    if-ge v3, v2, :cond_3

    aget-char v5, v1, v3

    .line 100
    .local v5, "c":C
    const/16 v6, 0x5c

    if-eq v5, v4, :cond_2

    if-ne v5, v6, :cond_0

    goto :goto_1

    .line 101
    :cond_0
    const/16 v4, 0x20

    if-ge v5, v4, :cond_1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "\\u%04x"

    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 102
    :cond_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 100
    :cond_2
    :goto_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 99
    .end local v5    # "c":C
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 104
    :cond_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "base"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    if-nez p0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 41
    .local v0, "b":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 42
    const-string v1, "(?i)https?://.+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 43
    :cond_1
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v1, v0

    goto :goto_1

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1

    .line 43
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0631\u0627\u0628\u0637 \u0627\u0644\u062e\u0627\u062f\u0645 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 41
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u0644\u0645 \u064a\u064f\u062d\u062f\u064e\u0651\u062f \u0631\u0627\u0628\u0637 \u062e\u0627\u062f\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static read(Ljava/net/HttpURLConnection;I)Ljava/lang/String;
    .locals 8
    .param p0, "c"    # Ljava/net/HttpURLConnection;
    .param p1, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    const/16 v0, 0x190

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 49
    .local v0, "in":Ljava/io/InputStream;
    :goto_0
    if-nez v0, :cond_1

    const-string v1, ""

    return-object v1

    .line 50
    :cond_1
    move-object v1, v0

    .line 51
    .local v1, "i":Ljava/io/InputStream;
    :try_start_0
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    .local v2, "o":Ljava/io/ByteArrayOutputStream;
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 54
    .local v3, "b":[B
    :goto_1
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_2

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const/high16 v6, 0x400000

    if-ge v4, v6, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 55
    :cond_2
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 55
    :cond_3
    return-object v4

    .line 50
    .end local v2    # "o":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "b":[B
    .end local v5    # "n":I
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_4

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v2
.end method

.method public static resolve(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimax/ai/engine/CobaltClient$Result;
    .locals 16
    .param p0, "base"    # Ljava/lang/String;
    .param p1, "link"    # Ljava/lang/String;
    .param p2, "apiKey"    # Ljava/lang/String;
    .param p3, "quality"    # Ljava/lang/String;
    .param p4, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    move-object/from16 v1, p2

    const-string v2, "net"

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/CobaltClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 110
    .local v3, "url":Ljava/lang/String;
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 111
    .local v4, "c":Ljava/net/HttpURLConnection;
    const-string v0, "POST"

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 112
    const/16 v0, 0x3a98

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 113
    const v0, 0xea60

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 114
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 115
    const-string v0, "Accept"

    const-string v5, "application/json"

    invoke-virtual {v4, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string v0, "Content-Type"

    invoke-virtual {v4, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string v0, "User-Agent"

    const-string v5, "MiMaxAi"

    invoke-virtual {v4, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    if-eqz v1, :cond_0

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Api-Key "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "Authorization"

    invoke-virtual {v4, v5, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"url\":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Lcom/mimax/ai/engine/CobaltClient;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",\"videoQuality\":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p3, :cond_1

    const-string v5, "1080"

    goto :goto_0

    :cond_1
    move-object/from16 v5, p3

    :goto_0
    invoke-static {v5}, Lcom/mimax/ai/engine/CobaltClient;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",\"downloadMode\":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 120
    if-nez p4, :cond_2

    const-string v5, "auto"

    goto :goto_1

    :cond_2
    move-object/from16 v5, p4

    :goto_1
    invoke-static {v5}, Lcom/mimax/ai/engine/CobaltClient;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",\"filenameStyle\":\"basic\"}"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 124
    .local v5, "body":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v6, v0

    .local v6, "o":Ljava/io/OutputStream;
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_3

    :try_start_2
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 125
    .end local v6    # "o":Ljava/io/OutputStream;
    :cond_3
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v6, v0

    .line 126
    .local v6, "code":I
    invoke-static {v4, v6}, Lcom/mimax/ai/engine/CobaltClient;->read(Ljava/net/HttpURLConnection;I)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v2, v0

    .line 130
    .local v2, "resp":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 132
    :try_start_3
    invoke-static {v2}, Lcom/mimax/ai/engine/MiniJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/engine/MiniJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .local v0, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    goto :goto_2

    .end local v0    # "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    const/4 v7, 0x0

    move-object v0, v7

    .line 133
    .local v0, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_2
    const-string v7, "bad_response"

    if-nez v0, :cond_6

    .line 134
    const/16 v8, 0x191

    if-eq v6, v8, :cond_5

    const/16 v8, 0x193

    if-eq v6, v8, :cond_5

    .line 135
    const/16 v8, 0x1ad

    if-ne v6, v8, :cond_4

    new-instance v7, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v8, "rate"

    const-string v9, "\u0627\u0644\u062e\u0627\u062f\u0645 \u064a\u062d\u062f\u0651 \u0627\u0644\u0637\u0644\u0628\u0627\u062a \u062d\u0627\u0644\u064a\u0627\u064b\u060c \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    invoke-direct {v7, v8, v9}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v7

    .line 136
    :cond_4
    new-instance v8, Lcom/mimax/ai/engine/CobaltClient$Err;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0631\u062f\u0651 \u063a\u064a\u0631 \u0645\u0641\u0647\u0648\u0645 \u0645\u0646 \u0627\u0644\u062e\u0627\u062f\u0645 (HTTP "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v7, v9}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v8

    .line 134
    :cond_5
    new-instance v7, Lcom/mimax/ai/engine/CobaltClient$Err;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0627\u0644\u062e\u0627\u062f\u0645 \u064a\u0631\u0641\u0636 \u0627\u0644\u0637\u0644\u0628 (HTTP "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "): \u0642\u062f \u064a\u062a\u0637\u0644\u0628 \u0645\u0641\u062a\u0627\u062d API \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "auth"

    invoke-direct {v7, v9, v8}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v7

    .line 138
    :cond_6
    const-string v8, "status"

    invoke-static {v0, v8}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 139
    .local v8, "st":Ljava/lang/String;
    new-instance v9, Lcom/mimax/ai/engine/CobaltClient$Result;

    invoke-direct {v9}, Lcom/mimax/ai/engine/CobaltClient$Result;-><init>()V

    .line 140
    .local v9, "r":Lcom/mimax/ai/engine/CobaltClient$Result;
    const-string v10, "tunnel"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "url"

    if-nez v10, :cond_13

    const-string v10, "redirect"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    goto/16 :goto_8

    .line 145
    :cond_7
    const-string v10, "picker"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 146
    iput-object v10, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->kind:Ljava/lang/String;

    const-string v12, "audio"

    invoke-static {v0, v12}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->audio:Ljava/lang/String;

    .line 147
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lcom/mimax/ai/engine/MiniJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 148
    .local v10, "pl":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    if-eqz v10, :cond_a

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 149
    .local v13, "o":Ljava/lang/Object;
    invoke-static {v13}, Lcom/mimax/ai/engine/MiniJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v14

    .line 150
    .local v14, "im":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    if-eqz v14, :cond_9

    invoke-static {v14, v11}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_8

    goto :goto_3

    .line 151
    :cond_8
    new-instance v15, Lcom/mimax/ai/engine/CobaltClient$Item;

    invoke-direct {v15}, Lcom/mimax/ai/engine/CobaltClient$Item;-><init>()V

    .line 152
    .local v15, "it":Lcom/mimax/ai/engine/CobaltClient$Item;
    const-string v1, "type"

    invoke-static {v14, v1}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/mimax/ai/engine/CobaltClient$Item;->type:Ljava/lang/String;

    invoke-static {v14, v11}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/mimax/ai/engine/CobaltClient$Item;->url:Ljava/lang/String;

    .line 153
    iget-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->picker:Ljava/util/List;

    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    .end local v13    # "o":Ljava/lang/Object;
    .end local v14    # "im":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v15    # "it":Lcom/mimax/ai/engine/CobaltClient$Item;
    move-object/from16 v1, p2

    goto :goto_3

    .line 150
    .restart local v13    # "o":Ljava/lang/Object;
    .restart local v14    # "im":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_9
    move-object/from16 v1, p2

    goto :goto_3

    .line 155
    .end local v13    # "o":Ljava/lang/Object;
    .end local v14    # "im":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_a
    iget-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->picker:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->audio:Ljava/lang/String;

    if-eqz v1, :cond_b

    goto :goto_4

    :cond_b
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v11, "\u0631\u062f\u0651 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0642\u0627\u0626\u0645\u0629 \u0627\u062e\u062a\u064a\u0627\u0631 \u0641\u0627\u0631\u063a\u0629"

    invoke-direct {v1, v7, v11}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    .line 156
    :cond_c
    :goto_4
    return-object v9

    .line 158
    .end local v10    # "pl":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_d
    const-string v1, "local-processing"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    .line 160
    const-string v1, "error"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11

    .line 161
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/mimax/ai/engine/MiniJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 162
    .local v1, "em":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "unknown"

    if-nez v1, :cond_e

    move-object v10, v7

    goto :goto_5

    :cond_e
    const-string v10, "code"

    invoke-static {v1, v10}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 163
    .local v10, "ec":Ljava/lang/String;
    :goto_5
    new-instance v11, Lcom/mimax/ai/engine/CobaltClient$Err;

    if-nez v10, :cond_f

    goto :goto_6

    :cond_f
    move-object v7, v10

    :goto_6
    if-nez v10, :cond_10

    const-string v12, ""

    goto :goto_7

    :cond_10
    move-object v12, v10

    :goto_7
    invoke-static {v12}, Lcom/mimax/ai/engine/CobaltClient;->arabic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v7, v12}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v11

    .line 165
    .end local v1    # "em":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v10    # "ec":Ljava/lang/String;
    :cond_11
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0631\u062f\u0651 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u062d\u0627\u0644\u0629 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641\u0629: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v7, v10}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    .line 159
    :cond_12
    new-instance v7, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v10, "\u0647\u0630\u0627 \u0627\u0644\u0631\u0627\u0628\u0637 \u064a\u062a\u0637\u0644\u0628 \u0645\u0639\u0627\u0644\u062c\u0629 \u0645\u062d\u0644\u064a\u0629 \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643 (\u062f\u0645\u062c \u0635\u0648\u062a \u0648\u0641\u064a\u062f\u064a\u0648) \u0648\u0647\u064a \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631. \u062c\u0631\u0651\u0628 \u062c\u0648\u062f\u0629 \u0623\u0642\u0644 \u0623\u0648 \u0648\u0636\u0639 \u00ab\u0635\u0648\u062a \u0641\u0642\u0637\u00bb."

    invoke-direct {v7, v1, v10}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v7

    .line 141
    :cond_13
    :goto_8
    iput-object v8, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->kind:Ljava/lang/String;

    invoke-static {v0, v11}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->url:Ljava/lang/String;

    const-string v1, "filename"

    invoke-static {v0, v1}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->filename:Ljava/lang/String;

    .line 142
    iget-object v1, v9, Lcom/mimax/ai/engine/CobaltClient$Result;->url:Ljava/lang/String;

    if-eqz v1, :cond_14

    .line 143
    return-object v9

    .line 142
    :cond_14
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v10, "\u0631\u062f\u0651 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0644\u0627 \u0631\u0627\u0628\u0637 \u062a\u0646\u0632\u064a\u0644"

    invoke-direct {v1, v7, v10}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    .line 124
    .end local v0    # "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v2    # "resp":Ljava/lang/String;
    .end local v8    # "st":Ljava/lang/String;
    .end local v9    # "r":Lcom/mimax/ai/engine/CobaltClient$Result;
    .local v6, "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_15

    :try_start_4
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v7, v0

    :try_start_5
    invoke-virtual {v1, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "url":Ljava/lang/String;
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .end local v5    # "body":Ljava/lang/String;
    .end local p0    # "base":Ljava/lang/String;
    .end local p1    # "link":Ljava/lang/String;
    .end local p2    # "apiKey":Ljava/lang/String;
    .end local p3    # "quality":Ljava/lang/String;
    .end local p4    # "mode":Ljava/lang/String;
    :cond_15
    :goto_9
    throw v1
    :try_end_5
    .catch Ljava/net/UnknownHostException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 130
    .end local v6    # "o":Ljava/io/OutputStream;
    .restart local v3    # "url":Ljava/lang/String;
    .restart local v4    # "c":Ljava/net/HttpURLConnection;
    .restart local v5    # "body":Ljava/lang/String;
    .restart local p0    # "base":Ljava/lang/String;
    .restart local p1    # "link":Ljava/lang/String;
    .restart local p2    # "apiKey":Ljava/lang/String;
    .restart local p3    # "quality":Ljava/lang/String;
    .restart local p4    # "mode":Ljava/lang/String;
    :catchall_2
    move-exception v0

    goto :goto_a

    .line 129
    :catch_1
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    :try_start_6
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v2, v6}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v3    # "url":Ljava/lang/String;
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .end local v5    # "body":Ljava/lang/String;
    .end local p0    # "base":Ljava/lang/String;
    .end local p1    # "link":Ljava/lang/String;
    .end local p2    # "apiKey":Ljava/lang/String;
    .end local p3    # "quality":Ljava/lang/String;
    .end local p4    # "mode":Ljava/lang/String;
    throw v1

    .line 128
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v3    # "url":Ljava/lang/String;
    .restart local v4    # "c":Ljava/net/HttpURLConnection;
    .restart local v5    # "body":Ljava/lang/String;
    .restart local p0    # "base":Ljava/lang/String;
    .restart local p1    # "link":Ljava/lang/String;
    .restart local p2    # "apiKey":Ljava/lang/String;
    .restart local p3    # "quality":Ljava/lang/String;
    .restart local p4    # "mode":Ljava/lang/String;
    :catch_2
    move-exception v0

    .local v0, "e":Ljava/net/SocketTimeoutException;
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v2, "timeout"

    const-string v6, "\u0627\u0646\u062a\u0647\u062a \u0645\u0647\u0644\u0629 \u0627\u0644\u062e\u0627\u062f\u0645. \u0642\u062f \u064a\u0643\u0648\u0646 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0637\u0648\u064a\u0644\u0627\u064b \u0623\u0648 \u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0632\u062f\u062d\u0645\u0627\u064b"

    invoke-direct {v1, v2, v6}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v3    # "url":Ljava/lang/String;
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .end local v5    # "body":Ljava/lang/String;
    .end local p0    # "base":Ljava/lang/String;
    .end local p1    # "link":Ljava/lang/String;
    .end local p2    # "apiKey":Ljava/lang/String;
    .end local p3    # "quality":Ljava/lang/String;
    .end local p4    # "mode":Ljava/lang/String;
    throw v1

    .line 127
    .end local v0    # "e":Ljava/net/SocketTimeoutException;
    .restart local v3    # "url":Ljava/lang/String;
    .restart local v4    # "c":Ljava/net/HttpURLConnection;
    .restart local v5    # "body":Ljava/lang/String;
    .restart local p0    # "base":Ljava/lang/String;
    .restart local p1    # "link":Ljava/lang/String;
    .restart local p2    # "apiKey":Ljava/lang/String;
    .restart local p3    # "quality":Ljava/lang/String;
    .restart local p4    # "mode":Ljava/lang/String;
    :catch_3
    move-exception v0

    .local v0, "e":Ljava/net/UnknownHostException;
    new-instance v1, Lcom/mimax/ai/engine/CobaltClient$Err;

    const-string v6, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0627\u0644\u062e\u0627\u062f\u0645 (\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0631\u0627\u0628\u0637 \u0648\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a)"

    invoke-direct {v1, v2, v6}, Lcom/mimax/ai/engine/CobaltClient$Err;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v3    # "url":Ljava/lang/String;
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .end local v5    # "body":Ljava/lang/String;
    .end local p0    # "base":Ljava/lang/String;
    .end local p1    # "link":Ljava/lang/String;
    .end local p2    # "apiKey":Ljava/lang/String;
    .end local p3    # "quality":Ljava/lang/String;
    .end local p4    # "mode":Ljava/lang/String;
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 130
    .end local v0    # "e":Ljava/net/UnknownHostException;
    .restart local v3    # "url":Ljava/lang/String;
    .restart local v4    # "c":Ljava/net/HttpURLConnection;
    .restart local v5    # "body":Ljava/lang/String;
    .restart local p0    # "base":Ljava/lang/String;
    .restart local p1    # "link":Ljava/lang/String;
    .restart local p2    # "apiKey":Ljava/lang/String;
    .restart local p3    # "quality":Ljava/lang/String;
    .restart local p4    # "mode":Ljava/lang/String;
    :goto_a
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method public static status(Ljava/lang/String;I)Lcom/mimax/ai/engine/CobaltClient$Status;
    .locals 14
    .param p0, "base"    # Ljava/lang/String;
    .param p1, "timeoutMs"    # I

    .line 61
    new-instance v0, Lcom/mimax/ai/engine/CobaltClient$Status;

    invoke-direct {v0}, Lcom/mimax/ai/engine/CobaltClient$Status;-><init>()V

    .line 62
    .local v0, "s":Lcom/mimax/ai/engine/CobaltClient$Status;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 64
    .local v1, "t0":J
    :try_start_0
    invoke-static {p0}, Lcom/mimax/ai/engine/CobaltClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 65
    .local v3, "url":Ljava/lang/String;
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 66
    .local v4, "c":Ljava/net/HttpURLConnection;
    invoke-virtual {v4, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 67
    invoke-virtual {v4, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 68
    const-string v5, "Accept"

    const-string v6, "application/json"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v5, "User-Agent"

    const-string v6, "MiMaxAi"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 71
    :try_start_1
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 72
    .local v5, "code":I
    invoke-static {v4, v5}, Lcom/mimax/ai/engine/CobaltClient;->read(Ljava/net/HttpURLConnection;I)Ljava/lang/String;

    move-result-object v6

    .line 73
    .local v6, "body":Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v1

    iput-wide v7, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->ms:J

    .line 74
    const/16 v7, 0x191

    if-eq v5, v7, :cond_7

    const/16 v7, 0x193

    if-ne v5, v7, :cond_0

    goto/16 :goto_3

    .line 75
    :cond_0
    const/16 v7, 0x1ad

    if-ne v5, v7, :cond_1

    const-string v7, "\u0627\u0644\u062e\u0627\u062f\u0645 \u064a\u062d\u062f\u0651 \u0627\u0644\u0637\u0644\u0628\u0627\u062a \u062d\u0627\u0644\u064a\u0627\u064b (HTTP 429)\u060c \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    iput-object v7, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    :try_start_2
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 75
    return-object v0

    .line 76
    :cond_1
    const/16 v7, 0x1f4

    const-string v8, ")"

    if-lt v5, v7, :cond_2

    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u062e\u0627\u062f\u0645 (HTTP "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 88
    :try_start_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 76
    return-object v0

    .line 77
    :cond_2
    const/16 v7, 0xc8

    if-eq v5, v7, :cond_3

    :try_start_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0631\u062f\u0651 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639 (HTTP "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 88
    :try_start_6
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    .line 77
    return-object v0

    .line 79
    :cond_3
    :try_start_7
    invoke-static {v6}, Lcom/mimax/ai/engine/MiniJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/mimax/ai/engine/MiniJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .local v7, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    goto :goto_0

    .end local v7    # "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :catch_0
    move-exception v7

    .local v7, "e":Ljava/io/IOException;
    const/4 v8, 0x0

    move-object v7, v8

    .line 80
    .local v7, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    if-nez v7, :cond_4

    const/4 v8, 0x0

    goto :goto_1

    :cond_4
    :try_start_8
    const-string v8, "cobalt"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Lcom/mimax/ai/engine/MiniJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    .line 81
    .local v8, "cb":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_1
    if-nez v8, :cond_5

    const-string v9, "\u0627\u0644\u0631\u062f \u0644\u064a\u0633 \u0645\u0646 \u062e\u0627\u062f\u0645 Cobalt (\u0644\u0627 \u064a\u062d\u062a\u0648\u064a \u0643\u0627\u0626\u0646 cobalt)"

    iput-object v9, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 88
    :try_start_9
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catch Ljava/net/UnknownHostException; {:try_start_9 .. :try_end_9} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    .line 81
    return-object v0

    .line 82
    :cond_5
    const/4 v9, 0x1

    :try_start_a
    iput-boolean v9, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->online:Z

    .line 83
    const-string v9, "version"

    invoke-static {v8, v9}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->version:Ljava/lang/String;

    .line 84
    const-string v9, "url"

    invoke-static {v8, v9}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->url:Ljava/lang/String;

    .line 85
    const-string v9, "services"

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcom/mimax/ai/engine/MiniJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 86
    .local v9, "sv":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    if-eqz v9, :cond_6

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "o":Ljava/lang/Object;
    iget-object v12, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->services:Ljava/util/List;

    invoke-static {v11}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_2

    .line 87
    .end local v11    # "o":Ljava/lang/Object;
    :cond_6
    nop

    .line 88
    :try_start_b
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catch Ljava/net/UnknownHostException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_b .. :try_end_b} :catch_2
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1

    .line 87
    return-object v0

    .line 74
    .end local v7    # "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v8    # "cb":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v9    # "sv":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_7
    :goto_3
    :try_start_c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0627\u0644\u062e\u0627\u062f\u0645 \u064a\u0631\u0641\u0636 \u0627\u0644\u0637\u0644\u0628 (HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "): \u0642\u062f \u064a\u062a\u0637\u0644\u0628 \u0645\u0641\u062a\u0627\u062d\u0627\u064b \u0623\u0648 \u064a\u0645\u0646\u0639 \u0647\u0630\u0627 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 88
    :try_start_d
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 74
    return-object v0

    .line 88
    .end local v5    # "code":I
    .end local v6    # "body":Ljava/lang/String;
    :catchall_0
    move-exception v5

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "s":Lcom/mimax/ai/engine/CobaltClient$Status;
    .end local v1    # "t0":J
    .end local p0    # "base":Ljava/lang/String;
    .end local p1    # "timeoutMs":I
    throw v5
    :try_end_d
    .catch Ljava/net/UnknownHostException; {:try_start_d .. :try_end_d} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_d .. :try_end_d} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_d .. :try_end_d} :catch_2
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_1

    .line 92
    .end local v3    # "url":Ljava/lang/String;
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .restart local v0    # "s":Lcom/mimax/ai/engine/CobaltClient$Status;
    .restart local v1    # "t0":J
    .restart local p0    # "base":Ljava/lang/String;
    .restart local p1    # "timeoutMs":I
    :catch_1
    move-exception v3

    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_8

    const-string v4, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645"

    goto :goto_4

    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_4
    iput-object v4, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;

    goto :goto_6

    .line 91
    .end local v3    # "e":Ljava/io/IOException;
    :catch_2
    move-exception v3

    .local v3, "e":Ljavax/net/ssl/SSLException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0641\u0634\u0644 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0622\u0645\u0646 (SSL): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljavax/net/ssl/SSLException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;

    .end local v3    # "e":Ljavax/net/ssl/SSLException;
    goto :goto_5

    .line 90
    :catch_3
    move-exception v3

    .local v3, "e":Ljava/net/SocketTimeoutException;
    const-string v4, "\u0627\u0646\u062a\u0647\u062a \u0645\u0647\u0644\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645"

    iput-object v4, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;

    .end local v3    # "e":Ljava/net/SocketTimeoutException;
    goto :goto_5

    .line 89
    :catch_4
    move-exception v3

    .local v3, "e":Ljava/net/UnknownHostException;
    const-string v4, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0627\u0644\u062e\u0627\u062f\u0645 (\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0631\u0627\u0628\u0637 \u0648\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a)"

    iput-object v4, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->error:Ljava/lang/String;

    .line 92
    .end local v3    # "e":Ljava/net/UnknownHostException;
    :goto_5
    nop

    .line 93
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    iput-wide v3, v0, Lcom/mimax/ai/engine/CobaltClient$Status;->ms:J

    .line 94
    return-object v0
.end method
