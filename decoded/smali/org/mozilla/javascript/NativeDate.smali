.class final Lorg/mozilla/javascript/NativeDate;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeDate.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ConstructorId_UTC:I = -0x1

.field private static final ConstructorId_now:I = -0x3

.field private static final ConstructorId_parse:I = -0x2

.field private static final DATE_TAG:Ljava/lang/Object;

.field private static final HalfTimeDomain:D = 8.64E15

.field private static final HoursPerDay:D = 24.0

.field private static final Id_constructor:I = 0x1

.field private static final Id_getDate:I = 0x11

.field private static final Id_getDay:I = 0x13

.field private static final Id_getFullYear:I = 0xd

.field private static final Id_getHours:I = 0x15

.field private static final Id_getMilliseconds:I = 0x1b

.field private static final Id_getMinutes:I = 0x17

.field private static final Id_getMonth:I = 0xf

.field private static final Id_getSeconds:I = 0x19

.field private static final Id_getTime:I = 0xb

.field private static final Id_getTimezoneOffset:I = 0x1d

.field private static final Id_getUTCDate:I = 0x12

.field private static final Id_getUTCDay:I = 0x14

.field private static final Id_getUTCFullYear:I = 0xe

.field private static final Id_getUTCHours:I = 0x16

.field private static final Id_getUTCMilliseconds:I = 0x1c

.field private static final Id_getUTCMinutes:I = 0x18

.field private static final Id_getUTCMonth:I = 0x10

.field private static final Id_getUTCSeconds:I = 0x1a

.field private static final Id_getYear:I = 0xc

.field private static final Id_setDate:I = 0x27

.field private static final Id_setFullYear:I = 0x2b

.field private static final Id_setHours:I = 0x25

.field private static final Id_setMilliseconds:I = 0x1f

.field private static final Id_setMinutes:I = 0x23

.field private static final Id_setMonth:I = 0x29

.field private static final Id_setSeconds:I = 0x21

.field private static final Id_setTime:I = 0x1e

.field private static final Id_setUTCDate:I = 0x28

.field private static final Id_setUTCFullYear:I = 0x2c

.field private static final Id_setUTCHours:I = 0x26

.field private static final Id_setUTCMilliseconds:I = 0x20

.field private static final Id_setUTCMinutes:I = 0x24

.field private static final Id_setUTCMonth:I = 0x2a

.field private static final Id_setUTCSeconds:I = 0x22

.field private static final Id_setYear:I = 0x2d

.field private static final Id_toDateString:I = 0x4

.field private static final Id_toGMTString:I = 0x8

.field private static final Id_toISOString:I = 0x2e

.field private static final Id_toJSON:I = 0x2f

.field private static final Id_toLocaleDateString:I = 0x7

.field private static final Id_toLocaleString:I = 0x5

.field private static final Id_toLocaleTimeString:I = 0x6

.field private static final Id_toSource:I = 0x9

.field private static final Id_toString:I = 0x2

.field private static final Id_toTimeString:I = 0x3

.field private static final Id_toUTCString:I = 0x8

.field private static final Id_valueOf:I = 0xa

.field private static final MAXARGS:I = 0x7

.field private static final MAX_PROTOTYPE_ID:I = 0x2f

.field private static final MinutesPerDay:D = 1440.0

.field private static final MinutesPerHour:D = 60.0

.field private static final SecondsPerDay:D = 86400.0

.field private static final SecondsPerHour:D = 3600.0

.field private static final SecondsPerMinute:D = 60.0

.field private static final js_NaN_date_str:Ljava/lang/String; = "Invalid Date"

.field private static final localeDateFormatter:Ljava/text/DateFormat;

.field private static final localeDateTimeFormatter:Ljava/text/DateFormat;

.field private static final localeTimeFormatter:Ljava/text/DateFormat;

.field private static final msPerDay:D = 8.64E7

.field private static final msPerHour:D = 3600000.0

.field private static final msPerMinute:D = 60000.0

.field private static final msPerSecond:D = 1000.0

.field private static final serialVersionUID:J = -0x7349f3ade5310b76L

.field private static final timeZoneFormatter:Ljava/text/DateFormat;


# instance fields
.field private date:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    nop

    .line 23
    const-string v0, "Date"

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    .line 1920
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "zzz"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->timeZoneFormatter:Ljava/text/DateFormat;

    .line 1921
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMMM d, yyyy h:mm:ss a z"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatter:Ljava/text/DateFormat;

    .line 1923
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMMM d, yyyy"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatter:Ljava/text/DateFormat;

    .line 1924
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm:ss a z"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatter:Ljava/text/DateFormat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    return-void
.end method

.method private static DateFromTime(D)I
    .locals 5
    .param p0, "t"    # D

    .line 651
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v0

    .line 652
    .local v0, "year":I
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v1

    int-to-double v3, v0

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v3

    sub-double/2addr v1, v3

    double-to-int v1, v1

    .line 654
    .local v1, "d":I
    add-int/lit8 v1, v1, -0x3b

    .line 655
    if-gez v1, :cond_1

    .line 656
    const/16 v2, -0x1c

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, 0x1f

    add-int/lit8 v2, v2, 0x1c

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v1, 0x1c

    :goto_0
    add-int/lit8 v2, v2, 0x1

    return v2

    .line 659
    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 660
    if-nez v1, :cond_2

    const/16 v2, 0x1d

    return v2

    .line 661
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 666
    :cond_3
    div-int/lit8 v2, v1, 0x1e

    packed-switch v2, :pswitch_data_0

    .line 708
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 706
    :pswitch_0
    add-int/lit16 v2, v1, -0x113

    add-int/lit8 v2, v2, 0x1

    return v2

    .line 702
    :pswitch_1
    const/16 v2, 0x1e

    .line 703
    .local v2, "mdays":I
    const/16 v3, 0x113

    .line 704
    .local v3, "mstart":I
    goto :goto_1

    .line 698
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_2
    const/16 v2, 0x1f

    .line 699
    .restart local v2    # "mdays":I
    const/16 v3, 0xf5

    .line 700
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 694
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_3
    const/16 v2, 0x1e

    .line 695
    .restart local v2    # "mdays":I
    const/16 v3, 0xd6

    .line 696
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 690
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_4
    const/16 v2, 0x1f

    .line 691
    .restart local v2    # "mdays":I
    const/16 v3, 0xb8

    .line 692
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 686
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_5
    const/16 v2, 0x1f

    .line 687
    .restart local v2    # "mdays":I
    const/16 v3, 0x99

    .line 688
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 682
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_6
    const/16 v2, 0x1e

    .line 683
    .restart local v2    # "mdays":I
    const/16 v3, 0x7a

    .line 684
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 678
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_7
    const/16 v2, 0x1f

    .line 679
    .restart local v2    # "mdays":I
    const/16 v3, 0x5c

    .line 680
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 674
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_8
    const/16 v2, 0x1e

    .line 675
    .restart local v2    # "mdays":I
    const/16 v3, 0x3d

    .line 676
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 670
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_9
    const/16 v2, 0x1f

    .line 671
    .restart local v2    # "mdays":I
    const/16 v3, 0x1f

    .line 672
    .restart local v3    # "mstart":I
    nop

    .line 710
    :goto_1
    sub-int/2addr v1, v3

    .line 711
    if-gez v1, :cond_4

    .line 713
    add-int/2addr v1, v2

    .line 715
    :cond_4
    add-int/lit8 v4, v1, 0x1

    return v4

    .line 668
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_a
    add-int/lit8 v2, v1, 0x1

    return v2

    :pswitch_data_0
    .packed-switch 0x0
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

.method private static Day(D)D
    .locals 2
    .param p0, "t"    # D

    .line 514
    const-wide v0, 0x4194997000000000L    # 8.64E7

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private static DayFromMonth(II)D
    .locals 3
    .param p0, "m"    # I
    .param p1, "year"    # I

    .line 564
    mul-int/lit8 v0, p0, 0x1e

    .line 566
    .local v0, "day":I
    const/4 v1, 0x7

    const/4 v2, 0x2

    if-lt p0, v1, :cond_0

    .line 567
    div-int/lit8 v1, p0, 0x2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    goto :goto_0

    .line 568
    :cond_0
    if-lt p0, v2, :cond_1

    .line 569
    add-int/lit8 v1, p0, -0x1

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    goto :goto_0

    .line 571
    :cond_1
    add-int/2addr v0, p0

    .line 574
    :goto_0
    if-lt p0, v2, :cond_2

    invoke-static {p1}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 575
    add-int/lit8 v0, v0, 0x1

    .line 578
    :cond_2
    int-to-double v1, v0

    return-wide v1
.end method

.method private static DayFromYear(D)D
    .locals 6
    .param p0, "y"    # D

    .line 532
    const-wide v0, 0x409ec80000000000L    # 1970.0

    sub-double v0, p0, v0

    const-wide v2, 0x4076d00000000000L    # 365.0

    mul-double/2addr v0, v2

    const-wide v2, 0x409ec40000000000L    # 1969.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    div-double/2addr v2, v4

    .line 533
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    const-wide v2, 0x409db40000000000L    # 1901.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    .line 534
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide v2, 0x4099040000000000L    # 1601.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4079000000000000L    # 400.0

    div-double/2addr v2, v4

    .line 535
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 532
    return-wide v0
.end method

.method private static DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 735
    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    .line 736
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/NativeDate;->EquivalentYear(I)I

    move-result v2

    .line 737
    .local v2, "year":I
    int-to-double v3, v2

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v5

    int-to-double v5, v5

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v7

    int-to-double v7, v7

    invoke-static/range {v3 .. v8}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v3

    .line 738
    .local v3, "day":D
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide p1

    .line 740
    .end local v2    # "year":I
    .end local v3    # "day":D
    :cond_0
    new-instance v2, Ljava/util/Date;

    double-to-long v3, p1

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 741
    .local v2, "date":Ljava/util/Date;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-wide v0, 0x414b774000000000L    # 3600000.0

    return-wide v0

    .line 742
    :cond_1
    return-wide v0
.end method

.method private static DaysInMonth(II)I
    .locals 1
    .param p0, "year"    # I
    .param p1, "month"    # I

    .line 590
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto :goto_0

    :cond_0
    const/16 v0, 0x1c

    :goto_0
    return v0

    .line 591
    :cond_1
    const/16 v0, 0x8

    if-lt p1, v0, :cond_2

    and-int/lit8 v0, p1, 0x1

    rsub-int/lit8 v0, v0, 0x1f

    goto :goto_1

    :cond_2
    and-int/lit8 v0, p1, 0x1

    add-int/lit8 v0, v0, 0x1e

    :goto_1
    return v0
.end method

.method private static DaysInYear(D)D
    .locals 2
    .param p0, "year"    # D

    .line 582
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 585
    :cond_0
    double-to-int v0, p0

    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide v0, 0x4076e00000000000L    # 366.0

    goto :goto_0

    :cond_1
    const-wide v0, 0x4076d00000000000L    # 365.0

    :goto_0
    return-wide v0

    .line 583
    :cond_2
    :goto_1
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0
.end method

.method private static EquivalentYear(I)I
    .locals 2
    .param p0, "year"    # I

    .line 753
    int-to-double v0, p0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 754
    .local v0, "day":I
    rem-int/lit8 v0, v0, 0x7

    .line 755
    if-gez v0, :cond_0

    add-int/lit8 v0, v0, 0x7

    .line 757
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 758
    packed-switch v0, :pswitch_data_0

    .line 772
    goto :goto_0

    :pswitch_0
    const/16 v1, 0x7b4

    return v1

    .line 770
    :pswitch_1
    const/16 v1, 0x7c4

    return v1

    .line 768
    :pswitch_2
    const/16 v1, 0x7b8

    return v1

    .line 766
    :pswitch_3
    const/16 v1, 0x7c8

    return v1

    .line 764
    :pswitch_4
    const/16 v1, 0x7bc

    return v1

    .line 762
    :pswitch_5
    const/16 v1, 0x7cc

    return v1

    .line 760
    :pswitch_6
    const/16 v1, 0x7c0

    return v1

    .line 775
    :cond_1
    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 789
    :pswitch_7
    const/16 v1, 0x7b9

    return v1

    .line 787
    :pswitch_8
    const/16 v1, 0x7b3

    return v1

    .line 785
    :pswitch_9
    const/16 v1, 0x7bd

    return v1

    .line 783
    :pswitch_a
    const/16 v1, 0x7c2

    return v1

    .line 781
    :pswitch_b
    const/16 v1, 0x7c1

    return v1

    .line 779
    :pswitch_c
    const/16 v1, 0x7b5

    return v1

    .line 777
    :pswitch_d
    const/16 v1, 0x7ba

    return v1

    .line 793
    :goto_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method private static HourFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 807
    const-wide v0, 0x414b774000000000L    # 3600000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4038000000000000L    # 24.0

    rem-double/2addr v0, v2

    .line 808
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 809
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static IsLeapYear(I)Z
    .locals 1
    .param p0, "year"    # I

    .line 525
    rem-int/lit8 v0, p0, 0x4

    if-nez v0, :cond_1

    rem-int/lit8 v0, p0, 0x64

    if-nez v0, :cond_0

    rem-int/lit16 v0, p0, 0x190

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static LocalTime(Lorg/mozilla/javascript/Context;D)D
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 797
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-double v0, v0

    add-double/2addr v0, p1

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    add-double/2addr v0, v2

    return-wide v0
.end method

.method private static MakeDate(DD)D
    .locals 2
    .param p0, "day"    # D
    .param p2, "time"    # D

    .line 850
    const-wide v0, 0x4194997000000000L    # 8.64E7

    mul-double/2addr v0, p0

    add-double/2addr v0, p2

    return-wide v0
.end method

.method private static MakeDay(DDD)D
    .locals 8
    .param p0, "year"    # D
    .param p2, "month"    # D
    .param p4, "date"    # D

    .line 838
    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    div-double v2, p2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr p0, v2

    .line 840
    rem-double/2addr p2, v0

    .line 841
    const-wide/16 v2, 0x0

    cmpg-double v2, p2, v2

    if-gez v2, :cond_0

    add-double/2addr p2, v0

    .line 843
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->TimeFromYear(D)D

    move-result-wide v0

    const-wide v2, 0x4194997000000000L    # 8.64E7

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    .line 844
    .local v0, "yearday":D
    double-to-int v2, p2

    double-to-int v3, p0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->DayFromMonth(II)D

    move-result-wide v2

    .line 846
    .local v2, "monthday":D
    add-double v4, v0, v2

    add-double/2addr v4, p4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    return-wide v4
.end method

.method private static MakeTime(DDDD)D
    .locals 4
    .param p0, "hour"    # D
    .param p2, "min"    # D
    .param p4, "sec"    # D
    .param p6, "ms"    # D

    .line 834
    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    mul-double v2, p0, v0

    add-double/2addr v2, p2

    mul-double/2addr v2, v0

    add-double/2addr v2, p4

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr v2, v0

    add-double/2addr v2, p6

    return-wide v2
.end method

.method private static MinFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 814
    const-wide v0, 0x40ed4c0000000000L    # 60000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    rem-double/2addr v0, v2

    .line 815
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 816
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static MonthFromTime(D)I
    .locals 5
    .param p0, "t"    # D

    .line 595
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v0

    .line 596
    .local v0, "year":I
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v1

    int-to-double v3, v0

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v3

    sub-double/2addr v1, v3

    double-to-int v1, v1

    .line 598
    .local v1, "d":I
    add-int/lit8 v1, v1, -0x3b

    .line 599
    const/4 v2, 0x1

    if-gez v1, :cond_1

    .line 600
    const/16 v3, -0x1c

    if-ge v1, v3, :cond_0

    const/4 v2, 0x0

    :cond_0
    return v2

    .line 603
    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 604
    if-nez v1, :cond_2

    return v2

    .line 605
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 609
    :cond_3
    div-int/lit8 v2, v1, 0x1e

    .line 611
    .local v2, "estimate":I
    packed-switch v2, :pswitch_data_0

    .line 644
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 642
    :pswitch_0
    const/16 v3, 0xb

    return v3

    .line 639
    :pswitch_1
    const/16 v3, 0x113

    .line 640
    .local v3, "mstart":I
    goto :goto_0

    .line 636
    .end local v3    # "mstart":I
    :pswitch_2
    const/16 v3, 0xf5

    .line 637
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 633
    .end local v3    # "mstart":I
    :pswitch_3
    const/16 v3, 0xd6

    .line 634
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 630
    .end local v3    # "mstart":I
    :pswitch_4
    const/16 v3, 0xb8

    .line 631
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 627
    .end local v3    # "mstart":I
    :pswitch_5
    const/16 v3, 0x99

    .line 628
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 624
    .end local v3    # "mstart":I
    :pswitch_6
    const/16 v3, 0x7a

    .line 625
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 621
    .end local v3    # "mstart":I
    :pswitch_7
    const/16 v3, 0x5c

    .line 622
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 618
    .end local v3    # "mstart":I
    :pswitch_8
    const/16 v3, 0x3d

    .line 619
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 615
    .end local v3    # "mstart":I
    :pswitch_9
    const/16 v3, 0x1f

    .line 616
    .restart local v3    # "mstart":I
    nop

    .line 647
    :goto_0
    if-lt v1, v3, :cond_4

    add-int/lit8 v4, v2, 0x2

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v2, 0x1

    :goto_1
    return v4

    .line 613
    .end local v3    # "mstart":I
    :pswitch_a
    const/4 v3, 0x2

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method private static SecFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 821
    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    rem-double/2addr v0, v2

    .line 822
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 823
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static TimeClip(D)D
    .locals 4
    .param p0, "d"    # D

    .line 854
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v0, p0, v0

    if-eqz v0, :cond_2

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v0, p0, v0

    if-eqz v0, :cond_2

    .line 857
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x433eb208c2dc0000L    # 8.64E15

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    .line 860
    :cond_0
    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-lez v2, :cond_1

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    return-wide v0

    .line 861
    :cond_1
    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    return-wide v0

    .line 858
    :cond_2
    :goto_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0
.end method

.method private static TimeFromYear(D)D
    .locals 4
    .param p0, "y"    # D

    .line 539
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v0

    const-wide v2, 0x4194997000000000L    # 8.64E7

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method private static TimeWithinDay(D)D
    .locals 6
    .param p0, "t"    # D

    .line 519
    const-wide v0, 0x4194997000000000L    # 8.64E7

    rem-double v2, p0, v0

    .line 520
    .local v2, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    add-double/2addr v2, v0

    .line 521
    :cond_0
    return-wide v2
.end method

.method private static WeekDay(D)I
    .locals 6
    .param p0, "t"    # D

    .line 720
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    add-double/2addr v0, v2

    .line 721
    .local v0, "result":D
    const-wide/high16 v2, 0x401c000000000000L    # 7.0

    rem-double/2addr v0, v2

    .line 722
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 723
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static YearFromTime(D)I
    .locals 11
    .param p0, "t"    # D

    .line 543
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 547
    :cond_0
    const-wide v0, 0x421d63c37f000000L    # 3.1556952E10

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide v2, 0x409ec80000000000L    # 1970.0

    add-double/2addr v0, v2

    .line 548
    .local v0, "y":D
    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->TimeFromYear(D)D

    move-result-wide v2

    .line 555
    .local v2, "t2":D
    cmpl-double v4, v2, p0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-lez v4, :cond_1

    .line 556
    sub-double/2addr v0, v5

    goto :goto_0

    .line 558
    :cond_1
    const-wide v7, 0x4194997000000000L    # 8.64E7

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaysInYear(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v9, v2

    cmpg-double v4, v9, p0

    if-gtz v4, :cond_2

    add-double/2addr v0, v5

    .line 560
    :cond_2
    :goto_0
    double-to-int v4, v0

    return v4

    .line 544
    .end local v0    # "y":D
    .end local v2    # "t2":D
    :cond_3
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private static append0PaddedUint(Ljava/lang/StringBuilder;II)V
    .locals 3
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "i"    # I
    .param p2, "minWidth"    # I

    .line 1478
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1479
    :cond_0
    const/4 v0, 0x1

    .line 1480
    .local v0, "scale":I
    add-int/lit8 p2, p2, -0x1

    .line 1481
    const/16 v1, 0xa

    if-lt p1, v1, :cond_3

    .line 1482
    const v1, 0x3b9aca00

    if-ge p1, v1, :cond_2

    .line 1484
    :goto_0
    mul-int/lit8 v1, v0, 0xa

    .line 1485
    .local v1, "newScale":I
    if-ge p1, v1, :cond_1

    .line 1486
    goto :goto_1

    .line 1488
    :cond_1
    add-int/lit8 p2, p2, -0x1

    .line 1489
    move v0, v1

    .line 1490
    .end local v1    # "newScale":I
    goto :goto_0

    .line 1493
    :cond_2
    add-int/lit8 p2, p2, -0x9

    .line 1494
    const v0, 0x3b9aca00

    .line 1497
    :cond_3
    :goto_1
    const/16 v1, 0x30

    if-lez p2, :cond_4

    .line 1498
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1499
    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 1501
    :cond_4
    :goto_2
    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    .line 1502
    div-int v2, p1, v0

    add-int/2addr v2, v1

    int-to-char v2, v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1503
    rem-int/2addr p1, v0

    .line 1504
    div-int/lit8 v0, v0, 0xa

    goto :goto_2

    .line 1506
    :cond_5
    add-int/lit8 v1, p1, 0x30

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1507
    return-void
.end method

.method private static appendMonthName(Ljava/lang/StringBuilder;I)V
    .locals 4
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "index"    # I

    .line 1513
    const-string v0, "JanFebMarAprMayJunJulAugSepOctNovDec"

    .line 1516
    .local v0, "months":Ljava/lang/String;
    const/4 v1, 0x3

    mul-int/2addr p1, v1

    .line 1517
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 1518
    add-int v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1517
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1520
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private static appendWeekDayName(Ljava/lang/StringBuilder;I)V
    .locals 4
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "index"    # I

    .line 1523
    const-string v0, "SunMonTueWedThuFriSat"

    .line 1524
    .local v0, "days":Ljava/lang/String;
    const/4 v1, 0x3

    mul-int/2addr p1, v1

    .line 1525
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 1526
    add-int v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1525
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1528
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private static date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D
    .param p3, "methodId"    # I

    .line 1296
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1297
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v1

    .line 1303
    .local v1, "local":D
    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x4

    if-eq p3, v3, :cond_1

    .line 1304
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v3

    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeDate;->appendWeekDayName(Ljava/lang/StringBuilder;I)V

    .line 1305
    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1306
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v6

    invoke-static {v0, v6}, Lorg/mozilla/javascript/NativeDate;->appendMonthName(Ljava/lang/StringBuilder;I)V

    .line 1307
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1308
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v6

    invoke-static {v0, v6, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1309
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1310
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v6

    .line 1311
    .local v6, "year":I
    if-gez v6, :cond_0

    .line 1312
    const/16 v7, 0x2d

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1313
    neg-int v6, v6

    .line 1315
    :cond_0
    invoke-static {v0, v6, v5}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1316
    if-eq p3, v5, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1319
    .end local v6    # "year":I
    :cond_1
    if-eq p3, v5, :cond_4

    .line 1320
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1321
    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1322
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v6

    invoke-static {v0, v6, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1323
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1324
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1328
    nop

    .line 1331
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v3

    int-to-double v3, v3

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v6

    add-double/2addr v3, v6

    const-wide v6, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v3, v6

    .line 1330
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1334
    .local v3, "minutes":I
    div-int/lit8 v4, v3, 0x3c

    mul-int/lit8 v4, v4, 0x64

    rem-int/lit8 v6, v3, 0x3c

    add-int/2addr v4, v6

    .line 1335
    .local v4, "offset":I
    if-lez v4, :cond_2

    .line 1336
    const-string v6, " GMT+"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1338
    :cond_2
    const-string v6, " GMT-"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1339
    neg-int v4, v4

    .line 1341
    :goto_0
    invoke-static {v0, v4, v5}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1345
    const-wide/16 v5, 0x0

    cmpg-double v5, p1, v5

    if-gez v5, :cond_3

    .line 1346
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/NativeDate;->EquivalentYear(I)I

    move-result v5

    .line 1347
    .local v5, "equiv":I
    int-to-double v6, v5

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v8

    int-to-double v8, v8

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v10

    int-to-double v10, v10

    invoke-static/range {v6 .. v11}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v6

    .line 1348
    .local v6, "day":D
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide p1

    move-wide v5, p1

    goto :goto_1

    .line 1345
    .end local v5    # "equiv":I
    .end local v6    # "day":D
    :cond_3
    move-wide v5, p1

    .line 1350
    .end local p1    # "t":D
    .local v5, "t":D
    :goto_1
    const-string p1, " ("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1351
    new-instance p1, Ljava/util/Date;

    double-to-long v7, v5

    invoke-direct {p1, v7, v8}, Ljava/util/Date;-><init>(J)V

    move-object v7, p1

    .line 1352
    .local v7, "date":Ljava/util/Date;
    sget-object v8, Lorg/mozilla/javascript/NativeDate;->timeZoneFormatter:Ljava/text/DateFormat;

    monitor-enter v8

    .line 1353
    :try_start_0
    sget-object p1, Lorg/mozilla/javascript/NativeDate;->timeZoneFormatter:Ljava/text/DateFormat;

    invoke-virtual {p1, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1354
    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1355
    const/16 p1, 0x29

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-wide p1, v5

    goto :goto_2

    .line 1354
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 1357
    .end local v3    # "minutes":I
    .end local v4    # "offset":I
    .end local v5    # "t":D
    .end local v7    # "date":Ljava/util/Date;
    .restart local p1    # "t":D
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static date_msecFromArgs([Ljava/lang/Object;)D
    .locals 21
    .param p0, "args"    # [Ljava/lang/Object;

    .line 889
    move-object/from16 v0, p0

    const/4 v1, 0x7

    new-array v2, v1, [D

    .line 893
    .local v2, "array":[D
    const/4 v3, 0x0

    .local v3, "loop":I
    :goto_0
    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    if-ge v3, v1, :cond_4

    .line 894
    array-length v7, v0

    if-ge v3, v7, :cond_2

    .line 895
    aget-object v4, v0, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 896
    .local v4, "d":D
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    .line 899
    :cond_0
    aget-object v6, v0, v3

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    aput-wide v6, v2, v3

    goto :goto_2

    .line 897
    :cond_1
    :goto_1
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    return-wide v6

    .line 901
    .end local v4    # "d":D
    :cond_2
    if-ne v3, v4, :cond_3

    .line 902
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    aput-wide v4, v2, v3

    goto :goto_2

    .line 904
    :cond_3
    aput-wide v5, v2, v3

    .line 893
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 910
    :cond_4
    const/4 v1, 0x0

    aget-wide v7, v2, v1

    cmpl-double v5, v7, v5

    if-ltz v5, :cond_5

    aget-wide v5, v2, v1

    const-wide v7, 0x4058c00000000000L    # 99.0

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_5

    aget-wide v5, v2, v1

    const-wide v7, 0x409db00000000000L    # 1900.0

    add-double/2addr v5, v7

    aput-wide v5, v2, v1

    .line 912
    :cond_5
    aget-wide v7, v2, v1

    const/4 v1, 0x1

    aget-wide v9, v2, v1

    aget-wide v11, v2, v4

    const/4 v1, 0x3

    aget-wide v13, v2, v1

    const/4 v1, 0x4

    aget-wide v15, v2, v1

    const/4 v1, 0x5

    aget-wide v17, v2, v1

    const/4 v1, 0x6

    aget-wide v19, v2, v1

    invoke-static/range {v7 .. v20}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v4

    return-wide v4
.end method

.method private static date_msecFromDate(DDDDDDD)D
    .locals 6
    .param p0, "year"    # D
    .param p2, "mon"    # D
    .param p4, "mday"    # D
    .param p6, "hour"    # D
    .param p8, "min"    # D
    .param p10, "sec"    # D
    .param p12, "msec"    # D

    .line 879
    invoke-static/range {p0 .. p5}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v0

    .line 880
    .local v0, "day":D
    invoke-static/range {p6 .. p13}, Lorg/mozilla/javascript/NativeDate;->MakeTime(DDDD)D

    move-result-wide v2

    .line 881
    .local v2, "time":D
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v4

    .line 882
    .local v4, "result":D
    return-wide v4
.end method

.method private static date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D
    .locals 50
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "s"    # Ljava/lang/String;

    .line 1088
    move-object/from16 v6, p1

    invoke-static/range {p0 .. p1}, Lorg/mozilla/javascript/NativeDate;->parseISOString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v7

    .line 1089
    .local v7, "d":D
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1090
    return-wide v7

    .line 1093
    :cond_0
    const/4 v0, -0x1

    .line 1094
    .local v0, "year":I
    const/4 v1, -0x1

    .line 1095
    .local v1, "mon":I
    const/4 v2, -0x1

    .line 1096
    .local v2, "mday":I
    const/4 v3, -0x1

    .line 1097
    .local v3, "hour":I
    const/4 v4, -0x1

    .line 1098
    .local v4, "min":I
    const/4 v5, -0x1

    .line 1099
    .local v5, "sec":I
    const/4 v9, 0x0

    .line 1100
    .local v9, "c":C
    const/4 v10, 0x0

    .line 1101
    .local v10, "si":C
    const/4 v11, 0x0

    .line 1102
    .local v11, "i":I
    const/4 v12, -0x1

    .line 1103
    .local v12, "n":I
    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    .line 1104
    .local v13, "tzoffset":D
    const/4 v15, 0x0

    .line 1105
    .local v15, "prevc":C
    const/16 v16, 0x0

    .line 1106
    .local v16, "limit":I
    const/16 v17, 0x0

    .line 1108
    .local v17, "seenplusminus":Z
    move/from16 v18, v1

    .end local v1    # "mon":I
    .local v18, "mon":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    move/from16 v16, v12

    move/from16 v19, v17

    move v12, v3

    move/from16 v46, v9

    move v9, v0

    move/from16 v0, v46

    move/from16 v47, v11

    move v11, v2

    move/from16 v2, v47

    move-wide/from16 v48, v13

    move v13, v4

    move v14, v5

    move v5, v15

    move v15, v10

    move/from16 v10, v18

    move-wide/from16 v17, v48

    .line 1109
    .end local v3    # "hour":I
    .end local v4    # "min":I
    .end local v18    # "mon":I
    .local v0, "c":C
    .local v1, "limit":I
    .local v2, "i":I
    .local v5, "prevc":C
    .local v9, "year":I
    .local v10, "mon":I
    .local v11, "mday":I
    .local v12, "hour":I
    .local v13, "min":I
    .local v14, "sec":I
    .local v15, "si":C
    .local v16, "n":I
    .local v17, "tzoffset":D
    .local v19, "seenplusminus":Z
    :cond_1
    :goto_0
    const-wide/high16 v20, 0x7ff8000000000000L    # Double.NaN

    if-ge v2, v1, :cond_34

    .line 1110
    invoke-virtual {v6, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1111
    add-int/lit8 v2, v2, 0x1

    .line 1112
    const/16 v4, 0x20

    const/16 v3, 0x2d

    if-le v0, v4, :cond_31

    const/16 v4, 0x2c

    if-eq v0, v4, :cond_31

    if-ne v0, v3, :cond_2

    move/from16 v26, v5

    move-wide/from16 v30, v7

    move/from16 v27, v15

    move v15, v1

    goto/16 :goto_10

    .line 1121
    :cond_2
    const/16 v4, 0x28

    if-ne v0, v4, :cond_5

    .line 1123
    const/4 v3, 0x1

    .line 1124
    .local v3, "depth":I
    :goto_1
    if-ge v2, v1, :cond_1

    .line 1125
    invoke-virtual {v6, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1126
    add-int/lit8 v2, v2, 0x1

    .line 1127
    if-ne v0, v4, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1128
    :cond_3
    const/16 v4, 0x29

    if-ne v0, v4, :cond_4

    add-int/lit8 v3, v3, -0x1

    if-gtz v3, :cond_4

    goto :goto_0

    :cond_4
    const/16 v4, 0x28

    goto :goto_1

    .line 1132
    .end local v3    # "depth":I
    :cond_5
    const/16 v3, 0x30

    if-gt v3, v0, :cond_1f

    const/16 v3, 0x39

    if-gt v0, v3, :cond_1f

    .line 1133
    add-int/lit8 v3, v0, -0x30

    .line 1134
    .end local v16    # "n":I
    .local v3, "n":I
    :goto_2
    if-ge v2, v1, :cond_6

    invoke-virtual {v6, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move v0, v4

    move-wide/from16 v30, v7

    const/16 v7, 0x30

    .end local v7    # "d":D
    .local v30, "d":D
    if-gt v7, v4, :cond_7

    const/16 v4, 0x39

    if-gt v0, v4, :cond_7

    .line 1135
    mul-int/lit8 v4, v3, 0xa

    add-int/2addr v4, v0

    add-int/lit8 v3, v4, -0x30

    .line 1136
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v7, v30

    goto :goto_2

    .line 1134
    .end local v30    # "d":D
    .restart local v7    # "d":D
    :cond_6
    move-wide/from16 v30, v7

    .line 1146
    .end local v7    # "d":D
    .restart local v30    # "d":D
    :cond_7
    const/16 v4, 0x3c

    const/16 v7, 0x2b

    if-eq v5, v7, :cond_1b

    const/16 v7, 0x2d

    if-ne v5, v7, :cond_8

    goto/16 :goto_6

    .line 1156
    :cond_8
    const/16 v7, 0x46

    if-ge v3, v7, :cond_16

    const/16 v7, 0x2f

    if-ne v5, v7, :cond_9

    if-ltz v10, :cond_9

    if-ltz v11, :cond_9

    if-gez v9, :cond_9

    goto/16 :goto_3

    .line 1161
    :cond_9
    const/16 v7, 0x3a

    if-ne v0, v7, :cond_c

    .line 1162
    if-gez v12, :cond_a

    move v4, v3

    move/from16 v16, v3

    move v12, v4

    move v8, v5

    .end local v12    # "hour":I
    .local v4, "hour":I
    goto/16 :goto_8

    .line 1163
    .end local v4    # "hour":I
    .restart local v12    # "hour":I
    :cond_a
    if-gez v13, :cond_b

    move v4, v3

    move/from16 v16, v3

    move v13, v4

    move v8, v5

    .end local v13    # "min":I
    .local v4, "min":I
    goto/16 :goto_8

    .line 1164
    .end local v4    # "min":I
    .restart local v13    # "min":I
    :cond_b
    return-wide v20

    .line 1165
    :cond_c
    const/16 v7, 0x2f

    if-ne v0, v7, :cond_f

    .line 1166
    if-gez v10, :cond_d

    add-int/lit8 v4, v3, -0x1

    move/from16 v16, v3

    move v10, v4

    move v8, v5

    .end local v10    # "mon":I
    .local v4, "mon":I
    goto/16 :goto_8

    .line 1167
    .end local v4    # "mon":I
    .restart local v10    # "mon":I
    :cond_d
    if-gez v11, :cond_e

    move v4, v3

    move/from16 v16, v3

    move v11, v4

    move v8, v5

    .end local v11    # "mday":I
    .local v4, "mday":I
    goto/16 :goto_8

    .line 1168
    .end local v4    # "mday":I
    .restart local v11    # "mday":I
    :cond_e
    return-wide v20

    .line 1169
    :cond_f
    if-ge v2, v1, :cond_10

    const/16 v7, 0x2c

    if-eq v0, v7, :cond_10

    const/16 v7, 0x20

    if-le v0, v7, :cond_10

    const/16 v7, 0x2d

    if-eq v0, v7, :cond_10

    .line 1170
    return-wide v20

    .line 1171
    :cond_10
    if-eqz v19, :cond_12

    if-ge v3, v4, :cond_12

    .line 1173
    const-wide/16 v7, 0x0

    cmpg-double v4, v17, v7

    if-gez v4, :cond_11

    int-to-double v7, v3

    sub-double v17, v17, v7

    move/from16 v16, v3

    move v8, v5

    goto/16 :goto_8

    .line 1174
    :cond_11
    int-to-double v7, v3

    add-double v17, v17, v7

    move/from16 v16, v3

    move v8, v5

    goto/16 :goto_8

    .line 1175
    :cond_12
    if-ltz v12, :cond_13

    if-gez v13, :cond_13

    .line 1176
    move v4, v3

    move/from16 v16, v3

    move v13, v4

    move v8, v5

    .end local v13    # "min":I
    .local v4, "min":I
    goto/16 :goto_8

    .line 1177
    .end local v4    # "min":I
    .restart local v13    # "min":I
    :cond_13
    if-ltz v13, :cond_14

    if-gez v14, :cond_14

    .line 1178
    move v4, v3

    move/from16 v16, v3

    move v14, v4

    move v8, v5

    .end local v14    # "sec":I
    .local v4, "sec":I
    goto :goto_8

    .line 1179
    .end local v4    # "sec":I
    .restart local v14    # "sec":I
    :cond_14
    if-gez v11, :cond_15

    .line 1180
    move v4, v3

    move/from16 v16, v3

    move v11, v4

    move v8, v5

    .end local v11    # "mday":I
    .local v4, "mday":I
    goto :goto_8

    .line 1182
    .end local v4    # "mday":I
    .restart local v11    # "mday":I
    :cond_15
    return-wide v20

    .line 1157
    :cond_16
    :goto_3
    if-ltz v9, :cond_17

    return-wide v20

    .line 1158
    :cond_17
    const/16 v4, 0x20

    if-le v0, v4, :cond_19

    const/16 v4, 0x2c

    if-eq v0, v4, :cond_19

    const/16 v4, 0x2f

    if-eq v0, v4, :cond_19

    if-lt v2, v1, :cond_18

    goto :goto_4

    .line 1160
    :cond_18
    return-wide v20

    .line 1159
    :cond_19
    :goto_4
    const/16 v4, 0x64

    if-ge v3, v4, :cond_1a

    add-int/lit16 v4, v3, 0x76c

    goto :goto_5

    :cond_1a
    move v4, v3

    :goto_5
    move/from16 v16, v3

    move v9, v4

    move v8, v5

    .end local v9    # "year":I
    .local v4, "year":I
    goto :goto_8

    .line 1148
    .end local v4    # "year":I
    .restart local v9    # "year":I
    :cond_1b
    :goto_6
    const/4 v7, 0x1

    .line 1151
    .end local v19    # "seenplusminus":Z
    .local v7, "seenplusminus":Z
    const/16 v8, 0x18

    if-ge v3, v8, :cond_1c

    mul-int/lit8 v3, v3, 0x3c

    goto :goto_7

    .line 1152
    :cond_1c
    rem-int/lit8 v8, v3, 0x64

    div-int/lit8 v16, v3, 0x64

    mul-int/lit8 v16, v16, 0x3c

    add-int v3, v8, v16

    .line 1153
    :goto_7
    const/16 v4, 0x2b

    if-ne v5, v4, :cond_1d

    neg-int v3, v3

    .line 1154
    :cond_1d
    const-wide/16 v24, 0x0

    cmpl-double v4, v17, v24

    if-eqz v4, :cond_1e

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    cmpl-double v4, v17, v22

    if-eqz v4, :cond_1e

    return-wide v20

    .line 1155
    :cond_1e
    move v8, v5

    .end local v5    # "prevc":C
    .local v8, "prevc":C
    int-to-double v4, v3

    move/from16 v16, v3

    move-wide/from16 v17, v4

    move/from16 v19, v7

    .line 1184
    .end local v3    # "n":I
    .end local v7    # "seenplusminus":Z
    .restart local v16    # "n":I
    .restart local v19    # "seenplusminus":Z
    :goto_8
    const/4 v5, 0x0

    move-wide/from16 v7, v30

    .end local v8    # "prevc":C
    .restart local v5    # "prevc":C
    goto/16 :goto_0

    .line 1132
    .end local v30    # "d":D
    .local v7, "d":D
    :cond_1f
    move-wide/from16 v30, v7

    move v8, v5

    .line 1185
    .end local v5    # "prevc":C
    .end local v7    # "d":D
    .restart local v8    # "prevc":C
    .restart local v30    # "d":D
    const/16 v3, 0x2f

    if-eq v0, v3, :cond_30

    const/16 v3, 0x3a

    if-eq v0, v3, :cond_30

    const/16 v3, 0x2b

    if-eq v0, v3, :cond_30

    const/16 v3, 0x2d

    if-ne v0, v3, :cond_20

    move/from16 v26, v8

    move/from16 v27, v15

    move v15, v1

    goto/16 :goto_f

    .line 1188
    :cond_20
    add-int/lit8 v7, v2, -0x1

    move v5, v2

    .line 1189
    .end local v2    # "i":I
    .local v5, "i":I
    .local v7, "st":I
    :goto_9
    if-ge v5, v1, :cond_24

    .line 1190
    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1191
    const/16 v2, 0x41

    if-gt v2, v0, :cond_21

    const/16 v2, 0x5a

    if-le v0, v2, :cond_22

    :cond_21
    const/16 v2, 0x61

    if-gt v2, v0, :cond_23

    const/16 v2, 0x7a

    if-le v0, v2, :cond_22

    goto :goto_a

    .line 1192
    :cond_22
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 1194
    :cond_23
    :goto_a
    move/from16 v22, v0

    goto :goto_b

    .line 1189
    :cond_24
    move/from16 v22, v0

    .line 1194
    .end local v0    # "c":C
    .local v22, "c":C
    :goto_b
    sub-int v4, v5, v7

    .line 1195
    .local v4, "letterCount":I
    const/4 v3, 0x2

    if-ge v4, v3, :cond_25

    return-wide v20

    .line 1201
    :cond_25
    const-string v2, "am;pm;monday;tuesday;wednesday;thursday;friday;saturday;sunday;january;february;march;april;may;june;july;august;september;october;november;december;gmt;ut;utc;est;edt;cst;cdt;mst;mdt;pst;pdt;"

    .line 1208
    .local v2, "wtb":Ljava/lang/String;
    const/4 v0, 0x0

    .line 1209
    .local v0, "index":I
    const/16 v23, 0x0

    move/from16 v46, v23

    move/from16 v23, v1

    move/from16 v1, v46

    .line 1210
    .local v1, "wtbOffset":I
    .local v23, "limit":I
    :goto_c
    const/16 v3, 0x3b

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v25

    .line 1211
    .local v25, "wtbNext":I
    if-gez v25, :cond_26

    return-wide v20

    .line 1212
    :cond_26
    const/4 v3, 0x1

    move/from16 v26, v8

    move v8, v0

    .end local v0    # "index":I
    .local v8, "index":I
    .local v26, "prevc":C
    move-object v0, v2

    move/from16 v27, v15

    move/from16 v15, v23

    move/from16 v23, v1

    .end local v1    # "wtbOffset":I
    .local v15, "limit":I
    .local v23, "wtbOffset":I
    .local v27, "si":C
    move v1, v3

    move-object/from16 v28, v2

    .end local v2    # "wtb":Ljava/lang/String;
    .local v28, "wtb":Ljava/lang/String;
    move/from16 v2, v23

    move-object/from16 v3, p1

    move/from16 v24, v4

    .end local v4    # "letterCount":I
    .local v24, "letterCount":I
    move v4, v7

    move/from16 v29, v5

    .end local v5    # "i":I
    .local v29, "i":I
    move/from16 v5, v24

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1216
    .end local v23    # "wtbOffset":I
    .end local v25    # "wtbNext":I
    const/16 v0, 0xc

    const/4 v1, 0x2

    if-ge v8, v1, :cond_2a

    .line 1221
    if-gt v12, v0, :cond_29

    if-gez v12, :cond_27

    goto :goto_d

    .line 1223
    :cond_27
    if-nez v8, :cond_28

    .line 1225
    if-ne v12, v0, :cond_2e

    const/4 v0, 0x0

    move v12, v0

    .end local v12    # "hour":I
    .local v0, "hour":I
    goto/16 :goto_e

    .line 1228
    .end local v0    # "hour":I
    .restart local v12    # "hour":I
    :cond_28
    if-eq v12, v0, :cond_2e

    add-int/lit8 v12, v12, 0xc

    goto/16 :goto_e

    .line 1222
    :cond_29
    :goto_d
    return-wide v20

    .line 1230
    :cond_2a
    add-int/lit8 v1, v8, -0x2

    .end local v8    # "index":I
    .local v1, "index":I
    const/4 v2, 0x7

    if-ge v1, v2, :cond_2b

    goto/16 :goto_e

    .line 1232
    :cond_2b
    add-int/lit8 v1, v1, -0x7

    if-ge v1, v0, :cond_2d

    .line 1234
    if-gez v10, :cond_2c

    .line 1235
    move v0, v1

    move v10, v0

    .end local v10    # "mon":I
    .local v0, "mon":I
    goto :goto_e

    .line 1237
    .end local v0    # "mon":I
    .restart local v10    # "mon":I
    :cond_2c
    return-wide v20

    .line 1240
    :cond_2d
    add-int/lit8 v1, v1, -0xc

    .line 1242
    packed-switch v1, :pswitch_data_0

    .line 1277
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_e

    .line 1274
    :pswitch_0
    const-wide v2, 0x407a400000000000L    # 420.0

    .line 1275
    .end local v17    # "tzoffset":D
    .local v2, "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1271
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_1
    const-wide/high16 v2, 0x407e000000000000L    # 480.0

    .line 1272
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1268
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_2
    const-wide v2, 0x4076800000000000L    # 360.0

    .line 1269
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1265
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_3
    const-wide v2, 0x407a400000000000L    # 420.0

    .line 1266
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1262
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_4
    const-wide v2, 0x4072c00000000000L    # 300.0

    .line 1263
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1259
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_5
    const-wide v2, 0x4076800000000000L    # 360.0

    .line 1260
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1256
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_6
    const-wide/high16 v2, 0x406e000000000000L    # 240.0

    .line 1257
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1253
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_7
    const-wide v2, 0x4072c00000000000L    # 300.0

    .line 1254
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1250
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_8
    const-wide/16 v2, 0x0

    .line 1251
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1247
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_9
    const-wide/16 v2, 0x0

    .line 1248
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    goto :goto_e

    .line 1244
    .end local v2    # "tzoffset":D
    .restart local v17    # "tzoffset":D
    :pswitch_a
    const-wide/16 v2, 0x0

    .line 1245
    .end local v17    # "tzoffset":D
    .restart local v2    # "tzoffset":D
    move-wide/from16 v17, v2

    .line 1280
    .end local v1    # "index":I
    .end local v2    # "tzoffset":D
    .end local v7    # "st":I
    .end local v24    # "letterCount":I
    .end local v28    # "wtb":Ljava/lang/String;
    .restart local v17    # "tzoffset":D
    :cond_2e
    :goto_e
    move v1, v15

    move/from16 v0, v22

    move/from16 v5, v26

    move/from16 v15, v27

    move/from16 v2, v29

    move-wide/from16 v7, v30

    goto/16 :goto_0

    .line 1213
    .restart local v7    # "st":I
    .restart local v8    # "index":I
    .restart local v23    # "wtbOffset":I
    .restart local v24    # "letterCount":I
    .restart local v25    # "wtbNext":I
    .restart local v28    # "wtb":Ljava/lang/String;
    :cond_2f
    const/4 v1, 0x2

    add-int/lit8 v0, v25, 0x1

    .line 1214
    .end local v23    # "wtbOffset":I
    .local v0, "wtbOffset":I
    nop

    .end local v25    # "wtbNext":I
    add-int/lit8 v2, v8, 0x1

    .line 1215
    .end local v8    # "index":I
    .local v2, "index":I
    move v3, v1

    move/from16 v23, v15

    move/from16 v4, v24

    move/from16 v8, v26

    move/from16 v15, v27

    move/from16 v5, v29

    move v1, v0

    move v0, v2

    move-object/from16 v2, v28

    goto/16 :goto_c

    .line 1185
    .end local v7    # "st":I
    .end local v22    # "c":C
    .end local v24    # "letterCount":I
    .end local v26    # "prevc":C
    .end local v27    # "si":C
    .end local v28    # "wtb":Ljava/lang/String;
    .end local v29    # "i":I
    .local v0, "c":C
    .local v1, "limit":I
    .local v2, "i":I
    .local v8, "prevc":C
    .local v15, "si":C
    :cond_30
    move/from16 v26, v8

    move/from16 v27, v15

    move v15, v1

    .line 1186
    .end local v1    # "limit":I
    .end local v8    # "prevc":C
    .local v15, "limit":I
    .restart local v26    # "prevc":C
    .restart local v27    # "si":C
    :goto_f
    move v5, v0

    move v1, v15

    move/from16 v15, v27

    move-wide/from16 v7, v30

    .end local v26    # "prevc":C
    .local v5, "prevc":C
    goto/16 :goto_0

    .line 1112
    .end local v27    # "si":C
    .end local v30    # "d":D
    .restart local v1    # "limit":I
    .local v7, "d":D
    .local v15, "si":C
    :cond_31
    move/from16 v26, v5

    move-wide/from16 v30, v7

    move/from16 v27, v15

    move v15, v1

    .line 1113
    .end local v1    # "limit":I
    .end local v5    # "prevc":C
    .end local v7    # "d":D
    .local v15, "limit":I
    .restart local v26    # "prevc":C
    .restart local v27    # "si":C
    .restart local v30    # "d":D
    :goto_10
    if-ge v2, v15, :cond_33

    .line 1114
    invoke-virtual {v6, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1115
    .end local v27    # "si":C
    .local v1, "si":C
    const/16 v3, 0x2d

    if-ne v0, v3, :cond_32

    const/16 v3, 0x30

    if-gt v3, v1, :cond_32

    const/16 v3, 0x39

    if-gt v1, v3, :cond_32

    .line 1116
    move v5, v0

    move-wide/from16 v7, v30

    move/from16 v46, v15

    move v15, v1

    move/from16 v1, v46

    .end local v26    # "prevc":C
    .restart local v5    # "prevc":C
    goto/16 :goto_0

    .line 1109
    .end local v5    # "prevc":C
    .restart local v26    # "prevc":C
    :cond_32
    move/from16 v5, v26

    move-wide/from16 v7, v30

    move/from16 v46, v15

    move v15, v1

    move/from16 v1, v46

    goto/16 :goto_0

    .line 1113
    .end local v1    # "si":C
    .restart local v27    # "si":C
    :cond_33
    move v1, v15

    move/from16 v5, v26

    move/from16 v15, v27

    move-wide/from16 v7, v30

    goto/16 :goto_0

    .line 1282
    .end local v26    # "prevc":C
    .end local v27    # "si":C
    .end local v30    # "d":D
    .local v1, "limit":I
    .restart local v5    # "prevc":C
    .restart local v7    # "d":D
    .local v15, "si":C
    :cond_34
    move/from16 v26, v5

    move-wide/from16 v30, v7

    move/from16 v27, v15

    move v15, v1

    .end local v1    # "limit":I
    .end local v5    # "prevc":C
    .end local v7    # "d":D
    .local v15, "limit":I
    .restart local v26    # "prevc":C
    .restart local v27    # "si":C
    .restart local v30    # "d":D
    if-ltz v9, :cond_3a

    if-ltz v10, :cond_3a

    if-gez v11, :cond_35

    move-object/from16 v3, p0

    move/from16 v24, v0

    move/from16 v25, v9

    move/from16 v28, v10

    move/from16 v29, v11

    goto :goto_11

    .line 1283
    :cond_35
    if-gez v14, :cond_36

    const/4 v14, 0x0

    .line 1284
    :cond_36
    if-gez v13, :cond_37

    const/4 v13, 0x0

    .line 1285
    :cond_37
    if-gez v12, :cond_38

    const/4 v12, 0x0

    .line 1287
    :cond_38
    int-to-double v3, v9

    int-to-double v7, v10

    move v5, v0

    .end local v0    # "c":C
    .local v5, "c":C
    int-to-double v0, v11

    move/from16 v24, v5

    .end local v5    # "c":C
    .local v24, "c":C
    int-to-double v5, v12

    move/from16 v25, v9

    move/from16 v28, v10

    .end local v9    # "year":I
    .end local v10    # "mon":I
    .local v25, "year":I
    .local v28, "mon":I
    int-to-double v9, v13

    move/from16 v29, v11

    move/from16 v20, v12

    .end local v11    # "mday":I
    .end local v12    # "hour":I
    .local v20, "hour":I
    .local v29, "mday":I
    int-to-double v11, v14

    const-wide/16 v44, 0x0

    move-wide/from16 v32, v3

    move-wide/from16 v34, v7

    move-wide/from16 v36, v0

    move-wide/from16 v38, v5

    move-wide/from16 v40, v9

    move-wide/from16 v42, v11

    invoke-static/range {v32 .. v45}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v0

    .line 1288
    .local v0, "msec":D
    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    cmpl-double v3, v17, v3

    if-nez v3, :cond_39

    .line 1290
    move-object/from16 v3, p0

    invoke-static {v3, v0, v1}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v4

    return-wide v4

    .line 1292
    :cond_39
    move-object/from16 v3, p0

    const-wide v4, 0x40ed4c0000000000L    # 60000.0

    mul-double v4, v4, v17

    add-double/2addr v4, v0

    return-wide v4

    .line 1282
    .end local v20    # "hour":I
    .end local v24    # "c":C
    .end local v25    # "year":I
    .end local v28    # "mon":I
    .end local v29    # "mday":I
    .local v0, "c":C
    .restart local v9    # "year":I
    .restart local v10    # "mon":I
    .restart local v11    # "mday":I
    .restart local v12    # "hour":I
    :cond_3a
    move-object/from16 v3, p0

    move/from16 v24, v0

    move/from16 v25, v9

    move/from16 v28, v10

    move/from16 v29, v11

    .end local v0    # "c":C
    .end local v9    # "year":I
    .end local v10    # "mon":I
    .end local v11    # "mday":I
    .restart local v24    # "c":C
    .restart local v25    # "year":I
    .restart local v28    # "mon":I
    .restart local v29    # "mday":I
    :goto_11
    return-wide v20

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 28
    new-instance v0, Lorg/mozilla/javascript/NativeDate;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeDate;-><init>()V

    .line 30
    .local v0, "obj":Lorg/mozilla/javascript/NativeDate;
    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 31
    const/16 v1, 0x2f

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeDate;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 32
    return-void
.end method

.method private static internalUTC(Lorg/mozilla/javascript/Context;D)D
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 801
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-double v0, v0

    sub-double v0, p1, v0

    .line 802
    .local v0, "local":D
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    sub-double v2, v0, v2

    return-wide v2
.end method

.method private static jsConstructor(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1362
    new-instance v0, Lorg/mozilla/javascript/NativeDate;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeDate;-><init>()V

    .line 1366
    .local v0, "obj":Lorg/mozilla/javascript/NativeDate;
    array-length v1, p1

    if-nez v1, :cond_0

    .line 1367
    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1368
    return-object v0

    .line 1372
    :cond_0
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 1373
    const/4 v1, 0x0

    aget-object v1, p1, v1

    .line 1374
    .local v1, "arg0":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeDate;

    if-eqz v2, :cond_1

    .line 1375
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeDate;

    iget-wide v2, v2, Lorg/mozilla/javascript/NativeDate;->date:D

    iput-wide v2, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1376
    return-object v0

    .line 1378
    :cond_1
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_2

    .line 1379
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lorg/mozilla/javascript/Scriptable;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    .line 1382
    :cond_2
    instance-of v2, v1, Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    .line 1384
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lorg/mozilla/javascript/NativeDate;->date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v2

    .local v2, "date":D
    goto :goto_0

    .line 1387
    .end local v2    # "date":D
    :cond_3
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v2

    .line 1389
    .restart local v2    # "date":D
    :goto_0
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v4

    iput-wide v4, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1390
    return-object v0

    .line 1393
    .end local v1    # "arg0":Ljava/lang/Object;
    .end local v2    # "date":D
    :cond_4
    invoke-static {p1}, Lorg/mozilla/javascript/NativeDate;->date_msecFromArgs([Ljava/lang/Object;)D

    move-result-wide v1

    .line 1395
    .local v1, "time":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {p0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v3

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v1

    .line 1397
    :cond_5
    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1399
    return-object v0
.end method

.method private static jsStaticFunction_UTC([Ljava/lang/Object;)D
    .locals 2
    .param p0, "args"    # [Ljava/lang/Object;

    .line 917
    array-length v0, p0

    if-nez v0, :cond_0

    .line 918
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 920
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->date_msecFromArgs([Ljava/lang/Object;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private static js_toISOString(D)Ljava/lang/String;
    .locals 5
    .param p0, "t"    # D

    .line 1449
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1451
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v1

    .line 1452
    .local v1, "year":I
    const/4 v2, 0x6

    const/16 v3, 0x2d

    if-gez v1, :cond_0

    .line 1453
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1454
    neg-int v4, v1

    invoke-static {v0, v4, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    goto :goto_0

    .line 1455
    :cond_0
    const/16 v4, 0x270f

    if-le v1, v4, :cond_1

    .line 1456
    const/16 v4, 0x2b

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1457
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    goto :goto_0

    .line 1459
    :cond_1
    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1461
    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1462
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1463
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1464
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1465
    const/16 v2, 0x54

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1466
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1467
    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1468
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1469
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1470
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1471
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1472
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1473
    const/16 v2, 0x5a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1474
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static js_toUTCString(D)Ljava/lang/String;
    .locals 5
    .param p0, "date"    # D

    .line 1424
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1426
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->appendWeekDayName(Ljava/lang/StringBuilder;I)V

    .line 1427
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1428
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1429
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1430
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v3

    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeDate;->appendMonthName(Ljava/lang/StringBuilder;I)V

    .line 1431
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1432
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v3

    .line 1433
    .local v3, "year":I
    if-gez v3, :cond_0

    .line 1434
    const/16 v4, 0x2d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1435
    neg-int v3, v3

    .line 1437
    :cond_0
    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1438
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1439
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v1

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1440
    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1441
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v4

    invoke-static {v0, v4, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1442
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1443
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v1

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1444
    const-string v1, " GMT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1445
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static makeDate(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D
    .locals 22
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "date"    # D
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "methodId"    # I

    .line 1627
    move-object/from16 v0, p3

    array-length v1, v0

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    if-nez v1, :cond_0

    .line 1628
    return-wide v2

    .line 1632
    :cond_0
    const/4 v1, 0x1

    .line 1633
    .local v1, "local":Z
    packed-switch p4, :pswitch_data_0

    .line 1656
    move-object/from16 v14, p0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1649
    :pswitch_0
    const/4 v1, 0x0

    .line 1652
    :pswitch_1
    const/4 v4, 0x3

    .line 1653
    .local v4, "maxargs":I
    goto :goto_0

    .line 1642
    .end local v4    # "maxargs":I
    :pswitch_2
    const/4 v1, 0x0

    .line 1645
    :pswitch_3
    const/4 v4, 0x2

    .line 1646
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1635
    .end local v4    # "maxargs":I
    :pswitch_4
    const/4 v1, 0x0

    .line 1638
    :pswitch_5
    const/4 v4, 0x1

    .line 1639
    .restart local v4    # "maxargs":I
    nop

    .line 1659
    :goto_0
    const/4 v5, 0x0

    .line 1660
    .local v5, "hasNaN":Z
    array-length v6, v0

    if-ge v6, v4, :cond_1

    array-length v6, v0

    goto :goto_1

    :cond_1
    move v6, v4

    .line 1661
    .local v6, "numNums":I
    :goto_1
    const/4 v7, 0x1

    if-gt v7, v6, :cond_d

    const/4 v8, 0x3

    if-gt v6, v8, :cond_d

    .line 1662
    new-array v9, v8, [D

    .line 1663
    .local v9, "nums":[D
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    if-ge v10, v6, :cond_4

    .line 1664
    aget-object v11, v0, v10

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v11

    .line 1665
    .local v11, "d":D
    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v13

    if-nez v13, :cond_3

    invoke-static {v11, v12}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v13

    if-eqz v13, :cond_2

    goto :goto_3

    .line 1668
    :cond_2
    invoke-static {v11, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(D)D

    move-result-wide v13

    aput-wide v13, v9, v10

    goto :goto_4

    .line 1666
    :cond_3
    :goto_3
    const/4 v5, 0x1

    .line 1663
    .end local v11    # "d":D
    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1673
    .end local v10    # "i":I
    :cond_4
    if-eqz v5, :cond_5

    .line 1674
    return-wide v2

    .line 1677
    :cond_5
    const/4 v10, 0x0

    .restart local v10    # "i":I
    move v11, v6

    .line 1683
    .local v11, "stop":I
    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 1684
    if-ge v4, v8, :cond_6

    .line 1685
    return-wide v2

    .line 1687
    :cond_6
    const-wide/16 v2, 0x0

    .local v2, "lorutime":D
    goto :goto_5

    .line 1689
    .end local v2    # "lorutime":D
    :cond_7
    if-eqz v1, :cond_8

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    .restart local v2    # "lorutime":D
    goto :goto_5

    .line 1690
    .end local v2    # "lorutime":D
    :cond_8
    move-wide/from16 v2, p1

    .line 1693
    .restart local v2    # "lorutime":D
    :goto_5
    if-lt v4, v8, :cond_9

    if-ge v10, v11, :cond_9

    add-int/lit8 v8, v10, 0x1

    .end local v10    # "i":I
    .local v8, "i":I
    aget-wide v12, v9, v10

    move v10, v8

    move-wide/from16 v18, v12

    .local v12, "year":D
    goto :goto_6

    .line 1694
    .end local v8    # "i":I
    .end local v12    # "year":D
    .restart local v10    # "i":I
    :cond_9
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v8

    int-to-double v12, v8

    move-wide/from16 v18, v12

    .line 1696
    .local v18, "year":D
    :goto_6
    const/4 v8, 0x2

    if-lt v4, v8, :cond_a

    if-ge v10, v11, :cond_a

    add-int/lit8 v8, v10, 0x1

    .end local v10    # "i":I
    .restart local v8    # "i":I
    aget-wide v12, v9, v10

    move v10, v8

    move-wide/from16 v20, v12

    .local v12, "month":D
    goto :goto_7

    .line 1697
    .end local v8    # "i":I
    .end local v12    # "month":D
    .restart local v10    # "i":I
    :cond_a
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v8

    int-to-double v12, v8

    move-wide/from16 v20, v12

    .line 1699
    .local v20, "month":D
    :goto_7
    if-lt v4, v7, :cond_b

    if-ge v10, v11, :cond_b

    add-int/lit8 v7, v10, 0x1

    .end local v10    # "i":I
    .local v7, "i":I
    aget-wide v12, v9, v10

    move v10, v7

    move-wide v7, v12

    .local v12, "day":D
    goto :goto_8

    .line 1700
    .end local v7    # "i":I
    .end local v12    # "day":D
    .restart local v10    # "i":I
    :cond_b
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v7

    int-to-double v12, v7

    move-wide v7, v12

    .line 1702
    .local v7, "day":D
    :goto_8
    move-wide/from16 v12, v18

    move-wide/from16 v14, v20

    move-wide/from16 v16, v7

    invoke-static/range {v12 .. v17}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v7

    .line 1703
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v12

    invoke-static {v7, v8, v12, v13}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v12

    .line 1705
    .local v12, "result":D
    if-eqz v1, :cond_c

    move-object/from16 v14, p0

    invoke-static {v14, v12, v13}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v12

    goto :goto_9

    :cond_c
    move-object/from16 v14, p0

    .line 1707
    :goto_9
    invoke-static {v12, v13}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v15

    return-wide v15

    .line 1661
    .end local v2    # "lorutime":D
    .end local v7    # "day":D
    .end local v9    # "nums":[D
    .end local v10    # "i":I
    .end local v11    # "stop":I
    .end local v12    # "result":D
    .end local v18    # "year":D
    .end local v20    # "month":D
    :cond_d
    move-object/from16 v14, p0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    :pswitch_data_0
    .packed-switch 0x27
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static makeTime(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D
    .locals 27
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "date"    # D
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "methodId"    # I

    .line 1531
    move-object/from16 v0, p3

    array-length v1, v0

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    if-nez v1, :cond_0

    .line 1541
    return-wide v2

    .line 1545
    :cond_0
    const/4 v1, 0x1

    .line 1546
    .local v1, "local":Z
    packed-switch p4, :pswitch_data_0

    .line 1576
    move-object/from16 v7, p0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1569
    :pswitch_0
    const/4 v1, 0x0

    .line 1572
    :pswitch_1
    const/4 v4, 0x4

    .line 1573
    .local v4, "maxargs":I
    goto :goto_0

    .line 1562
    .end local v4    # "maxargs":I
    :pswitch_2
    const/4 v1, 0x0

    .line 1565
    :pswitch_3
    const/4 v4, 0x3

    .line 1566
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1555
    .end local v4    # "maxargs":I
    :pswitch_4
    const/4 v1, 0x0

    .line 1558
    :pswitch_5
    const/4 v4, 0x2

    .line 1559
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1548
    .end local v4    # "maxargs":I
    :pswitch_6
    const/4 v1, 0x0

    .line 1551
    :pswitch_7
    const/4 v4, 0x1

    .line 1552
    .restart local v4    # "maxargs":I
    nop

    .line 1579
    :goto_0
    const/4 v5, 0x0

    .line 1580
    .local v5, "hasNaN":Z
    array-length v6, v0

    if-ge v6, v4, :cond_1

    array-length v6, v0

    goto :goto_1

    :cond_1
    move v6, v4

    .line 1581
    .local v6, "numNums":I
    :goto_1
    const/4 v7, 0x4

    if-gt v6, v7, :cond_d

    .line 1582
    new-array v8, v7, [D

    .line 1583
    .local v8, "nums":[D
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    if-ge v9, v6, :cond_4

    .line 1584
    aget-object v10, v0, v9

    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v10

    .line 1585
    .local v10, "d":D
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-static {v10, v11}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_3

    .line 1588
    :cond_2
    invoke-static {v10, v11}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(D)D

    move-result-wide v12

    aput-wide v12, v8, v9

    goto :goto_4

    .line 1586
    :cond_3
    :goto_3
    const/4 v5, 0x1

    .line 1583
    .end local v10    # "d":D
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 1594
    .end local v9    # "i":I
    :cond_4
    if-nez v5, :cond_c

    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-eqz v9, :cond_5

    move-object/from16 v7, p0

    goto/16 :goto_b

    .line 1598
    :cond_5
    const/4 v2, 0x0

    .local v2, "i":I
    move v3, v6

    .line 1602
    .local v3, "stop":I
    if-eqz v1, :cond_6

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v9

    .local v9, "lorutime":D
    goto :goto_5

    .line 1603
    .end local v9    # "lorutime":D
    :cond_6
    move-wide/from16 v9, p1

    .line 1605
    .restart local v9    # "lorutime":D
    :goto_5
    if-lt v4, v7, :cond_7

    if-ge v2, v3, :cond_7

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .local v7, "i":I
    aget-wide v11, v8, v2

    move v2, v7

    move-wide/from16 v19, v11

    .local v11, "hour":D
    goto :goto_6

    .line 1606
    .end local v7    # "i":I
    .end local v11    # "hour":D
    .restart local v2    # "i":I
    :cond_7
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v7

    int-to-double v11, v7

    move-wide/from16 v19, v11

    .line 1608
    .local v19, "hour":D
    :goto_6
    const/4 v7, 0x3

    if-lt v4, v7, :cond_8

    if-ge v2, v3, :cond_8

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .restart local v7    # "i":I
    aget-wide v11, v8, v2

    move v2, v7

    move-wide/from16 v21, v11

    .local v11, "min":D
    goto :goto_7

    .line 1609
    .end local v7    # "i":I
    .end local v11    # "min":D
    .restart local v2    # "i":I
    :cond_8
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v7

    int-to-double v11, v7

    move-wide/from16 v21, v11

    .line 1611
    .local v21, "min":D
    :goto_7
    const/4 v7, 0x2

    if-lt v4, v7, :cond_9

    if-ge v2, v3, :cond_9

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .restart local v7    # "i":I
    aget-wide v11, v8, v2

    move v2, v7

    move-wide/from16 v23, v11

    .local v11, "sec":D
    goto :goto_8

    .line 1612
    .end local v7    # "i":I
    .end local v11    # "sec":D
    .restart local v2    # "i":I
    :cond_9
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v7

    int-to-double v11, v7

    move-wide/from16 v23, v11

    .line 1614
    .local v23, "sec":D
    :goto_8
    const/4 v7, 0x1

    if-lt v4, v7, :cond_a

    if-ge v2, v3, :cond_a

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .restart local v7    # "i":I
    aget-wide v11, v8, v2

    move v2, v7

    move-wide/from16 v25, v11

    .local v11, "msec":D
    goto :goto_9

    .line 1615
    .end local v7    # "i":I
    .end local v11    # "msec":D
    .restart local v2    # "i":I
    :cond_a
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v7

    int-to-double v11, v7

    move-wide/from16 v25, v11

    .line 1617
    .local v25, "msec":D
    :goto_9
    move-wide/from16 v11, v19

    move-wide/from16 v13, v21

    move-wide/from16 v15, v23

    move-wide/from16 v17, v25

    invoke-static/range {v11 .. v18}, Lorg/mozilla/javascript/NativeDate;->MakeTime(DDDD)D

    move-result-wide v11

    .line 1618
    .local v11, "time":D
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v13

    invoke-static {v13, v14, v11, v12}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v13

    .line 1620
    .local v13, "result":D
    if-eqz v1, :cond_b

    move-object/from16 v7, p0

    invoke-static {v7, v13, v14}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v13

    goto :goto_a

    :cond_b
    move-object/from16 v7, p0

    .line 1622
    :goto_a
    invoke-static {v13, v14}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v15

    return-wide v15

    .line 1594
    .end local v2    # "i":I
    .end local v3    # "stop":I
    .end local v9    # "lorutime":D
    .end local v11    # "time":D
    .end local v13    # "result":D
    .end local v19    # "hour":D
    .end local v21    # "min":D
    .end local v23    # "sec":D
    .end local v25    # "msec":D
    :cond_c
    move-object/from16 v7, p0

    .line 1595
    :goto_b
    return-wide v2

    .line 1581
    .end local v8    # "nums":[D
    :cond_d
    move-object/from16 v7, p0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x1f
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

.method private static msFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 828
    const-wide v0, 0x408f400000000000L    # 1000.0

    rem-double v2, p0, v0

    .line 829
    .local v2, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    add-double/2addr v2, v0

    .line 830
    :cond_0
    double-to-int v0, v2

    return v0
.end method

.method private static now()D
    .locals 2

    .line 727
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-double v0, v0

    return-wide v0
.end method

.method private static parseISOString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D
    .locals 56
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "s"    # Ljava/lang/String;

    .line 934
    move-object/from16 v0, p1

    const/4 v1, -0x1

    .line 935
    .local v1, "ERROR":I
    const/4 v2, 0x0

    .local v2, "YEAR":I
    const/4 v3, 0x1

    .local v3, "MONTH":I
    const/4 v4, 0x2

    .line 936
    .local v4, "DAY":I
    const/4 v5, 0x3

    .local v5, "HOUR":I
    const/4 v6, 0x4

    .local v6, "MIN":I
    const/4 v7, 0x5

    .local v7, "SEC":I
    const/4 v8, 0x6

    .line 937
    .local v8, "MSEC":I
    const/4 v9, 0x7

    .local v9, "TZHOUR":I
    const/16 v10, 0x8

    .line 938
    .local v10, "TZMIN":I
    const/4 v11, 0x0

    .line 940
    .local v11, "state":I
    const/16 v12, 0x9

    new-array v12, v12, [I

    fill-array-data v12, :array_0

    .line 941
    .local v12, "values":[I
    const/4 v13, 0x0

    .line 942
    .local v13, "timeSpecified":Z
    const/4 v14, 0x4

    .local v14, "yearlen":I
    const/4 v15, 0x1

    .local v15, "yearmod":I
    const/16 v16, 0x1

    .line 943
    .local v16, "tzmod":I
    const/16 v17, 0x0

    move/from16 v18, v1

    .end local v1    # "ERROR":I
    .local v17, "i":I
    .local v18, "ERROR":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 944
    .local v1, "len":I
    move/from16 v19, v2

    .end local v2    # "YEAR":I
    .local v19, "YEAR":I
    if-eqz v1, :cond_3

    .line 945
    move/from16 v25, v3

    const/4 v2, 0x0

    .end local v3    # "MONTH":I
    .local v25, "MONTH":I
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 946
    .local v3, "c":C
    const/16 v2, 0x2b

    if-eq v3, v2, :cond_1

    const/16 v2, 0x2d

    if-ne v3, v2, :cond_0

    goto :goto_0

    .line 951
    :cond_0
    const/16 v2, 0x54

    if-ne v3, v2, :cond_4

    .line 953
    add-int/lit8 v17, v17, 0x1

    .line 954
    const/4 v11, 0x3

    move/from16 v2, v16

    goto :goto_2

    .line 948
    :cond_1
    :goto_0
    add-int/lit8 v17, v17, 0x1

    .line 949
    const/4 v14, 0x6

    .line 950
    const/16 v2, 0x2d

    if-ne v3, v2, :cond_2

    const/4 v2, -0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    :goto_1
    move v15, v2

    move/from16 v2, v16

    goto :goto_2

    .line 944
    .end local v25    # "MONTH":I
    .local v3, "MONTH":I
    :cond_3
    move/from16 v25, v3

    .line 958
    .end local v3    # "MONTH":I
    .restart local v25    # "MONTH":I
    :cond_4
    move/from16 v2, v16

    .end local v16    # "tzmod":I
    .local v2, "tzmod":I
    :goto_2
    const/16 v16, 0x5

    const/16 v26, 0x4

    const/16 v27, 0x2

    const/16 v29, 0x3

    const/4 v3, -0x1

    if-eq v11, v3, :cond_1c

    .line 959
    if-nez v11, :cond_5

    move v3, v14

    goto :goto_3

    :cond_5
    const/4 v3, 0x6

    if-ne v11, v3, :cond_6

    move/from16 v3, v29

    goto :goto_3

    :cond_6
    move/from16 v3, v27

    :goto_3
    add-int v3, v17, v3

    .line 960
    .local v3, "m":I
    if-le v3, v1, :cond_7

    .line 961
    const/4 v11, -0x1

    .line 962
    move/from16 v33, v4

    move/from16 v35, v5

    move/from16 v4, v17

    goto/16 :goto_13

    .line 965
    :cond_7
    const/16 v32, 0x0

    move/from16 v33, v4

    move/from16 v4, v17

    .line 966
    .end local v17    # "i":I
    .local v4, "i":I
    .local v32, "value":I
    .local v33, "DAY":I
    :goto_4
    if-ge v4, v3, :cond_a

    .line 967
    move/from16 v34, v3

    .end local v3    # "m":I
    .local v34, "m":I
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 968
    .local v3, "c":C
    move/from16 v35, v5

    .end local v5    # "HOUR":I
    .local v35, "HOUR":I
    const/16 v5, 0x30

    if-lt v3, v5, :cond_9

    const/16 v5, 0x39

    if-le v3, v5, :cond_8

    goto :goto_5

    .line 972
    :cond_8
    mul-int/lit8 v5, v32, 0xa

    add-int/lit8 v17, v3, -0x30

    add-int v32, v5, v17

    .line 966
    .end local v3    # "c":C
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v34

    move/from16 v5, v35

    goto :goto_4

    .line 969
    .restart local v3    # "c":C
    :cond_9
    :goto_5
    const/4 v11, -0x1

    .line 970
    goto/16 :goto_13

    .line 974
    .end local v34    # "m":I
    .end local v35    # "HOUR":I
    .local v3, "m":I
    .restart local v5    # "HOUR":I
    :cond_a
    move/from16 v34, v3

    move/from16 v35, v5

    .end local v3    # "m":I
    .end local v5    # "HOUR":I
    .restart local v34    # "m":I
    .restart local v35    # "HOUR":I
    aput v32, v12, v11

    .line 976
    if-ne v4, v1, :cond_b

    .line 978
    sparse-switch v11, :sswitch_data_0

    goto :goto_6

    .line 981
    :sswitch_0
    const/4 v11, -0x1

    .line 983
    :goto_6
    goto/16 :goto_13

    .line 986
    :cond_b
    add-int/lit8 v17, v4, 0x1

    .end local v4    # "i":I
    .restart local v17    # "i":I
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 987
    .local v3, "c":C
    const/16 v4, 0x5a

    if-ne v3, v4, :cond_c

    .line 989
    const/4 v4, 0x7

    const/4 v5, 0x0

    aput v5, v12, v4

    .line 990
    const/16 v4, 0x8

    aput v5, v12, v4

    .line 991
    packed-switch v11, :pswitch_data_0

    .line 997
    const/4 v11, -0x1

    .line 999
    move/from16 v4, v17

    goto/16 :goto_13

    .line 995
    :pswitch_0
    move/from16 v4, v17

    goto/16 :goto_13

    .line 1003
    :cond_c
    const/16 v4, 0x3a

    packed-switch v11, :pswitch_data_1

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1034
    :pswitch_1
    const/4 v4, -0x1

    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    .end local v11    # "state":I
    .local v4, "state":I
    goto/16 :goto_10

    .line 1018
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_2
    if-eq v3, v4, :cond_d

    .line 1020
    add-int/lit8 v17, v17, -0x1

    .line 1022
    :cond_d
    const/16 v4, 0x8

    .line 1023
    .end local v11    # "state":I
    .restart local v4    # "state":I
    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1031
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_3
    const/16 v4, 0x2b

    if-eq v3, v4, :cond_f

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_e

    goto :goto_7

    :cond_e
    const/4 v4, -0x1

    goto :goto_8

    :cond_f
    :goto_7
    const/4 v4, 0x7

    .line 1032
    .end local v11    # "state":I
    .restart local v4    # "state":I
    :goto_8
    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1028
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_4
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_10

    const/16 v30, 0x6

    goto :goto_a

    :cond_10
    const/16 v4, 0x2b

    if-eq v3, v4, :cond_12

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_11

    goto :goto_9

    :cond_11
    const/16 v30, -0x1

    goto :goto_a

    :cond_12
    :goto_9
    const/16 v30, 0x7

    :goto_a
    move/from16 v4, v30

    .line 1029
    .end local v11    # "state":I
    .restart local v4    # "state":I
    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto :goto_10

    .line 1025
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_5
    const/16 v5, 0x2b

    if-ne v3, v4, :cond_13

    goto :goto_c

    :cond_13
    if-eq v3, v5, :cond_15

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_14

    goto :goto_b

    :cond_14
    const/16 v16, -0x1

    goto :goto_c

    :cond_15
    :goto_b
    const/16 v16, 0x7

    :goto_c
    move/from16 v4, v16

    .line 1026
    .end local v11    # "state":I
    .restart local v4    # "state":I
    move v11, v4

    const/16 v4, 0x54

    goto :goto_10

    .line 1012
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_6
    const/16 v5, 0x2b

    if-ne v3, v4, :cond_16

    goto :goto_d

    :cond_16
    const/16 v26, -0x1

    :goto_d
    move/from16 v4, v26

    .line 1013
    .end local v11    # "state":I
    .restart local v4    # "state":I
    const/4 v11, 0x1

    .line 1014
    .end local v13    # "timeSpecified":Z
    .local v11, "timeSpecified":Z
    move v13, v11

    move v11, v4

    const/16 v4, 0x54

    goto :goto_10

    .line 1009
    .end local v4    # "state":I
    .local v11, "state":I
    .restart local v13    # "timeSpecified":Z
    :pswitch_7
    const/16 v5, 0x2b

    const/16 v4, 0x54

    if-ne v3, v4, :cond_17

    goto :goto_e

    :cond_17
    const/16 v29, -0x1

    :goto_e
    move/from16 v4, v29

    .line 1010
    .end local v11    # "state":I
    .restart local v4    # "state":I
    move v11, v4

    const/16 v4, 0x54

    goto :goto_10

    .line 1006
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_8
    const/16 v5, 0x2b

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_18

    add-int/lit8 v4, v11, 0x1

    move/from16 v29, v4

    const/16 v4, 0x54

    goto :goto_f

    :cond_18
    const/16 v4, 0x54

    if-ne v3, v4, :cond_19

    goto :goto_f

    :cond_19
    const/16 v29, -0x1

    :goto_f
    move/from16 v11, v29

    .line 1007
    nop

    .line 1037
    :goto_10
    const/4 v4, 0x7

    if-ne v11, v4, :cond_1b

    .line 1039
    const/16 v4, 0x2d

    if-ne v3, v4, :cond_1a

    const/16 v16, -0x1

    goto :goto_11

    :cond_1a
    const/16 v16, 0x1

    :goto_11
    move/from16 v2, v16

    goto :goto_12

    .line 1037
    :cond_1b
    const/16 v4, 0x2d

    .line 1041
    .end local v3    # "c":C
    .end local v32    # "value":I
    .end local v34    # "m":I
    :goto_12
    move/from16 v4, v33

    move/from16 v5, v35

    goto/16 :goto_2

    .line 958
    .end local v33    # "DAY":I
    .end local v35    # "HOUR":I
    .local v4, "DAY":I
    .restart local v5    # "HOUR":I
    :cond_1c
    move/from16 v33, v4

    move/from16 v35, v5

    .end local v4    # "DAY":I
    .end local v5    # "HOUR":I
    .restart local v33    # "DAY":I
    .restart local v35    # "HOUR":I
    move/from16 v4, v17

    .line 1046
    .end local v17    # "i":I
    .local v4, "i":I
    :goto_13
    const/4 v3, -0x1

    if-eq v11, v3, :cond_26

    if-eq v4, v1, :cond_1d

    move-object/from16 v5, p0

    move/from16 v17, v1

    move/from16 v20, v4

    move/from16 v21, v6

    move/from16 v22, v7

    move/from16 v24, v8

    move/from16 v26, v9

    move/from16 v16, v10

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    move v8, v2

    goto/16 :goto_16

    .line 1049
    :cond_1d
    const/4 v3, 0x0

    aget v3, v12, v3

    const/4 v5, 0x1

    .local v3, "year":I
    aget v0, v12, v5

    .local v0, "month":I
    aget v5, v12, v27

    .line 1050
    .local v5, "day":I
    move/from16 v17, v1

    .end local v1    # "len":I
    .local v17, "len":I
    aget v1, v12, v29

    move/from16 v20, v4

    .end local v4    # "i":I
    .local v1, "hour":I
    .local v20, "i":I
    aget v4, v12, v26

    move/from16 v21, v6

    .end local v6    # "MIN":I
    .local v4, "min":I
    .local v21, "MIN":I
    aget v6, v12, v16

    move/from16 v22, v7

    const/16 v16, 0x6

    .end local v7    # "SEC":I
    .local v6, "sec":I
    .local v22, "SEC":I
    aget v7, v12, v16

    .line 1051
    .local v7, "msec":I
    move/from16 v24, v8

    const/16 v16, 0x7

    .end local v8    # "MSEC":I
    .local v24, "MSEC":I
    aget v8, v12, v16

    move/from16 v26, v9

    const/16 v16, 0x8

    .end local v9    # "TZHOUR":I
    .local v8, "tzhour":I
    .local v26, "TZHOUR":I
    aget v9, v12, v16

    .line 1052
    .local v9, "tzmin":I
    move/from16 v16, v10

    .end local v10    # "TZMIN":I
    .local v16, "TZMIN":I
    const v10, 0x435e7

    if-gt v3, v10, :cond_25

    const/4 v10, 0x1

    if-lt v0, v10, :cond_25

    const/16 v10, 0xc

    if-gt v0, v10, :cond_25

    const/4 v10, 0x1

    if-lt v5, v10, :cond_25

    .line 1054
    invoke-static {v3, v0}, Lorg/mozilla/javascript/NativeDate;->DaysInMonth(II)I

    move-result v10

    if-gt v5, v10, :cond_24

    const/16 v10, 0x18

    if-gt v1, v10, :cond_24

    if-ne v1, v10, :cond_1f

    if-gtz v4, :cond_1e

    if-gtz v6, :cond_1e

    if-gtz v7, :cond_1e

    goto :goto_14

    :cond_1e
    move-object/from16 v5, p0

    move v8, v2

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    goto/16 :goto_16

    :cond_1f
    :goto_14
    const/16 v10, 0x3b

    if-gt v4, v10, :cond_24

    if-gt v6, v10, :cond_24

    const/16 v10, 0x17

    if-gt v8, v10, :cond_24

    const/16 v10, 0x3b

    if-le v9, v10, :cond_20

    .line 1061
    move-object/from16 v5, p0

    move v8, v2

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    goto/16 :goto_16

    .line 1064
    :cond_20
    mul-int v10, v3, v15

    move/from16 v23, v11

    .end local v11    # "state":I
    .local v23, "state":I
    int-to-double v10, v10

    move/from16 v27, v3

    .end local v3    # "year":I
    .local v27, "year":I
    add-int/lit8 v3, v0, -0x1

    move/from16 v28, v14

    move/from16 v29, v15

    .end local v14    # "yearlen":I
    .end local v15    # "yearmod":I
    .local v28, "yearlen":I
    .local v29, "yearmod":I
    int-to-double v14, v3

    move/from16 v30, v2

    .end local v2    # "tzmod":I
    .local v30, "tzmod":I
    int-to-double v2, v5

    move-object/from16 v31, v12

    move/from16 v32, v13

    .end local v12    # "values":[I
    .end local v13    # "timeSpecified":Z
    .local v31, "values":[I
    .local v32, "timeSpecified":Z
    int-to-double v12, v1

    move/from16 v34, v0

    move/from16 v50, v1

    .end local v0    # "month":I
    .end local v1    # "hour":I
    .local v34, "month":I
    .local v50, "hour":I
    int-to-double v0, v4

    move/from16 v52, v4

    move/from16 v51, v5

    .end local v4    # "min":I
    .end local v5    # "day":I
    .local v51, "day":I
    .local v52, "min":I
    int-to-double v4, v6

    move/from16 v53, v8

    move/from16 v54, v9

    .end local v8    # "tzhour":I
    .end local v9    # "tzmin":I
    .local v53, "tzhour":I
    .local v54, "tzmin":I
    int-to-double v8, v7

    move-wide/from16 v36, v10

    move-wide/from16 v38, v14

    move-wide/from16 v40, v2

    move-wide/from16 v42, v12

    move-wide/from16 v44, v0

    move-wide/from16 v46, v4

    move-wide/from16 v48, v8

    invoke-static/range {v36 .. v49}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v0

    .line 1065
    .local v0, "date":D
    move/from16 v2, v53

    const/4 v3, -0x1

    .end local v53    # "tzhour":I
    .local v2, "tzhour":I
    if-ne v2, v3, :cond_22

    .line 1072
    if-eqz v32, :cond_21

    .line 1073
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v3

    int-to-double v3, v3

    move-object/from16 v5, p0

    invoke-static {v5, v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v8

    add-double/2addr v3, v8

    sub-double/2addr v0, v3

    move/from16 v8, v30

    goto :goto_15

    .line 1072
    :cond_21
    move-object/from16 v5, p0

    move/from16 v8, v30

    goto :goto_15

    .line 1076
    :cond_22
    move-object/from16 v5, p0

    mul-int/lit8 v8, v2, 0x3c

    add-int v8, v8, v54

    int-to-double v3, v8

    const-wide v8, 0x40ed4c0000000000L    # 60000.0

    mul-double/2addr v3, v8

    move/from16 v8, v30

    .end local v30    # "tzmod":I
    .local v8, "tzmod":I
    int-to-double v9, v8

    mul-double/2addr v3, v9

    sub-double/2addr v0, v3

    .line 1079
    :goto_15
    const-wide v3, -0x3cc14df73d240000L    # -8.64E15

    cmpg-double v3, v0, v3

    if-ltz v3, :cond_27

    const-wide v3, 0x433eb208c2dc0000L    # 8.64E15

    cmpl-double v3, v0, v3

    if-lez v3, :cond_23

    goto/16 :goto_16

    .line 1080
    :cond_23
    return-wide v0

    .line 1054
    .end local v23    # "state":I
    .end local v27    # "year":I
    .end local v28    # "yearlen":I
    .end local v29    # "yearmod":I
    .end local v31    # "values":[I
    .end local v32    # "timeSpecified":Z
    .end local v34    # "month":I
    .end local v50    # "hour":I
    .end local v51    # "day":I
    .end local v52    # "min":I
    .end local v54    # "tzmin":I
    .local v0, "month":I
    .restart local v1    # "hour":I
    .local v2, "tzmod":I
    .restart local v3    # "year":I
    .restart local v4    # "min":I
    .restart local v5    # "day":I
    .local v8, "tzhour":I
    .restart local v9    # "tzmin":I
    .restart local v11    # "state":I
    .restart local v12    # "values":[I
    .restart local v13    # "timeSpecified":Z
    .restart local v14    # "yearlen":I
    .restart local v15    # "yearmod":I
    :cond_24
    move/from16 v34, v0

    move/from16 v50, v1

    move/from16 v27, v3

    move/from16 v52, v4

    move/from16 v51, v5

    move/from16 v54, v9

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    move-object/from16 v5, p0

    move/from16 v55, v8

    move v8, v2

    move/from16 v2, v55

    .end local v0    # "month":I
    .end local v1    # "hour":I
    .end local v3    # "year":I
    .end local v4    # "min":I
    .end local v5    # "day":I
    .end local v9    # "tzmin":I
    .end local v11    # "state":I
    .end local v12    # "values":[I
    .end local v13    # "timeSpecified":Z
    .end local v14    # "yearlen":I
    .end local v15    # "yearmod":I
    .local v2, "tzhour":I
    .local v8, "tzmod":I
    .restart local v23    # "state":I
    .restart local v27    # "year":I
    .restart local v28    # "yearlen":I
    .restart local v29    # "yearmod":I
    .restart local v31    # "values":[I
    .restart local v32    # "timeSpecified":Z
    .restart local v34    # "month":I
    .restart local v50    # "hour":I
    .restart local v51    # "day":I
    .restart local v52    # "min":I
    .restart local v54    # "tzmin":I
    goto :goto_16

    .line 1052
    .end local v23    # "state":I
    .end local v27    # "year":I
    .end local v28    # "yearlen":I
    .end local v29    # "yearmod":I
    .end local v31    # "values":[I
    .end local v32    # "timeSpecified":Z
    .end local v34    # "month":I
    .end local v50    # "hour":I
    .end local v51    # "day":I
    .end local v52    # "min":I
    .end local v54    # "tzmin":I
    .restart local v0    # "month":I
    .restart local v1    # "hour":I
    .local v2, "tzmod":I
    .restart local v3    # "year":I
    .restart local v4    # "min":I
    .restart local v5    # "day":I
    .local v8, "tzhour":I
    .restart local v9    # "tzmin":I
    .restart local v11    # "state":I
    .restart local v12    # "values":[I
    .restart local v13    # "timeSpecified":Z
    .restart local v14    # "yearlen":I
    .restart local v15    # "yearmod":I
    :cond_25
    move/from16 v34, v0

    move/from16 v50, v1

    move/from16 v27, v3

    move/from16 v52, v4

    move/from16 v51, v5

    move/from16 v54, v9

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    move-object/from16 v5, p0

    move/from16 v55, v8

    move v8, v2

    move/from16 v2, v55

    .end local v0    # "month":I
    .end local v1    # "hour":I
    .end local v3    # "year":I
    .end local v4    # "min":I
    .end local v5    # "day":I
    .end local v9    # "tzmin":I
    .end local v11    # "state":I
    .end local v12    # "values":[I
    .end local v13    # "timeSpecified":Z
    .end local v14    # "yearlen":I
    .end local v15    # "yearmod":I
    .local v2, "tzhour":I
    .local v8, "tzmod":I
    .restart local v23    # "state":I
    .restart local v27    # "year":I
    .restart local v28    # "yearlen":I
    .restart local v29    # "yearmod":I
    .restart local v31    # "values":[I
    .restart local v32    # "timeSpecified":Z
    .restart local v34    # "month":I
    .restart local v50    # "hour":I
    .restart local v51    # "day":I
    .restart local v52    # "min":I
    .restart local v54    # "tzmin":I
    goto :goto_16

    .line 1046
    .end local v16    # "TZMIN":I
    .end local v17    # "len":I
    .end local v20    # "i":I
    .end local v21    # "MIN":I
    .end local v22    # "SEC":I
    .end local v23    # "state":I
    .end local v24    # "MSEC":I
    .end local v26    # "TZHOUR":I
    .end local v27    # "year":I
    .end local v28    # "yearlen":I
    .end local v29    # "yearmod":I
    .end local v31    # "values":[I
    .end local v32    # "timeSpecified":Z
    .end local v34    # "month":I
    .end local v50    # "hour":I
    .end local v51    # "day":I
    .end local v52    # "min":I
    .end local v54    # "tzmin":I
    .local v1, "len":I
    .local v2, "tzmod":I
    .local v4, "i":I
    .local v6, "MIN":I
    .local v7, "SEC":I
    .local v8, "MSEC":I
    .local v9, "TZHOUR":I
    .restart local v10    # "TZMIN":I
    .restart local v11    # "state":I
    .restart local v12    # "values":[I
    .restart local v13    # "timeSpecified":Z
    .restart local v14    # "yearlen":I
    .restart local v15    # "yearmod":I
    :cond_26
    move-object/from16 v5, p0

    move/from16 v17, v1

    move/from16 v20, v4

    move/from16 v21, v6

    move/from16 v22, v7

    move/from16 v24, v8

    move/from16 v26, v9

    move/from16 v16, v10

    move/from16 v23, v11

    move-object/from16 v31, v12

    move/from16 v32, v13

    move/from16 v28, v14

    move/from16 v29, v15

    move v8, v2

    .line 1084
    .end local v1    # "len":I
    .end local v2    # "tzmod":I
    .end local v4    # "i":I
    .end local v6    # "MIN":I
    .end local v7    # "SEC":I
    .end local v9    # "TZHOUR":I
    .end local v10    # "TZMIN":I
    .end local v11    # "state":I
    .end local v12    # "values":[I
    .end local v13    # "timeSpecified":Z
    .end local v14    # "yearlen":I
    .end local v15    # "yearmod":I
    .local v8, "tzmod":I
    .restart local v16    # "TZMIN":I
    .restart local v17    # "len":I
    .restart local v20    # "i":I
    .restart local v21    # "MIN":I
    .restart local v22    # "SEC":I
    .restart local v23    # "state":I
    .restart local v24    # "MSEC":I
    .restart local v26    # "TZHOUR":I
    .restart local v28    # "yearlen":I
    .restart local v29    # "yearmod":I
    .restart local v31    # "values":[I
    .restart local v32    # "timeSpecified":Z
    :cond_27
    :goto_16
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_0
        0x7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :array_0
    .array-data 4
        0x7b2
        0x1
        0x1
        0x0
        0x0
        0x0
        0x0
        -0x1
        -0x1
    .end array-data
.end method

.method private static toLocale_helper(DI)Ljava/lang/String;
    .locals 4
    .param p0, "t"    # D
    .param p2, "methodId"    # I

    .line 1404
    packed-switch p2, :pswitch_data_0

    .line 1415
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1412
    :pswitch_0
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatter:Ljava/text/DateFormat;

    .line 1413
    .local v0, "formatter":Ljava/text/DateFormat;
    goto :goto_0

    .line 1409
    .end local v0    # "formatter":Ljava/text/DateFormat;
    :pswitch_1
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatter:Ljava/text/DateFormat;

    .line 1410
    .restart local v0    # "formatter":Ljava/text/DateFormat;
    goto :goto_0

    .line 1406
    .end local v0    # "formatter":Ljava/text/DateFormat;
    :pswitch_2
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatter:Ljava/text/DateFormat;

    .line 1407
    .restart local v0    # "formatter":Ljava/text/DateFormat;
    nop

    .line 1418
    :goto_0
    monitor-enter v0

    .line 1419
    :try_start_0
    new-instance v1, Ljava/util/Date;

    double-to-long v2, p0

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1420
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 261
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    sget-object v4, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 262
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    return-object v4

    .line 264
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v4

    .line 265
    .local v4, "id":I
    const/4 v5, 0x0

    sparse-switch v4, :sswitch_data_0

    .line 323
    move-object/from16 v11, p3

    const-class v6, Lorg/mozilla/javascript/NativeDate;

    invoke-static {v2, v6, v0}, Lorg/mozilla/javascript/NativeDate;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/NativeDate;

    .line 324
    .local v6, "realThis":Lorg/mozilla/javascript/NativeDate;
    iget-wide v7, v6, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 326
    .local v7, "t":D
    const-string v9, "Invalid Date"

    const-wide v12, 0x409db00000000000L    # 1900.0

    packed-switch v4, :pswitch_data_0

    .line 495
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 288
    .end local v6    # "realThis":Lorg/mozilla/javascript/NativeDate;
    .end local v7    # "t":D
    :sswitch_0
    const-string v5, "toISOString"

    .line 290
    .local v5, "toISOString":Ljava/lang/String;
    invoke-static/range {p2 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 291
    .local v6, "o":Lorg/mozilla/javascript/Scriptable;
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->NumberClass:Ljava/lang/Class;

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->toPrimitive(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    .line 292
    .local v7, "tv":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_2

    .line 293
    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    .line 294
    .local v8, "d":D
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v10

    if-nez v10, :cond_1

    invoke-static {v8, v9}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 295
    :cond_1
    const/4 v10, 0x0

    return-object v10

    .line 298
    .end local v8    # "d":D
    :cond_2
    const-string v8, "toISOString"

    invoke-static {v6, v8}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 299
    .local v9, "toISO":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeDate;->NOT_FOUND:Ljava/lang/Object;

    if-eq v9, v10, :cond_5

    .line 305
    instance-of v10, v9, Lorg/mozilla/javascript/Callable;

    if-eqz v10, :cond_4

    .line 312
    move-object v8, v9

    check-cast v8, Lorg/mozilla/javascript/Callable;

    sget-object v10, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    move-object/from16 v11, p3

    invoke-interface {v8, v1, v11, v6, v10}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 313
    .local v8, "result":Ljava/lang/Object;
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->isPrimitive(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 318
    return-object v8

    .line 314
    :cond_3
    nop

    .line 316
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 314
    const-string v12, "msg.toisostring.must.return.primitive"

    invoke-static {v12, v10}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 306
    .end local v8    # "result":Ljava/lang/Object;
    :cond_4
    move-object/from16 v11, p3

    .line 309
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 310
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v8, v10, v12}, [Ljava/lang/Object;

    move-result-object v8

    .line 306
    const-string v10, "msg.isnt.function.in"

    invoke-static {v10, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v8

    throw v8

    .line 300
    :cond_5
    move-object/from16 v11, p3

    .line 303
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v8, v10}, [Ljava/lang/Object;

    move-result-object v8

    .line 300
    const-string v10, "msg.function.not.found.in"

    invoke-static {v10, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v8

    throw v8

    .line 282
    .end local v5    # "toISOString":Ljava/lang/String;
    .end local v6    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "tv":Ljava/lang/Object;
    .end local v9    # "toISO":Ljava/lang/Object;
    :sswitch_1
    move-object/from16 v11, p3

    if-eqz v2, :cond_6

    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v5

    const/4 v7, 0x2

    invoke-static {v1, v5, v6, v7}, Lorg/mozilla/javascript/NativeDate;->date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 283
    :cond_6
    invoke-static {v1, v3}, Lorg/mozilla/javascript/NativeDate;->jsConstructor(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 276
    :sswitch_2
    move-object/from16 v11, p3

    invoke-static/range {p5 .. p5}, Lorg/mozilla/javascript/NativeDate;->jsStaticFunction_UTC([Ljava/lang/Object;)D

    move-result-wide v5

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 271
    :sswitch_3
    move-object/from16 v11, p3

    invoke-static {v3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v5

    .line 272
    .local v5, "dataStr":Ljava/lang/String;
    invoke-static {v1, v5}, Lorg/mozilla/javascript/NativeDate;->date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 267
    .end local v5    # "dataStr":Ljava/lang/String;
    :sswitch_4
    move-object/from16 v11, p3

    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v5

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 488
    .local v6, "realThis":Lorg/mozilla/javascript/NativeDate;
    .local v7, "t":D
    :pswitch_0
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_7

    .line 489
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->js_toISOString(D)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 491
    :cond_7
    const-string v9, "msg.invalid.date"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v9, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 492
    .local v5, "msg":Ljava/lang/String;
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v9

    throw v9

    .line 465
    .end local v5    # "msg":Ljava/lang/String;
    :pswitch_1
    invoke-static {v3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v9

    .line 467
    .local v9, "year":D
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-static {v9, v10}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_1

    .line 470
    :cond_8
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 471
    const-wide/16 v7, 0x0

    goto :goto_0

    .line 473
    :cond_9
    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 476
    :goto_0
    const-wide/16 v14, 0x0

    cmpl-double v5, v9, v14

    if-ltz v5, :cond_a

    const-wide v14, 0x4058c00000000000L    # 99.0

    cmpg-double v5, v9, v14

    if-gtz v5, :cond_a

    add-double/2addr v9, v12

    .line 478
    :cond_a
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v5

    int-to-double v14, v5

    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v5

    int-to-double v12, v5

    move-wide/from16 v16, v12

    move-wide v12, v9

    invoke-static/range {v12 .. v17}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v12

    .line 479
    .local v12, "day":D
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v7

    .line 480
    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 481
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v7

    goto :goto_2

    .line 468
    .end local v12    # "day":D
    :cond_b
    :goto_1
    const-wide/high16 v7, 0x7ff8000000000000L    # Double.NaN

    .line 484
    .end local v9    # "year":D
    :goto_2
    iput-wide v7, v6, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 485
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 459
    :pswitch_2
    invoke-static {v1, v7, v8, v3, v4}, Lorg/mozilla/javascript/NativeDate;->makeDate(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D

    move-result-wide v7

    .line 460
    iput-wide v7, v6, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 461
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 449
    :pswitch_3
    invoke-static {v1, v7, v8, v3, v4}, Lorg/mozilla/javascript/NativeDate;->makeTime(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D

    move-result-wide v7

    .line 450
    iput-wide v7, v6, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 451
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 437
    :pswitch_4
    invoke-static {v3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v9

    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v7

    .line 438
    iput-wide v7, v6, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 439
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 431
    :pswitch_5
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_c

    .line 432
    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v9

    sub-double v9, v7, v9

    const-wide v12, 0x40ed4c0000000000L    # 60000.0

    div-double v7, v9, v12

    .line 434
    :cond_c
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 424
    :pswitch_6
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_e

    .line 425
    const/16 v5, 0x1b

    if-ne v4, v5, :cond_d

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 426
    :cond_d
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 428
    :cond_e
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 416
    :pswitch_7
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_10

    .line 417
    const/16 v5, 0x19

    if-ne v4, v5, :cond_f

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 418
    :cond_f
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 420
    :cond_10
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 408
    :pswitch_8
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_12

    .line 409
    const/16 v5, 0x17

    if-ne v4, v5, :cond_11

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 410
    :cond_11
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 412
    :cond_12
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 400
    :pswitch_9
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_14

    .line 401
    const/16 v5, 0x15

    if-ne v4, v5, :cond_13

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 402
    :cond_13
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 404
    :cond_14
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 392
    :pswitch_a
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_16

    .line 393
    const/16 v5, 0x13

    if-ne v4, v5, :cond_15

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 394
    :cond_15
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v5

    int-to-double v7, v5

    .line 396
    :cond_16
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 384
    :pswitch_b
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_18

    .line 385
    const/16 v5, 0x11

    if-ne v4, v5, :cond_17

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 386
    :cond_17
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 388
    :cond_18
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 376
    :pswitch_c
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_1a

    .line 377
    const/16 v5, 0xf

    if-ne v4, v5, :cond_19

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 378
    :cond_19
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 380
    :cond_1a
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 359
    :pswitch_d
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_1d

    .line 360
    const/16 v5, 0xe

    if-eq v4, v5, :cond_1b

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 361
    :cond_1b
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v5

    int-to-double v7, v5

    .line 362
    const/16 v5, 0xc

    if-ne v4, v5, :cond_1d

    .line 363
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 364
    cmpg-double v5, v12, v7

    if-gtz v5, :cond_1d

    const-wide v9, 0x409f400000000000L    # 2000.0

    cmpg-double v5, v7, v9

    if-gez v5, :cond_1d

    .line 365
    sub-double/2addr v7, v12

    goto :goto_3

    .line 368
    :cond_1c
    sub-double/2addr v7, v12

    .line 372
    :cond_1d
    :goto_3
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 354
    :pswitch_e
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 350
    :pswitch_f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "(new Date("

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "))"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 344
    :pswitch_10
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 345
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->js_toUTCString(D)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 347
    :cond_1e
    return-object v9

    .line 338
    :pswitch_11
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_1f

    .line 339
    invoke-static {v7, v8, v4}, Lorg/mozilla/javascript/NativeDate;->toLocale_helper(DI)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 341
    :cond_1f
    return-object v9

    .line 330
    :pswitch_12
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_20

    .line 331
    invoke-static {v1, v7, v8, v4}, Lorg/mozilla/javascript/NativeDate;->date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 333
    :cond_20
    return-object v9

    :sswitch_data_0
    .sparse-switch
        -0x3 -> :sswitch_4
        -0x2 -> :sswitch_3
        -0x1 -> :sswitch_2
        0x1 -> :sswitch_1
        0x2f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 53
    sget-object v2, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v4, "now"

    const/4 v5, 0x0

    const/4 v3, -0x3

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 54
    sget-object v8, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v10, "parse"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 55
    sget-object v2, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v4, "UTC"

    const/4 v5, 0x7

    const/4 v3, -0x1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 56
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 57
    return-void
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1713
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "getMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "setYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "setTime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "setDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "getMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "getHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "setUTCDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "setUTCSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "getMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "toLocaleTimeString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "setMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "setHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "toLocaleDateString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "getUTCSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "toISOString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "setUTCMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "getUTCDay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "getUTCFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "setSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "toUTCString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "getUTCMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "getUTCDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "getYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "getTime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "getDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "setMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "getTimezoneOffset"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "toJSON"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "getFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "getUTCMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "getUTCHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "setUTCFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "setFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "setUTCMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "setUTCMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "setUTCHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "getDay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "getSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto :goto_1

    :sswitch_27
    const-string v0, "toTimeString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_28
    const-string v0, "toGMTString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2f

    goto :goto_1

    :sswitch_29
    const-string v0, "toDateString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_2a
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2b
    const-string v0, "setMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto :goto_1

    :sswitch_2c
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2d
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_2e
    const-string v0, "getUTCMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_2f
    const-string v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1859
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 1856
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x8

    .line 1857
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1853
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x2f

    .line 1854
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1850
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x2e

    .line 1851
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1847
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x2d

    .line 1848
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1844
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x2c

    .line 1845
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1841
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x2b

    .line 1842
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1838
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x2a

    .line 1839
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1835
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x29

    .line 1836
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1832
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x28

    .line 1833
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1829
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x27

    .line 1830
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1826
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x26

    .line 1827
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1823
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x25

    .line 1824
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1820
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x24

    .line 1821
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1817
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x23

    .line 1818
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1814
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x22

    .line 1815
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1811
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x21

    .line 1812
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1808
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x20

    .line 1809
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1805
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x1f

    .line 1806
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1802
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x1e

    .line 1803
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1799
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0x1d

    .line 1800
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1796
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0x1c

    .line 1797
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1793
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0x1b

    .line 1794
    .restart local v0    # "id":I
    goto :goto_2

    .line 1790
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0x1a

    .line 1791
    .restart local v0    # "id":I
    goto :goto_2

    .line 1787
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0x19

    .line 1788
    .restart local v0    # "id":I
    goto :goto_2

    .line 1784
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0x18

    .line 1785
    .restart local v0    # "id":I
    goto :goto_2

    .line 1781
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0x17

    .line 1782
    .restart local v0    # "id":I
    goto :goto_2

    .line 1778
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0x16

    .line 1779
    .restart local v0    # "id":I
    goto :goto_2

    .line 1775
    .end local v0    # "id":I
    :pswitch_1b
    const/16 v0, 0x15

    .line 1776
    .restart local v0    # "id":I
    goto :goto_2

    .line 1772
    .end local v0    # "id":I
    :pswitch_1c
    const/16 v0, 0x14

    .line 1773
    .restart local v0    # "id":I
    goto :goto_2

    .line 1769
    .end local v0    # "id":I
    :pswitch_1d
    const/16 v0, 0x13

    .line 1770
    .restart local v0    # "id":I
    goto :goto_2

    .line 1766
    .end local v0    # "id":I
    :pswitch_1e
    const/16 v0, 0x12

    .line 1767
    .restart local v0    # "id":I
    goto :goto_2

    .line 1763
    .end local v0    # "id":I
    :pswitch_1f
    const/16 v0, 0x11

    .line 1764
    .restart local v0    # "id":I
    goto :goto_2

    .line 1760
    .end local v0    # "id":I
    :pswitch_20
    const/16 v0, 0x10

    .line 1761
    .restart local v0    # "id":I
    goto :goto_2

    .line 1757
    .end local v0    # "id":I
    :pswitch_21
    const/16 v0, 0xf

    .line 1758
    .restart local v0    # "id":I
    goto :goto_2

    .line 1754
    .end local v0    # "id":I
    :pswitch_22
    const/16 v0, 0xe

    .line 1755
    .restart local v0    # "id":I
    goto :goto_2

    .line 1751
    .end local v0    # "id":I
    :pswitch_23
    const/16 v0, 0xd

    .line 1752
    .restart local v0    # "id":I
    goto :goto_2

    .line 1748
    .end local v0    # "id":I
    :pswitch_24
    const/16 v0, 0xc

    .line 1749
    .restart local v0    # "id":I
    goto :goto_2

    .line 1745
    .end local v0    # "id":I
    :pswitch_25
    const/16 v0, 0xb

    .line 1746
    .restart local v0    # "id":I
    goto :goto_2

    .line 1742
    .end local v0    # "id":I
    :pswitch_26
    const/16 v0, 0xa

    .line 1743
    .restart local v0    # "id":I
    goto :goto_2

    .line 1739
    .end local v0    # "id":I
    :pswitch_27
    const/16 v0, 0x9

    .line 1740
    .restart local v0    # "id":I
    goto :goto_2

    .line 1736
    .end local v0    # "id":I
    :pswitch_28
    const/16 v0, 0x8

    .line 1737
    .restart local v0    # "id":I
    goto :goto_2

    .line 1733
    .end local v0    # "id":I
    :pswitch_29
    const/4 v0, 0x7

    .line 1734
    .restart local v0    # "id":I
    goto :goto_2

    .line 1730
    .end local v0    # "id":I
    :pswitch_2a
    const/4 v0, 0x6

    .line 1731
    .restart local v0    # "id":I
    goto :goto_2

    .line 1727
    .end local v0    # "id":I
    :pswitch_2b
    const/4 v0, 0x5

    .line 1728
    .restart local v0    # "id":I
    goto :goto_2

    .line 1724
    .end local v0    # "id":I
    :pswitch_2c
    const/4 v0, 0x4

    .line 1725
    .restart local v0    # "id":I
    goto :goto_2

    .line 1721
    .end local v0    # "id":I
    :pswitch_2d
    const/4 v0, 0x3

    .line 1722
    .restart local v0    # "id":I
    goto :goto_2

    .line 1718
    .end local v0    # "id":I
    :pswitch_2e
    const/4 v0, 0x2

    .line 1719
    .restart local v0    # "id":I
    goto :goto_2

    .line 1715
    .end local v0    # "id":I
    :pswitch_2f
    const/4 v0, 0x1

    .line 1716
    .restart local v0    # "id":I
    nop

    .line 1862
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_2f
        -0x72667460 -> :sswitch_2e
        -0x6a2ea58a -> :sswitch_2d
        -0x69e9ad94 -> :sswitch_2c
        -0x63b0786c -> :sswitch_2b
        -0x5ead2806 -> :sswitch_2a
        -0x5dcf71c6 -> :sswitch_29
        -0x4f0bee3c -> :sswitch_28
        -0x4e3d21e7 -> :sswitch_27
        -0x4cc579b7 -> :sswitch_26
        -0x4a77cb9a -> :sswitch_25
        -0x3d78e5b3 -> :sswitch_24
        -0x3d328a42 -> :sswitch_23
        -0x3b8fdaec -> :sswitch_22
        -0x3a152212 -> :sswitch_21
        -0x3a09c492 -> :sswitch_20
        -0x383146bf -> :sswitch_1f
        -0x37eaeb4e -> :sswitch_1e
        -0x34cd831e -> :sswitch_1d
        -0x33cec21d -> :sswitch_1c
        -0x1d6e391e -> :sswitch_1b
        -0xf4859e3 -> :sswitch_1a
        -0x481a7dc -> :sswitch_19
        -0x47a44bd -> :sswitch_18
        -0x4780f4d -> :sswitch_17
        -0x1d210c4 -> :sswitch_16
        0xce64a91 -> :sswitch_15
        0xdce0328 -> :sswitch_14
        0x20906e9a -> :sswitch_13
        0x26abd3bd -> :sswitch_12
        0x2f90c7fa -> :sswitch_11
        0x317d5a4e -> :sswitch_10
        0x3b0a989d -> :sswitch_f
        0x4044d4bb -> :sswitch_e
        0x42da7831 -> :sswitch_d
        0x45517ff4 -> :sswitch_c
        0x531987cd -> :sswitch_b
        0x535fe33e -> :sswitch_a
        0x54e3cfd3 -> :sswitch_9
        0x66068c88 -> :sswitch_8
        0x70fec63d -> :sswitch_7
        0x719f3cb0 -> :sswitch_6
        0x748b6d59 -> :sswitch_5
        0x74d1c8ca -> :sswitch_4
        0x76491f30 -> :sswitch_3
        0x7650824f -> :sswitch_2
        0x7652b7bf -> :sswitch_1
        0x7d4658a9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 38
    const-string v0, "Date"

    return-object v0
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 43
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez p1, :cond_0

    sget-object p1, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    .line 44
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getJSTimeValue()D
    .locals 2

    .line 48
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeDate;->date:D

    return-wide v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 63
    packed-switch p1, :pswitch_data_0

    .line 253
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    :pswitch_0
    const/4 v0, 0x1

    .line 250
    .local v0, "arity":I
    const-string v1, "toJSON"

    .line 251
    .local v1, "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 245
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x0

    .line 246
    .restart local v0    # "arity":I
    const-string v1, "toISOString"

    .line 247
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 241
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 242
    .restart local v0    # "arity":I
    const-string v1, "setYear"

    .line 243
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 237
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x3

    .line 238
    .restart local v0    # "arity":I
    const-string v1, "setUTCFullYear"

    .line 239
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 233
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x3

    .line 234
    .restart local v0    # "arity":I
    const-string v1, "setFullYear"

    .line 235
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 229
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x2

    .line 230
    .restart local v0    # "arity":I
    const-string v1, "setUTCMonth"

    .line 231
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 225
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x2

    .line 226
    .restart local v0    # "arity":I
    const-string v1, "setMonth"

    .line 227
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 221
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x1

    .line 222
    .restart local v0    # "arity":I
    const-string v1, "setUTCDate"

    .line 223
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 217
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x1

    .line 218
    .restart local v0    # "arity":I
    const-string v1, "setDate"

    .line 219
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 213
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x4

    .line 214
    .restart local v0    # "arity":I
    const-string v1, "setUTCHours"

    .line 215
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 209
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x4

    .line 210
    .restart local v0    # "arity":I
    const-string v1, "setHours"

    .line 211
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 205
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x3

    .line 206
    .restart local v0    # "arity":I
    const-string v1, "setUTCMinutes"

    .line 207
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 201
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_c
    const/4 v0, 0x3

    .line 202
    .restart local v0    # "arity":I
    const-string v1, "setMinutes"

    .line 203
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 197
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_d
    const/4 v0, 0x2

    .line 198
    .restart local v0    # "arity":I
    const-string v1, "setUTCSeconds"

    .line 199
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 193
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_e
    const/4 v0, 0x2

    .line 194
    .restart local v0    # "arity":I
    const-string v1, "setSeconds"

    .line 195
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 189
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_f
    const/4 v0, 0x1

    .line 190
    .restart local v0    # "arity":I
    const-string v1, "setUTCMilliseconds"

    .line 191
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 185
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_10
    const/4 v0, 0x1

    .line 186
    .restart local v0    # "arity":I
    const-string v1, "setMilliseconds"

    .line 187
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 181
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_11
    const/4 v0, 0x1

    .line 182
    .restart local v0    # "arity":I
    const-string v1, "setTime"

    .line 183
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 177
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_12
    const/4 v0, 0x0

    .line 178
    .restart local v0    # "arity":I
    const-string v1, "getTimezoneOffset"

    .line 179
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 173
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_13
    const/4 v0, 0x0

    .line 174
    .restart local v0    # "arity":I
    const-string v1, "getUTCMilliseconds"

    .line 175
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 169
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_14
    const/4 v0, 0x0

    .line 170
    .restart local v0    # "arity":I
    const-string v1, "getMilliseconds"

    .line 171
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 165
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_15
    const/4 v0, 0x0

    .line 166
    .restart local v0    # "arity":I
    const-string v1, "getUTCSeconds"

    .line 167
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 161
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_16
    const/4 v0, 0x0

    .line 162
    .restart local v0    # "arity":I
    const-string v1, "getSeconds"

    .line 163
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 157
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_17
    const/4 v0, 0x0

    .line 158
    .restart local v0    # "arity":I
    const-string v1, "getUTCMinutes"

    .line 159
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 153
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_18
    const/4 v0, 0x0

    .line 154
    .restart local v0    # "arity":I
    const-string v1, "getMinutes"

    .line 155
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 149
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_19
    const/4 v0, 0x0

    .line 150
    .restart local v0    # "arity":I
    const-string v1, "getUTCHours"

    .line 151
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 145
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1a
    const/4 v0, 0x0

    .line 146
    .restart local v0    # "arity":I
    const-string v1, "getHours"

    .line 147
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 141
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1b
    const/4 v0, 0x0

    .line 142
    .restart local v0    # "arity":I
    const-string v1, "getUTCDay"

    .line 143
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 137
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1c
    const/4 v0, 0x0

    .line 138
    .restart local v0    # "arity":I
    const-string v1, "getDay"

    .line 139
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 133
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1d
    const/4 v0, 0x0

    .line 134
    .restart local v0    # "arity":I
    const-string v1, "getUTCDate"

    .line 135
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 129
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1e
    const/4 v0, 0x0

    .line 130
    .restart local v0    # "arity":I
    const-string v1, "getDate"

    .line 131
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 125
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1f
    const/4 v0, 0x0

    .line 126
    .restart local v0    # "arity":I
    const-string v1, "getUTCMonth"

    .line 127
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 121
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_20
    const/4 v0, 0x0

    .line 122
    .restart local v0    # "arity":I
    const-string v1, "getMonth"

    .line 123
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 117
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_21
    const/4 v0, 0x0

    .line 118
    .restart local v0    # "arity":I
    const-string v1, "getUTCFullYear"

    .line 119
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 113
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_22
    const/4 v0, 0x0

    .line 114
    .restart local v0    # "arity":I
    const-string v1, "getFullYear"

    .line 115
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 109
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_23
    const/4 v0, 0x0

    .line 110
    .restart local v0    # "arity":I
    const-string v1, "getYear"

    .line 111
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 105
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_24
    const/4 v0, 0x0

    .line 106
    .restart local v0    # "arity":I
    const-string v1, "getTime"

    .line 107
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 101
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_25
    const/4 v0, 0x0

    .line 102
    .restart local v0    # "arity":I
    const-string v1, "valueOf"

    .line 103
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 97
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_26
    const/4 v0, 0x0

    .line 98
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 99
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 93
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_27
    const/4 v0, 0x0

    .line 94
    .restart local v0    # "arity":I
    const-string v1, "toUTCString"

    .line 95
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 89
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_28
    const/4 v0, 0x0

    .line 90
    .restart local v0    # "arity":I
    const-string v1, "toLocaleDateString"

    .line 91
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 85
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_29
    const/4 v0, 0x0

    .line 86
    .restart local v0    # "arity":I
    const-string v1, "toLocaleTimeString"

    .line 87
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 81
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2a
    const/4 v0, 0x0

    .line 82
    .restart local v0    # "arity":I
    const-string v1, "toLocaleString"

    .line 83
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 77
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2b
    const/4 v0, 0x0

    .line 78
    .restart local v0    # "arity":I
    const-string v1, "toDateString"

    .line 79
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 73
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2c
    const/4 v0, 0x0

    .line 74
    .restart local v0    # "arity":I
    const-string v1, "toTimeString"

    .line 75
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 69
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2d
    const/4 v0, 0x0

    .line 70
    .restart local v0    # "arity":I
    const-string v1, "toString"

    .line 71
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 65
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2e
    const/4 v0, 0x7

    .line 66
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 67
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 255
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/NativeDate;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 256
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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
