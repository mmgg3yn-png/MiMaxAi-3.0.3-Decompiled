package org.mozilla.javascript.v8dtoa;

/* loaded from: classes.dex */
public class FastDtoa {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static final int kFastDtoaMaximalLength = 17;
    static final int kTen4 = 10000;
    static final int kTen5 = 100000;
    static final int kTen6 = 1000000;
    static final int kTen7 = 10000000;
    static final int kTen8 = 100000000;
    static final int kTen9 = 1000000000;
    static final int maximal_target_exponent = -32;
    static final int minimal_target_exponent = -60;

    static boolean roundWeed(FastDtoaBuilder buffer, long distance_too_high_w, long unsafe_interval, long rest, long ten_kappa, long unit) {
        long small_distance = distance_too_high_w - unit;
        long big_distance = distance_too_high_w + unit;
        long rest2 = rest;
        while (rest2 < small_distance && unsafe_interval - rest2 >= ten_kappa && (rest2 + ten_kappa < small_distance || small_distance - rest2 >= (rest2 + ten_kappa) - small_distance)) {
            buffer.decreaseLast();
            rest2 += ten_kappa;
        }
        return (rest2 >= big_distance || unsafe_interval - rest2 < ten_kappa || (rest2 + ten_kappa >= big_distance && big_distance - rest2 <= (rest2 + ten_kappa) - big_distance)) && 2 * unit <= rest2 && rest2 <= unsafe_interval - (4 * unit);
    }

    static long biggestPowerTen(int number, int number_bits) {
        int power;
        int exponent;
        switch (number_bits) {
            case 30:
            case 31:
            case 32:
                if (kTen9 <= number) {
                    power = kTen9;
                    exponent = 9;
                    break;
                }
            case 27:
            case 28:
            case 29:
                if (kTen8 <= number) {
                    power = kTen8;
                    exponent = 8;
                    break;
                }
            case 24:
            case 25:
            case 26:
                if (kTen7 <= number) {
                    power = kTen7;
                    exponent = 7;
                    break;
                }
            case 20:
            case 21:
            case 22:
            case 23:
                if (kTen6 <= number) {
                    power = kTen6;
                    exponent = 6;
                    break;
                }
            case 17:
            case 18:
            case 19:
                if (kTen5 <= number) {
                    power = kTen5;
                    exponent = 5;
                    break;
                }
            case 14:
            case 15:
            case 16:
                if (kTen4 <= number) {
                    power = kTen4;
                    exponent = 4;
                    break;
                }
            case 10:
            case 11:
            case 12:
            case 13:
                if (1000 <= number) {
                    power = 1000;
                    exponent = 3;
                    break;
                }
            case 7:
            case 8:
            case 9:
                if (100 <= number) {
                    power = 100;
                    exponent = 2;
                    break;
                }
            case 4:
            case 5:
            case 6:
                if (10 <= number) {
                    power = 10;
                    exponent = 1;
                    break;
                }
            case 1:
            case 2:
            case 3:
                if (1 <= number) {
                    power = 1;
                    exponent = 0;
                    break;
                }
            case 0:
                power = 0;
                exponent = -1;
                break;
            default:
                power = 0;
                exponent = 0;
                break;
        }
        return (power << 32) | (4294967295L & exponent);
    }

    private static boolean uint64_lte(long a, long b) {
        if (a != b) {
            return (((a > b ? 1 : (a == b ? 0 : -1)) < 0) ^ ((a > 0L ? 1 : (a == 0L ? 0 : -1)) < 0)) ^ ((b > 0L ? 1 : (b == 0L ? 0 : -1)) < 0);
        }
        return true;
    }

    static boolean digitGen(DiyFp low, DiyFp w, DiyFp high, FastDtoaBuilder buffer, int mk) {
        if (low.e() != w.e() || w.e() != high.e()) {
            throw new AssertionError();
        }
        if (!uint64_lte(low.f() + 1, high.f() - 1)) {
            throw new AssertionError();
        }
        if (minimal_target_exponent > w.e() || w.e() > maximal_target_exponent) {
            throw new AssertionError();
        }
        long unit = 1;
        DiyFp too_high = new DiyFp(low.f() - 1, low.e());
        DiyFp too_high2 = new DiyFp(high.f() + 1, high.e());
        DiyFp unsafe_interval = DiyFp.minus(too_high2, too_high);
        DiyFp one = new DiyFp(1 << (-w.e()), w.e());
        int integrals = (int) ((too_high2.f() >>> (-one.e())) & 4294967295L);
        long fractionals = too_high2.f() & (one.f() - 1);
        long result = biggestPowerTen(integrals, 64 - (-one.e()));
        int divider = (int) ((result >>> 32) & 4294967295L);
        int divider_exponent = (int) (result & 4294967295L);
        int kappa = divider_exponent + 1;
        int kappa2 = integrals;
        int divider2 = divider;
        while (kappa > 0) {
            int digit = kappa2 / divider2;
            buffer.append((char) (digit + 48));
            int integrals2 = kappa2 % divider2;
            int integrals3 = kappa - 1;
            long rest = (integrals2 << (-one.e())) + fractionals;
            if (rest < unsafe_interval.f()) {
                buffer.point = (buffer.end - mk) + integrals3;
                return roundWeed(buffer, DiyFp.minus(too_high2, w).f(), unsafe_interval.f(), rest, divider2 << (-one.e()), 1L);
            }
            DiyFp too_low = too_high;
            divider2 /= 10;
            kappa = integrals3;
            kappa2 = integrals2;
            too_high = too_low;
        }
        DiyFp one2 = one;
        DiyFp one3 = unsafe_interval;
        while (true) {
            long fractionals2 = fractionals * 5;
            unit *= 5;
            DiyFp unsafe_interval2 = one3;
            unsafe_interval2.setF(one3.f() * 5);
            unsafe_interval2.setE(unsafe_interval2.e() + 1);
            DiyFp one4 = one2;
            one4.setF(one2.f() >>> 1);
            one4.setE(one4.e() + 1);
            int digit2 = (int) ((fractionals2 >>> (-one4.e())) & 4294967295L);
            buffer.append((char) (digit2 + 48));
            fractionals = fractionals2 & (one4.f() - 1);
            int kappa3 = kappa - 1;
            if (fractionals < unsafe_interval2.f()) {
                buffer.point = (buffer.end - mk) + kappa3;
                return roundWeed(buffer, DiyFp.minus(too_high2, w).f() * unit, unsafe_interval2.f(), fractionals, one4.f(), unit);
            }
            kappa = kappa3;
            one2 = one4;
            one3 = unsafe_interval2;
        }
    }

    static boolean grisu3(double v, FastDtoaBuilder buffer) {
        long bits = Double.doubleToLongBits(v);
        DiyFp w = DoubleHelper.asNormalizedDiyFp(bits);
        DiyFp boundary_minus = new DiyFp();
        DiyFp boundary_plus = new DiyFp();
        DoubleHelper.normalizedBoundaries(bits, boundary_minus, boundary_plus);
        if (boundary_plus.e() != w.e()) {
            throw new AssertionError();
        }
        DiyFp ten_mk = new DiyFp();
        int mk = CachedPowers.getCachedPower(w.e() + 64, minimal_target_exponent, maximal_target_exponent, ten_mk);
        if (minimal_target_exponent > w.e() + ten_mk.e() + 64 || maximal_target_exponent < w.e() + ten_mk.e() + 64) {
            throw new AssertionError();
        }
        DiyFp scaled_w = DiyFp.times(w, ten_mk);
        if (scaled_w.e() != boundary_plus.e() + ten_mk.e() + 64) {
            throw new AssertionError();
        }
        DiyFp scaled_boundary_minus = DiyFp.times(boundary_minus, ten_mk);
        DiyFp scaled_boundary_plus = DiyFp.times(boundary_plus, ten_mk);
        return digitGen(scaled_boundary_minus, scaled_w, scaled_boundary_plus, buffer, mk);
    }

    public static boolean dtoa(double v, FastDtoaBuilder buffer) {
        if (v <= 0.0d) {
            throw new AssertionError();
        }
        if (Double.isNaN(v)) {
            throw new AssertionError();
        }
        if (Double.isInfinite(v)) {
            throw new AssertionError();
        }
        return grisu3(v, buffer);
    }

    public static String numberToString(double v) {
        FastDtoaBuilder buffer = new FastDtoaBuilder();
        if (numberToString(v, buffer)) {
            return buffer.format();
        }
        return null;
    }

    public static boolean numberToString(double v, FastDtoaBuilder buffer) {
        buffer.reset();
        if (v < 0.0d) {
            buffer.append('-');
            v = -v;
        }
        return dtoa(v, buffer);
    }
}
