.class public final Lcom/mimax/ai/Theme;
.super Ljava/lang/Object;
.source "Theme.java"


# static fields
.field public static final ALL:[Lcom/mimax/ai/Theme;


# instance fields
.field public final ac:I

.field public final base:I

.field public final blobs:[I

.field public final dark:Z

.field public final descAr:Ljava/lang/String;

.field public final er:I

.field public final glow:F

.field public final id:Ljava/lang/String;

.field public final line:I

.field public final mut:I

.field public final nameAr:Ljava/lang/String;

.field public final surface:I

.field public final surface2:I

.field public final tx:I


# direct methods
.method static constructor <clinit>()V
    .locals 46

    .line 18
    new-instance v15, Lcom/mimax/ai/Theme;

    const v0, -0xb5d5e8

    const v1, -0xe0c5b6

    const v2, -0x94cbf0

    const v3, -0xd4ccbe

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v14

    const-string v1, "basic"

    const-string v2, "\u0627\u0644\u0623\u0633\u0627\u0633\u064a"

    const-string v3, "\u0631\u0645\u0627\u062f\u064a \u062f\u0627\u0643\u0646 \u0645\u0639 \u0628\u0631\u062a\u0642\u0627\u0644\u064a \u2014 \u0645\u062b\u0644 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0623\u0648\u0644\u0649"

    const/4 v4, 0x1

    const v5, -0xeae8e6

    const v6, -0xe0ddda

    const v7, -0xd5d1cc

    const v8, -0xccc7c1

    const v9, -0x13100d

    const v10, -0x675e53

    const v11, -0x9600

    const v12, -0x9495

    const v13, 0x3f333333    # 0.7f

    move-object v0, v15

    invoke-direct/range {v0 .. v14}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    new-instance v1, Lcom/mimax/ai/Theme;

    const v0, -0xedc5c6

    const v2, -0xe5e5e6

    const v3, -0xe4d5b6

    const v4, -0xd5e4b6

    filled-new-array {v3, v4, v0, v2}, [I

    move-result-object v30

    const-string v17, "amoled"

    const-string v18, "\u0623\u0633\u0648\u062f \u0646\u0642\u064a"

    const-string v19, "AMOLED: \u062e\u0644\u0641\u064a\u0629 \u0633\u0648\u062f\u0627\u0621 \u0643\u0627\u0645\u0644\u0629"

    const/16 v20, 0x1

    const/high16 v21, -0x1000000

    const v22, -0xf2f2f0

    const v23, -0xe7e7e4

    const v24, -0xd9d9d5

    const v25, -0x121210

    const v26, -0x717168

    const v27, -0x754b08

    const v28, -0xd747e

    const v29, 0x3ecccccd    # 0.4f

    move-object/from16 v16, v1

    invoke-direct/range {v16 .. v30}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    new-instance v2, Lcom/mimax/ai/Theme;

    const v0, -0xd5c1ae

    const v3, -0xb89f91

    const v4, -0xd0b59d

    const v5, -0xc5b1a2

    filled-new-array {v4, v5, v0, v3}, [I

    move-result-object v45

    const-string v32, "slate"

    const-string v33, "\u0627\u0644\u0636\u0628\u0627\u0628"

    const-string v34, "\u0631\u0645\u0627\u062f\u064a \u0645\u0632\u0631\u0642 \u0647\u0627\u062f\u0626"

    const/16 v35, 0x1

    const v36, -0xeee9e4

    const v37, -0xe5ded7

    const v38, -0xdcd3ca

    const v39, -0xd0c5ba

    const v40, -0x19140f

    const v41, -0x706253

    const v42, -0x805937

    const v43, -0x1a8c8d

    const/high16 v44, 0x3f400000    # 0.75f

    move-object/from16 v31, v2

    invoke-direct/range {v31 .. v45}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    new-instance v3, Lcom/mimax/ai/Theme;

    const v0, -0xd5b5b6

    const v4, -0xb5a5c6

    const v5, -0xd2b5c4

    const v6, -0xc4a5b9

    filled-new-array {v5, v6, v0, v4}, [I

    move-result-object v30

    const-string v17, "forest"

    const-string v18, "\u0627\u0644\u063a\u0627\u0628\u0629"

    const-string v19, "\u0623\u062e\u0636\u0631 \u0645\u0631\u064a\u0645\u064a \u0646\u0627\u0639\u0645"

    const v21, -0xf0eaee

    const v22, -0xe7dee4

    const v23, -0xded3da

    const v24, -0xd1c4cc

    const v25, -0x1b1118

    const v26, -0x6d5765

    const v27, -0x804966

    const v28, -0x1a8c8d

    const/high16 v29, 0x3f400000    # 0.75f

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v30}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    new-instance v4, Lcom/mimax/ai/Theme;

    const v0, -0xd0c5a6

    const v5, -0xa5c5b6

    const v6, -0xc1cca8

    const v7, -0xb5c5a6

    filled-new-array {v6, v7, v0, v5}, [I

    move-result-object v45

    const-string v32, "dusk"

    const-string v33, "\u0627\u0644\u063a\u0633\u0642"

    const-string v34, "\u0628\u0646\u0641\u0633\u062c\u064a \u0631\u0645\u0627\u062f\u064a \u062f\u0627\u0641\u0626"

    const v36, -0xeaede6

    const v37, -0xe0e4d9

    const v38, -0xd6dbcd

    const v39, -0xc8d0bc

    const v40, -0x151910

    const v41, -0x5c644d

    const v42, -0x4c6225

    move-object/from16 v31, v4

    invoke-direct/range {v31 .. v45}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    new-instance v5, Lcom/mimax/ai/Theme;

    const v0, -0x142f40

    const v6, -0x2f231a

    const v7, -0x192a44

    const v8, -0x271d30

    filled-new-array {v7, v8, v0, v6}, [I

    move-result-object v30

    const-string v17, "sand"

    const-string v18, "\u0627\u0644\u0631\u0645\u0644"

    const-string v19, "\u0641\u0627\u062a\u062d \u062f\u0627\u0641\u0626 \u0647\u0627\u062f\u0626"

    const/16 v20, 0x0

    const v21, -0xc1018

    const/16 v22, -0x1

    const v23, -0x151b26

    const v24, -0x262e3c

    const v25, -0xd5d9e0

    const v26, -0x858f9c

    const v27, -0x4a9ae3

    const v28, -0x3fc6d5

    const v29, 0x3f666666    # 0.9f

    move-object/from16 v16, v5

    invoke-direct/range {v16 .. v30}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    move-object v0, v15

    filled-new-array/range {v0 .. v5}, [Lcom/mimax/ai/Theme;

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V
    .locals 0
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "nameAr"    # Ljava/lang/String;
    .param p3, "descAr"    # Ljava/lang/String;
    .param p4, "dark"    # Z
    .param p5, "base"    # I
    .param p6, "surface"    # I
    .param p7, "surface2"    # I
    .param p8, "line"    # I
    .param p9, "tx"    # I
    .param p10, "mut"    # I
    .param p11, "ac"    # I
    .param p12, "er"    # I
    .param p13, "glow"    # F
    .param p14, "blobs"    # [I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/mimax/ai/Theme;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/Theme;->nameAr:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/Theme;->descAr:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/mimax/ai/Theme;->dark:Z

    .line 14
    iput p5, p0, Lcom/mimax/ai/Theme;->base:I

    iput p6, p0, Lcom/mimax/ai/Theme;->surface:I

    iput p7, p0, Lcom/mimax/ai/Theme;->surface2:I

    iput p8, p0, Lcom/mimax/ai/Theme;->line:I

    .line 15
    iput p9, p0, Lcom/mimax/ai/Theme;->tx:I

    iput p10, p0, Lcom/mimax/ai/Theme;->mut:I

    iput p11, p0, Lcom/mimax/ai/Theme;->ac:I

    iput p12, p0, Lcom/mimax/ai/Theme;->er:I

    iput p13, p0, Lcom/mimax/ai/Theme;->glow:F

    iput-object p14, p0, Lcom/mimax/ai/Theme;->blobs:[I

    .line 16
    return-void
.end method

.method public static custom(Lcom/mimax/ai/Theme;)Lcom/mimax/ai/Theme;
    .locals 25
    .param p0, "b"    # Lcom/mimax/ai/Theme;

    .line 41
    move-object/from16 v0, p0

    const-string v1, "base"

    iget v2, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v1

    .local v1, "base":I
    const-string v2, "surface"

    iget v3, v0, Lcom/mimax/ai/Theme;->surface:I

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v2

    .local v2, "surface":I
    const-string v3, "surface2"

    iget v4, v0, Lcom/mimax/ai/Theme;->surface2:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v18

    .line 42
    .local v18, "surface2":I
    const-string v3, "line"

    iget v4, v0, Lcom/mimax/ai/Theme;->line:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v19

    .local v19, "line":I
    const-string v3, "tx"

    iget v4, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v20

    .local v20, "tx":I
    const-string v3, "mut"

    iget v4, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v21

    .local v21, "mut":I
    const-string v3, "ac"

    iget v4, v0, Lcom/mimax/ai/Theme;->ac:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v22

    .local v22, "ac":I
    const-string v3, "er"

    iget v4, v0, Lcom/mimax/ai/Theme;->er:I

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v23

    .line 43
    .local v23, "er":I
    new-instance v24, Lcom/mimax/ai/Theme;

    invoke-static {v1}, Lcom/mimax/ai/Theme;->lum(I)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    cmpg-float v3, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gez v3, :cond_0

    move v7, v4

    goto :goto_0

    :cond_0
    move v7, v5

    :goto_0
    iget v15, v0, Lcom/mimax/ai/Theme;->glow:F

    iget-object v3, v0, Lcom/mimax/ai/Theme;->blobs:[I

    aget v3, v3, v5

    .line 44
    const-string v5, "b0"

    invoke-static {v5, v3}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v3

    iget-object v5, v0, Lcom/mimax/ai/Theme;->blobs:[I

    aget v4, v5, v4

    const-string v5, "b1"

    invoke-static {v5, v4}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v4

    iget-object v5, v0, Lcom/mimax/ai/Theme;->blobs:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    const-string v6, "b2"

    invoke-static {v6, v5}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v5

    iget-object v6, v0, Lcom/mimax/ai/Theme;->blobs:[I

    const/4 v8, 0x3

    aget v6, v6, v8

    const-string v8, "b3"

    invoke-static {v8, v6}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v6

    filled-new-array {v3, v4, v5, v6}, [I

    move-result-object v17

    const-string v4, "custom"

    const-string v5, "\u0645\u062e\u0635\u0635"

    const-string v6, "\u0623\u0644\u0648\u0627\u0646 \u0645\u062e\u0635\u0635\u0629"

    move-object/from16 v3, v24

    move v8, v1

    move v9, v2

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v13, v21

    move/from16 v14, v22

    move/from16 v16, v15

    move/from16 v15, v23

    invoke-direct/range {v3 .. v17}, Lcom/mimax/ai/Theme;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIIIIIIIIF[I)V

    .line 43
    return-object v24
.end method

.method public static get(I)Lcom/mimax/ai/Theme;
    .locals 2
    .param p0, "i"    # I

    .line 47
    sget-object v0, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    if-ltz p0, :cond_1

    sget-object v1, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    array-length v1, v1

    if-lt p0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    aget-object v0, v0, v1

    return-object v0
.end method

.method public static lum(I)F
    .locals 3
    .param p0, "c"    # I

    .line 57
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const v1, 0x3e991687    # 0.299f

    mul-float/2addr v0, v1

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    and-int/lit16 v1, p0, 0xff

    int-to-float v1, v1

    const v2, 0x3de978d5    # 0.114f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public static mix(IIF)I
    .locals 5
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "t"    # F

    .line 50
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, v1, p2

    mul-float/2addr v0, v2

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 51
    .local v0, "r":I
    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    sub-float v3, v1, p2

    mul-float/2addr v2, v3

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 52
    .local v2, "g":I
    and-int/lit16 v3, p0, 0xff

    int-to-float v3, v3

    sub-float/2addr v1, p2

    mul-float/2addr v3, v1

    and-int/lit16 v1, p1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v3, v1

    float-to-int v1, v3

    .line 53
    .local v1, "bl":I
    const/high16 v3, -0x1000000

    shl-int/lit8 v4, v0, 0x10

    or-int/2addr v3, v4

    shl-int/lit8 v4, v2, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v1

    return v3
.end method
