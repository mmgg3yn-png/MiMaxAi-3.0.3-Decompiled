package org.mozilla.javascript;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes.dex */
final class NativeDate extends IdScriptableObject {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int ConstructorId_UTC = -1;
    private static final int ConstructorId_now = -3;
    private static final int ConstructorId_parse = -2;
    private static final double HalfTimeDomain = 8.64E15d;
    private static final double HoursPerDay = 24.0d;
    private static final int Id_constructor = 1;
    private static final int Id_getDate = 17;
    private static final int Id_getDay = 19;
    private static final int Id_getFullYear = 13;
    private static final int Id_getHours = 21;
    private static final int Id_getMilliseconds = 27;
    private static final int Id_getMinutes = 23;
    private static final int Id_getMonth = 15;
    private static final int Id_getSeconds = 25;
    private static final int Id_getTime = 11;
    private static final int Id_getTimezoneOffset = 29;
    private static final int Id_getUTCDate = 18;
    private static final int Id_getUTCDay = 20;
    private static final int Id_getUTCFullYear = 14;
    private static final int Id_getUTCHours = 22;
    private static final int Id_getUTCMilliseconds = 28;
    private static final int Id_getUTCMinutes = 24;
    private static final int Id_getUTCMonth = 16;
    private static final int Id_getUTCSeconds = 26;
    private static final int Id_getYear = 12;
    private static final int Id_setDate = 39;
    private static final int Id_setFullYear = 43;
    private static final int Id_setHours = 37;
    private static final int Id_setMilliseconds = 31;
    private static final int Id_setMinutes = 35;
    private static final int Id_setMonth = 41;
    private static final int Id_setSeconds = 33;
    private static final int Id_setTime = 30;
    private static final int Id_setUTCDate = 40;
    private static final int Id_setUTCFullYear = 44;
    private static final int Id_setUTCHours = 38;
    private static final int Id_setUTCMilliseconds = 32;
    private static final int Id_setUTCMinutes = 36;
    private static final int Id_setUTCMonth = 42;
    private static final int Id_setUTCSeconds = 34;
    private static final int Id_setYear = 45;
    private static final int Id_toDateString = 4;
    private static final int Id_toGMTString = 8;
    private static final int Id_toISOString = 46;
    private static final int Id_toJSON = 47;
    private static final int Id_toLocaleDateString = 7;
    private static final int Id_toLocaleString = 5;
    private static final int Id_toLocaleTimeString = 6;
    private static final int Id_toSource = 9;
    private static final int Id_toString = 2;
    private static final int Id_toTimeString = 3;
    private static final int Id_toUTCString = 8;
    private static final int Id_valueOf = 10;
    private static final int MAXARGS = 7;
    private static final int MAX_PROTOTYPE_ID = 47;
    private static final double MinutesPerDay = 1440.0d;
    private static final double MinutesPerHour = 60.0d;
    private static final double SecondsPerDay = 86400.0d;
    private static final double SecondsPerHour = 3600.0d;
    private static final double SecondsPerMinute = 60.0d;
    private static final String js_NaN_date_str = "Invalid Date";
    private static final double msPerDay = 8.64E7d;
    private static final double msPerHour = 3600000.0d;
    private static final double msPerMinute = 60000.0d;
    private static final double msPerSecond = 1000.0d;
    private static final long serialVersionUID = -8307438915861678966L;
    private double date;
    private static final Object DATE_TAG = "Date";
    private static final DateFormat timeZoneFormatter = new SimpleDateFormat("zzz");
    private static final DateFormat localeDateTimeFormatter = new SimpleDateFormat("MMMM d, yyyy h:mm:ss a z");
    private static final DateFormat localeDateFormatter = new SimpleDateFormat("MMMM d, yyyy");
    private static final DateFormat localeTimeFormatter = new SimpleDateFormat("h:mm:ss a z");

    static void init(Scriptable scope, boolean sealed) {
        NativeDate obj = new NativeDate();
        obj.date = Double.NaN;
        obj.exportAsJSClass(47, scope, sealed);
    }

    private NativeDate() {
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Date";
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public Object getDefaultValue(Class<?> typeHint) {
        if (typeHint == null) {
            typeHint = ScriptRuntime.StringClass;
        }
        return super.getDefaultValue(typeHint);
    }

    double getJSTimeValue() {
        return this.date;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        addIdFunctionProperty(ctor, DATE_TAG, ConstructorId_now, "now", 0);
        addIdFunctionProperty(ctor, DATE_TAG, ConstructorId_parse, "parse", 1);
        addIdFunctionProperty(ctor, DATE_TAG, -1, "UTC", 7);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 1:
                arity = 7;
                s = "constructor";
                break;
            case 2:
                arity = 0;
                s = "toString";
                break;
            case 3:
                arity = 0;
                s = "toTimeString";
                break;
            case 4:
                arity = 0;
                s = "toDateString";
                break;
            case 5:
                arity = 0;
                s = "toLocaleString";
                break;
            case 6:
                arity = 0;
                s = "toLocaleTimeString";
                break;
            case 7:
                arity = 0;
                s = "toLocaleDateString";
                break;
            case 8:
                arity = 0;
                s = "toUTCString";
                break;
            case 9:
                arity = 0;
                s = "toSource";
                break;
            case 10:
                arity = 0;
                s = "valueOf";
                break;
            case 11:
                arity = 0;
                s = "getTime";
                break;
            case 12:
                arity = 0;
                s = "getYear";
                break;
            case 13:
                arity = 0;
                s = "getFullYear";
                break;
            case 14:
                arity = 0;
                s = "getUTCFullYear";
                break;
            case 15:
                arity = 0;
                s = "getMonth";
                break;
            case 16:
                arity = 0;
                s = "getUTCMonth";
                break;
            case 17:
                arity = 0;
                s = "getDate";
                break;
            case 18:
                arity = 0;
                s = "getUTCDate";
                break;
            case 19:
                arity = 0;
                s = "getDay";
                break;
            case 20:
                arity = 0;
                s = "getUTCDay";
                break;
            case 21:
                arity = 0;
                s = "getHours";
                break;
            case 22:
                arity = 0;
                s = "getUTCHours";
                break;
            case 23:
                arity = 0;
                s = "getMinutes";
                break;
            case 24:
                arity = 0;
                s = "getUTCMinutes";
                break;
            case 25:
                arity = 0;
                s = "getSeconds";
                break;
            case 26:
                arity = 0;
                s = "getUTCSeconds";
                break;
            case 27:
                arity = 0;
                s = "getMilliseconds";
                break;
            case 28:
                arity = 0;
                s = "getUTCMilliseconds";
                break;
            case 29:
                arity = 0;
                s = "getTimezoneOffset";
                break;
            case 30:
                arity = 1;
                s = "setTime";
                break;
            case 31:
                arity = 1;
                s = "setMilliseconds";
                break;
            case 32:
                arity = 1;
                s = "setUTCMilliseconds";
                break;
            case 33:
                arity = 2;
                s = "setSeconds";
                break;
            case 34:
                arity = 2;
                s = "setUTCSeconds";
                break;
            case 35:
                arity = 3;
                s = "setMinutes";
                break;
            case 36:
                arity = 3;
                s = "setUTCMinutes";
                break;
            case 37:
                arity = 4;
                s = "setHours";
                break;
            case 38:
                arity = 4;
                s = "setUTCHours";
                break;
            case 39:
                arity = 1;
                s = "setDate";
                break;
            case 40:
                arity = 1;
                s = "setUTCDate";
                break;
            case 41:
                arity = 2;
                s = "setMonth";
                break;
            case 42:
                arity = 2;
                s = "setUTCMonth";
                break;
            case 43:
                arity = 3;
                s = "setFullYear";
                break;
            case 44:
                arity = 3;
                s = "setUTCFullYear";
                break;
            case 45:
                arity = 1;
                s = "setYear";
                break;
            case 46:
                arity = 0;
                s = "toISOString";
                break;
            case 47:
                arity = 1;
                s = "toJSON";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(DATE_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double t;
        double t2;
        if (!f.hasTag(DATE_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case ConstructorId_now /* -3 */:
                return ScriptRuntime.wrapNumber(now());
            case ConstructorId_parse /* -2 */:
                String dataStr = ScriptRuntime.toString(args, 0);
                return ScriptRuntime.wrapNumber(date_parseString(cx, dataStr));
            case -1:
                return ScriptRuntime.wrapNumber(jsStaticFunction_UTC(args));
            case 1:
                return thisObj != null ? date_format(cx, now(), 2) : jsConstructor(cx, args);
            case 47:
                Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
                Object tv = ScriptRuntime.toPrimitive(o, ScriptRuntime.NumberClass);
                if (tv instanceof Number) {
                    double d = ((Number) tv).doubleValue();
                    if (Double.isNaN(d) || Double.isInfinite(d)) {
                        return null;
                    }
                }
                Object toISO = ScriptableObject.getProperty(o, "toISOString");
                if (toISO == NOT_FOUND) {
                    throw ScriptRuntime.typeErrorById("msg.function.not.found.in", "toISOString", ScriptRuntime.toString(o));
                }
                if (!(toISO instanceof Callable)) {
                    throw ScriptRuntime.typeErrorById("msg.isnt.function.in", "toISOString", ScriptRuntime.toString(o), ScriptRuntime.toString(toISO));
                }
                Object result = ((Callable) toISO).call(cx, scope, o, ScriptRuntime.emptyArgs);
                if (!ScriptRuntime.isPrimitive(result)) {
                    throw ScriptRuntime.typeErrorById("msg.toisostring.must.return.primitive", ScriptRuntime.toString(result));
                }
                return result;
            default:
                NativeDate realThis = (NativeDate) ensureType(thisObj, NativeDate.class, f);
                double t3 = realThis.date;
                switch (id) {
                    case 2:
                    case 3:
                    case 4:
                        if (Double.isNaN(t3)) {
                            return js_NaN_date_str;
                        }
                        return date_format(cx, t3, id);
                    case 5:
                    case 6:
                    case 7:
                        if (Double.isNaN(t3)) {
                            return js_NaN_date_str;
                        }
                        return toLocale_helper(t3, id);
                    case 8:
                        if (Double.isNaN(t3)) {
                            return js_NaN_date_str;
                        }
                        return js_toUTCString(t3);
                    case 9:
                        return "(new Date(" + ScriptRuntime.toString(t3) + "))";
                    case 10:
                    case 11:
                        return ScriptRuntime.wrapNumber(t3);
                    case 12:
                    case 13:
                    case 14:
                        if (!Double.isNaN(t3)) {
                            if (id != 14) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = YearFromTime(t3);
                            if (id == 12) {
                                if (!cx.hasFeature(1)) {
                                    t3 -= 1900.0d;
                                } else if (1900.0d <= t3 && t3 < 2000.0d) {
                                    t3 -= 1900.0d;
                                }
                            }
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 15:
                    case 16:
                        if (!Double.isNaN(t3)) {
                            if (id == 15) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = MonthFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 17:
                    case 18:
                        if (!Double.isNaN(t3)) {
                            if (id == 17) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = DateFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 19:
                    case 20:
                        if (!Double.isNaN(t3)) {
                            if (id == 19) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = WeekDay(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 21:
                    case 22:
                        if (!Double.isNaN(t3)) {
                            if (id == 21) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = HourFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 23:
                    case 24:
                        if (!Double.isNaN(t3)) {
                            if (id == 23) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = MinFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 25:
                    case 26:
                        if (!Double.isNaN(t3)) {
                            if (id == 25) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = SecFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 27:
                    case 28:
                        if (!Double.isNaN(t3)) {
                            if (id == 27) {
                                t3 = LocalTime(cx, t3);
                            }
                            t3 = msFromTime(t3);
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 29:
                        if (!Double.isNaN(t3)) {
                            t3 = (t3 - LocalTime(cx, t3)) / msPerMinute;
                        }
                        return ScriptRuntime.wrapNumber(t3);
                    case 30:
                        double t4 = TimeClip(ScriptRuntime.toNumber(args, 0));
                        realThis.date = t4;
                        return ScriptRuntime.wrapNumber(t4);
                    case 31:
                    case 32:
                    case 33:
                    case 34:
                    case 35:
                    case 36:
                    case 37:
                    case 38:
                        double t5 = makeTime(cx, t3, args, id);
                        realThis.date = t5;
                        return ScriptRuntime.wrapNumber(t5);
                    case 39:
                    case 40:
                    case 41:
                    case 42:
                    case 43:
                    case 44:
                        double t6 = makeDate(cx, t3, args, id);
                        realThis.date = t6;
                        return ScriptRuntime.wrapNumber(t6);
                    case 45:
                        double year = ScriptRuntime.toNumber(args, 0);
                        if (Double.isNaN(year) || Double.isInfinite(year)) {
                            t = Double.NaN;
                        } else {
                            if (Double.isNaN(t3)) {
                                t2 = 0.0d;
                            } else {
                                t2 = LocalTime(cx, t3);
                            }
                            if (year >= 0.0d && year <= 99.0d) {
                                year += 1900.0d;
                            }
                            double day = MakeDay(year, MonthFromTime(t2), DateFromTime(t2));
                            t = TimeClip(internalUTC(cx, MakeDate(day, TimeWithinDay(t2))));
                        }
                        realThis.date = t;
                        return ScriptRuntime.wrapNumber(t);
                    case 46:
                        if (!Double.isNaN(t3)) {
                            return js_toISOString(t3);
                        }
                        String msg = ScriptRuntime.getMessageById("msg.invalid.date", new Object[0]);
                        throw ScriptRuntime.rangeError(msg);
                    default:
                        throw new IllegalArgumentException(String.valueOf(id));
                }
        }
    }

    private static double Day(double t) {
        return Math.floor(t / msPerDay);
    }

    private static double TimeWithinDay(double t) {
        double result = t % msPerDay;
        if (result < 0.0d) {
            return result + msPerDay;
        }
        return result;
    }

    private static boolean IsLeapYear(int year) {
        return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
    }

    private static double DayFromYear(double y) {
        return ((((y - 1970.0d) * 365.0d) + Math.floor((y - 1969.0d) / 4.0d)) - Math.floor((y - 1901.0d) / 100.0d)) + Math.floor((y - 1601.0d) / 400.0d);
    }

    private static double TimeFromYear(double y) {
        return DayFromYear(y) * msPerDay;
    }

    private static int YearFromTime(double t) {
        if (Double.isInfinite(t) || Double.isNaN(t)) {
            return 0;
        }
        double y = Math.floor(t / 3.1556952E10d) + 1970.0d;
        double t2 = TimeFromYear(y);
        if (t2 > t) {
            y -= 1.0d;
        } else if ((DaysInYear(y) * msPerDay) + t2 <= t) {
            y += 1.0d;
        }
        return (int) y;
    }

    private static double DayFromMonth(int m, int year) {
        int day;
        int day2 = m * 30;
        if (m >= 7) {
            day = day2 + ((m / 2) - 1);
        } else if (m >= 2) {
            day = day2 + (((m - 1) / 2) - 1);
        } else {
            day = day2 + m;
        }
        if (m >= 2 && IsLeapYear(year)) {
            day++;
        }
        return day;
    }

    private static double DaysInYear(double year) {
        if (Double.isInfinite(year) || Double.isNaN(year)) {
            return Double.NaN;
        }
        return IsLeapYear((int) year) ? 366.0d : 365.0d;
    }

    private static int DaysInMonth(int year, int month) {
        return month == 2 ? IsLeapYear(year) ? 29 : 28 : month >= 8 ? 31 - (month & 1) : (month & 1) + 30;
    }

    private static int MonthFromTime(double t) {
        int mstart;
        int year = YearFromTime(t);
        int d = ((int) (Day(t) - DayFromYear(year))) - 59;
        if (d < 0) {
            return d < -28 ? 0 : 1;
        }
        if (IsLeapYear(year)) {
            if (d == 0) {
                return 1;
            }
            d--;
        }
        int estimate = d / 30;
        switch (estimate) {
            case 0:
                return 2;
            case 1:
                mstart = 31;
                break;
            case 2:
                mstart = 61;
                break;
            case 3:
                mstart = 92;
                break;
            case 4:
                mstart = 122;
                break;
            case 5:
                mstart = 153;
                break;
            case 6:
                mstart = ByteCode.INVOKESTATIC;
                break;
            case 7:
                mstart = 214;
                break;
            case 8:
                mstart = 245;
                break;
            case 9:
                mstart = 275;
                break;
            case 10:
                return 11;
            default:
                throw Kit.codeBug();
        }
        return d >= mstart ? estimate + 2 : estimate + 1;
    }

    private static int DateFromTime(double t) {
        int mdays;
        int mstart;
        int year = YearFromTime(t);
        int d = ((int) (Day(t) - DayFromYear(year))) - 59;
        if (d < 0) {
            return (d < -28 ? d + 31 + 28 : d + 28) + 1;
        }
        if (IsLeapYear(year)) {
            if (d == 0) {
                return 29;
            }
            d--;
        }
        switch (d / 30) {
            case 0:
                int mdays2 = d + 1;
                return mdays2;
            case 1:
                mdays = 31;
                mstart = 31;
                break;
            case 2:
                mdays = 30;
                mstart = 61;
                break;
            case 3:
                mdays = 31;
                mstart = 92;
                break;
            case 4:
                mdays = 30;
                mstart = 122;
                break;
            case 5:
                mdays = 31;
                mstart = 153;
                break;
            case 6:
                mdays = 31;
                mstart = ByteCode.INVOKESTATIC;
                break;
            case 7:
                mdays = 30;
                mstart = 214;
                break;
            case 8:
                mdays = 31;
                mstart = 245;
                break;
            case 9:
                mdays = 30;
                mstart = 275;
                break;
            case 10:
                return (d - 275) + 1;
            default:
                throw Kit.codeBug();
        }
        int d2 = d - mstart;
        if (d2 < 0) {
            d2 += mdays;
        }
        return d2 + 1;
    }

    private static int WeekDay(double t) {
        double result = (Day(t) + 4.0d) % 7.0d;
        if (result < 0.0d) {
            result += 7.0d;
        }
        return (int) result;
    }

    private static double now() {
        return System.currentTimeMillis();
    }

    private static double DaylightSavingTA(Context cx, double t) {
        if (t < 0.0d) {
            int year = EquivalentYear(YearFromTime(t));
            double day = MakeDay(year, MonthFromTime(t), DateFromTime(t));
            t = MakeDate(day, TimeWithinDay(t));
        }
        Date date = new Date((long) t);
        if (cx.getTimeZone().inDaylightTime(date)) {
            return msPerHour;
        }
        return 0.0d;
    }

    private static int EquivalentYear(int year) {
        int day = (((int) DayFromYear(year)) + 4) % 7;
        if (day < 0) {
            day += 7;
        }
        if (IsLeapYear(year)) {
            switch (day) {
                case 0:
                    return 1984;
                case 1:
                    return 1996;
                case 2:
                    return 1980;
                case 3:
                    return 1992;
                case 4:
                    return 1976;
                case 5:
                    return 1988;
                case 6:
                    return 1972;
            }
        }
        switch (day) {
            case 0:
                return 1978;
            case 1:
                return 1973;
            case 2:
                return 1985;
            case 3:
                return 1986;
            case 4:
                return 1981;
            case 5:
                return 1971;
            case 6:
                return 1977;
        }
        throw Kit.codeBug();
    }

    private static double LocalTime(Context cx, double t) {
        return cx.getTimeZone().getRawOffset() + t + DaylightSavingTA(cx, t);
    }

    private static double internalUTC(Context cx, double t) {
        double local = t - cx.getTimeZone().getRawOffset();
        return local - DaylightSavingTA(cx, local);
    }

    private static int HourFromTime(double t) {
        double result = Math.floor(t / msPerHour) % HoursPerDay;
        if (result < 0.0d) {
            result += HoursPerDay;
        }
        return (int) result;
    }

    private static int MinFromTime(double t) {
        double result = Math.floor(t / msPerMinute) % 60.0d;
        if (result < 0.0d) {
            result += 60.0d;
        }
        return (int) result;
    }

    private static int SecFromTime(double t) {
        double result = Math.floor(t / msPerSecond) % 60.0d;
        if (result < 0.0d) {
            result += 60.0d;
        }
        return (int) result;
    }

    private static int msFromTime(double t) {
        double result = t % msPerSecond;
        if (result < 0.0d) {
            result += msPerSecond;
        }
        return (int) result;
    }

    private static double MakeTime(double hour, double min, double sec, double ms) {
        return (((((hour * 60.0d) + min) * 60.0d) + sec) * msPerSecond) + ms;
    }

    private static double MakeDay(double year, double month, double date) {
        double year2 = year + Math.floor(month / 12.0d);
        double month2 = month % 12.0d;
        if (month2 < 0.0d) {
            month2 += 12.0d;
        }
        double yearday = Math.floor(TimeFromYear(year2) / msPerDay);
        double monthday = DayFromMonth((int) month2, (int) year2);
        return ((yearday + monthday) + date) - 1.0d;
    }

    private static double MakeDate(double day, double time) {
        return (msPerDay * day) + time;
    }

    private static double TimeClip(double d) {
        if (Double.isNaN(d) || d == Double.POSITIVE_INFINITY || d == Double.NEGATIVE_INFINITY || Math.abs(d) > HalfTimeDomain) {
            return Double.NaN;
        }
        if (d > 0.0d) {
            return Math.floor(0.0d + d);
        }
        return Math.ceil(0.0d + d);
    }

    private static double date_msecFromDate(double year, double mon, double mday, double hour, double min, double sec, double msec) {
        double day = MakeDay(year, mon, mday);
        double time = MakeTime(hour, min, sec, msec);
        double result = MakeDate(day, time);
        return result;
    }

    private static double date_msecFromArgs(Object[] args) {
        double[] array = new double[7];
        for (int loop = 0; loop < 7; loop++) {
            if (loop < args.length) {
                double d = ScriptRuntime.toNumber(args[loop]);
                if (Double.isNaN(d) || Double.isInfinite(d)) {
                    return Double.NaN;
                }
                array[loop] = ScriptRuntime.toInteger(args[loop]);
            } else if (loop == 2) {
                array[loop] = 1.0d;
            } else {
                array[loop] = 0.0d;
            }
        }
        if (array[0] >= 0.0d && array[0] <= 99.0d) {
            array[0] = array[0] + 1900.0d;
        }
        return date_msecFromDate(array[0], array[1], array[2], array[3], array[4], array[5], array[6]);
    }

    private static double jsStaticFunction_UTC(Object[] args) {
        if (args.length == 0) {
            return Double.NaN;
        }
        return TimeClip(date_msecFromArgs(args));
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x009c, code lost:
    
        r11 = -1;
     */
    /* JADX WARN: Removed duplicated region for block: B:13:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x017f A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static double parseISOString(org.mozilla.javascript.Context r56, java.lang.String r57) {
        /*
            Method dump skipped, instructions count: 822
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeDate.parseISOString(org.mozilla.javascript.Context, java.lang.String):double");
    }

    /* JADX WARN: Removed duplicated region for block: B:51:0x01c4  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x01c3 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static double date_parseString(org.mozilla.javascript.Context r50, java.lang.String r51) {
        /*
            Method dump skipped, instructions count: 860
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeDate.date_parseString(org.mozilla.javascript.Context, java.lang.String):double");
    }

    private static String date_format(Context cx, double t, int methodId) {
        double t2;
        StringBuilder result = new StringBuilder(60);
        double local = LocalTime(cx, t);
        if (methodId != 3) {
            appendWeekDayName(result, WeekDay(local));
            result.append(' ');
            appendMonthName(result, MonthFromTime(local));
            result.append(' ');
            append0PaddedUint(result, DateFromTime(local), 2);
            result.append(' ');
            int year = YearFromTime(local);
            if (year < 0) {
                result.append('-');
                year = -year;
            }
            append0PaddedUint(result, year, 4);
            if (methodId != 4) {
                result.append(' ');
            }
        }
        if (methodId != 4) {
            append0PaddedUint(result, HourFromTime(local), 2);
            result.append(':');
            append0PaddedUint(result, MinFromTime(local), 2);
            result.append(':');
            append0PaddedUint(result, SecFromTime(local), 2);
            int minutes = (int) Math.floor((cx.getTimeZone().getRawOffset() + DaylightSavingTA(cx, t)) / msPerMinute);
            int offset = ((minutes / 60) * 100) + (minutes % 60);
            if (offset > 0) {
                result.append(" GMT+");
            } else {
                result.append(" GMT-");
                offset = -offset;
            }
            append0PaddedUint(result, offset, 4);
            if (t >= 0.0d) {
                t2 = t;
            } else {
                int equiv = EquivalentYear(YearFromTime(local));
                double day = MakeDay(equiv, MonthFromTime(t), DateFromTime(t));
                t2 = MakeDate(day, TimeWithinDay(t));
            }
            result.append(" (");
            Date date = new Date((long) t2);
            synchronized (timeZoneFormatter) {
                result.append(timeZoneFormatter.format(date));
            }
            result.append(')');
        }
        return result.toString();
    }

    private static Object jsConstructor(Context cx, Object[] args) {
        double date;
        NativeDate obj = new NativeDate();
        if (args.length == 0) {
            obj.date = now();
            return obj;
        }
        if (args.length == 1) {
            Object arg0 = args[0];
            if (arg0 instanceof NativeDate) {
                obj.date = ((NativeDate) arg0).date;
                return obj;
            }
            if (arg0 instanceof Scriptable) {
                arg0 = ((Scriptable) arg0).getDefaultValue(null);
            }
            if (arg0 instanceof CharSequence) {
                date = date_parseString(cx, arg0.toString());
            } else {
                date = ScriptRuntime.toNumber(arg0);
            }
            obj.date = TimeClip(date);
            return obj;
        }
        double time = date_msecFromArgs(args);
        if (!Double.isNaN(time) && !Double.isInfinite(time)) {
            time = TimeClip(internalUTC(cx, time));
        }
        obj.date = time;
        return obj;
    }

    private static String toLocale_helper(double t, int methodId) {
        DateFormat formatter;
        String format;
        switch (methodId) {
            case 5:
                formatter = localeDateTimeFormatter;
                break;
            case 6:
                formatter = localeTimeFormatter;
                break;
            case 7:
                formatter = localeDateFormatter;
                break;
            default:
                throw new AssertionError();
        }
        synchronized (formatter) {
            format = formatter.format(new Date((long) t));
        }
        return format;
    }

    private static String js_toUTCString(double date) {
        StringBuilder result = new StringBuilder(60);
        appendWeekDayName(result, WeekDay(date));
        result.append(", ");
        append0PaddedUint(result, DateFromTime(date), 2);
        result.append(' ');
        appendMonthName(result, MonthFromTime(date));
        result.append(' ');
        int year = YearFromTime(date);
        if (year < 0) {
            result.append('-');
            year = -year;
        }
        append0PaddedUint(result, year, 4);
        result.append(' ');
        append0PaddedUint(result, HourFromTime(date), 2);
        result.append(':');
        append0PaddedUint(result, MinFromTime(date), 2);
        result.append(':');
        append0PaddedUint(result, SecFromTime(date), 2);
        result.append(" GMT");
        return result.toString();
    }

    private static String js_toISOString(double t) {
        StringBuilder result = new StringBuilder(27);
        int year = YearFromTime(t);
        if (year < 0) {
            result.append('-');
            append0PaddedUint(result, -year, 6);
        } else if (year > 9999) {
            result.append('+');
            append0PaddedUint(result, year, 6);
        } else {
            append0PaddedUint(result, year, 4);
        }
        result.append('-');
        append0PaddedUint(result, MonthFromTime(t) + 1, 2);
        result.append('-');
        append0PaddedUint(result, DateFromTime(t), 2);
        result.append('T');
        append0PaddedUint(result, HourFromTime(t), 2);
        result.append(':');
        append0PaddedUint(result, MinFromTime(t), 2);
        result.append(':');
        append0PaddedUint(result, SecFromTime(t), 2);
        result.append('.');
        append0PaddedUint(result, msFromTime(t), 3);
        result.append('Z');
        return result.toString();
    }

    private static void append0PaddedUint(StringBuilder sb, int i, int minWidth) {
        if (i < 0) {
            Kit.codeBug();
        }
        int scale = 1;
        int minWidth2 = minWidth - 1;
        if (i >= 10) {
            if (i < 1000000000) {
                while (true) {
                    int newScale = scale * 10;
                    if (i < newScale) {
                        break;
                    }
                    minWidth2--;
                    scale = newScale;
                }
            } else {
                minWidth2 -= 9;
                scale = 1000000000;
            }
        }
        while (minWidth2 > 0) {
            sb.append('0');
            minWidth2--;
        }
        while (scale != 1) {
            sb.append((char) ((i / scale) + 48));
            i %= scale;
            scale /= 10;
        }
        sb.append((char) (i + 48));
    }

    private static void appendMonthName(StringBuilder sb, int index) {
        int index2 = index * 3;
        for (int i = 0; i != 3; i++) {
            sb.append("JanFebMarAprMayJunJulAugSepOctNovDec".charAt(index2 + i));
        }
    }

    private static void appendWeekDayName(StringBuilder sb, int index) {
        int index2 = index * 3;
        for (int i = 0; i != 3; i++) {
            sb.append("SunMonTueWedThuFriSat".charAt(index2 + i));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0023  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0029  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x00d9  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0025  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static double makeTime(org.mozilla.javascript.Context r27, double r28, java.lang.Object[] r30, int r31) {
        /*
            Method dump skipped, instructions count: 246
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeDate.makeTime(org.mozilla.javascript.Context, double, java.lang.Object[], int):double");
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0020  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0026  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0022  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static double makeDate(org.mozilla.javascript.Context r22, double r23, java.lang.Object[] r25, int r26) {
        /*
            Method dump skipped, instructions count: 216
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeDate.makeDate(org.mozilla.javascript.Context, double, java.lang.Object[], int):double");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -2020003546:
                if (s.equals("toLocaleString")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case -1919317088:
                if (s.equals("getUTCMilliseconds")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case -1781441930:
                if (s.equals("toSource")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case -1776922004:
                if (s.equals("toString")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -1672509548:
                if (s.equals("setMilliseconds")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case -1588406278:
                if (s.equals("constructor")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -1573876166:
                if (s.equals("toDateString")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -1326181948:
                if (s.equals("toGMTString")) {
                    c = '/';
                    break;
                }
                c = 65535;
                break;
            case -1312629223:
                if (s.equals("toTimeString")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -1288010167:
                if (s.equals("getSeconds")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case -1249364890:
                if (s.equals("getDay")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case -1031333299:
                if (s.equals("setUTCHours")) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case -1026722370:
                if (s.equals("setUTCMonth")) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case -999283436:
                if (s.equals("setUTCMilliseconds")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case -974463506:
                if (s.equals("setFullYear")) {
                    c = '*';
                    break;
                }
                c = 65535;
                break;
            case -973718674:
                if (s.equals("setUTCFullYear")) {
                    c = '+';
                    break;
                }
                c = 65535;
                break;
            case -942753471:
                if (s.equals("getUTCHours")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case -938142542:
                if (s.equals("getUTCMonth")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case -885883678:
                if (s.equals("getFullYear")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -869188125:
                if (s.equals("toJSON")) {
                    c = '.';
                    break;
                }
                c = 65535;
                break;
            case -493762846:
                if (s.equals("getTimezoneOffset")) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case -256399843:
                if (s.equals("setMinutes")) {
                    c = '\"';
                    break;
                }
                c = 65535;
                break;
            case -75605980:
                if (s.equals("getDate")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case -75121853:
                if (s.equals("getTime")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case -74977101:
                if (s.equals("getYear")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case -30544068:
                if (s.equals("getUTCDate")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 216418961:
                if (s.equals("getUTCMinutes")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case 231605032:
                if (s.equals("valueOf")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 546336410:
                if (s.equals("toUTCString")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 648795069:
                if (s.equals("setSeconds")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 798017530:
                if (s.equals("getUTCFullYear")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 830298702:
                if (s.equals("getUTCDay")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 990550173:
                if (s.equals("setUTCMinutes")) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case 1078252731:
                if (s.equals("toISOString")) {
                    c = '-';
                    break;
                }
                c = 65535;
                break;
            case 1121613873:
                if (s.equals("getUTCSeconds")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 1162969076:
                if (s.equals("toLocaleDateString")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 1394182093:
                if (s.equals("setHours")) {
                    c = '$';
                    break;
                }
                c = 65535;
                break;
            case 1398793022:
                if (s.equals("setMonth")) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case 1424216019:
                if (s.equals("toLocaleTimeString")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 1711705224:
                if (s.equals("getMilliseconds")) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 1895745085:
                if (s.equals("setUTCSeconds")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case 1906261168:
                if (s.equals("setUTCDate")) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            case 1955294553:
                if (s.equals("getHours")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 1959905482:
                if (s.equals("getMonth")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 1984503600:
                if (s.equals("setDate")) {
                    c = '&';
                    break;
                }
                c = 65535;
                break;
            case 1984987727:
                if (s.equals("setTime")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 1985132479:
                if (s.equals("setYear")) {
                    c = ',';
                    break;
                }
                c = 65535;
                break;
            case 2101762217:
                if (s.equals("getMinutes")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                return 1;
            case 1:
                return 2;
            case 2:
                return 3;
            case 3:
                return 4;
            case 4:
                return 5;
            case 5:
                return 6;
            case 6:
                return 7;
            case 7:
                return 8;
            case '\b':
                return 9;
            case '\t':
                return 10;
            case '\n':
                return 11;
            case 11:
                return 12;
            case '\f':
                return 13;
            case '\r':
                return 14;
            case 14:
                return 15;
            case 15:
                return 16;
            case 16:
                return 17;
            case 17:
                return 18;
            case 18:
                return 19;
            case 19:
                return 20;
            case 20:
                return 21;
            case 21:
                return 22;
            case 22:
                return 23;
            case 23:
                return 24;
            case 24:
                return 25;
            case 25:
                return 26;
            case 26:
                return 27;
            case 27:
                return 28;
            case 28:
                return 29;
            case 29:
                return 30;
            case 30:
                return 31;
            case 31:
                return 32;
            case ' ':
                return 33;
            case '!':
                return 34;
            case '\"':
                return 35;
            case '#':
                return 36;
            case '$':
                return 37;
            case '%':
                return 38;
            case '&':
                return 39;
            case '\'':
                return 40;
            case '(':
                return 41;
            case ')':
                return 42;
            case '*':
                return 43;
            case '+':
                return 44;
            case ',':
                return 45;
            case '-':
                return 46;
            case '.':
                return 47;
            case '/':
                return 8;
            default:
                return 0;
        }
    }
}
