// Validated full-domain cover for the critical midpoint paired-phase inequality.
// clang++ -std=c++17 -O3 -ffp-contract=off verify_critical_midpoint_orbit.cpp -o /tmp/midpoint-orbit
#include <algorithm>
#include <array>
#include <cfenv>
#include <cfloat>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>

#ifdef __FAST_MATH__
#error "Build with standard IEEE floating-point semantics."
#endif
static_assert(std::numeric_limits<double>::is_iec559 && DBL_MANT_DIG == 53);
static_assert(FLT_EVAL_METHOD == 0);

struct Interval {
    double lo, hi;
    Interval(double value = 0) : lo(value), hi(value) {}
    Interval(double lower, double upper) : lo(lower), hi(upper) {}
};

double down(double x) { return std::nextafter(x, -INFINITY); }
double up(double x) { return std::nextafter(x, INFINITY); }

Interval operator+(Interval a, Interval b) {
    return {down(a.lo + b.lo), up(a.hi + b.hi)};
}

Interval operator-(Interval a, Interval b) {
    return {down(a.lo - b.hi), up(a.hi - b.lo)};
}

Interval operator-(Interval a) { return {-a.hi, -a.lo}; }

Interval operator*(Interval a, Interval b) {
    const double p = a.lo * b.lo, q = a.lo * b.hi, r = a.hi * b.lo, s = a.hi * b.hi;
    return {down(std::min({p, q, r, s})), up(std::max({p, q, r, s}))};
}

Interval operator/(Interval a, Interval b) {
    if (b.lo <= 0) std::abort();
    return a * Interval(down(1 / b.hi), up(1 / b.lo));
}

Interval square(Interval a) {
    const double lo = a.lo * a.lo, hi = a.hi * a.hi;
    return {a.lo <= 0 && a.hi >= 0 ? 0 : down(std::min(lo, hi)), up(std::max(lo, hi))};
}

Interval rational(double n, double d) { return Interval(n) / Interval(d); }

// A pair represents real + i sqrt(2) imaginary.
struct Complex {
    Interval real, imaginary;
};

Complex operator+(Complex a, Complex b) {
    return {a.real + b.real, a.imaginary + b.imaginary};
}

Complex operator*(Complex a, Complex b) {
    return {
        a.real * b.real - 2 * a.imaginary * b.imaginary,
        a.real * b.imaginary + a.imaginary * b.real,
    };
}

Complex operator*(Interval a, Complex b) { return {a * b.real, a * b.imaginary}; }
Complex conjugate(Complex a) { return {a.real, -a.imaginary}; }
Interval norm(Complex a) { return square(a.real) + 2 * square(a.imaginary); }

using Box = std::array<Interval, 5>;
enum Result { infeasible, projection, orbit, split };

Result verify(const Box& box) {
    const auto [b, j, g, x, k] = box;
    const Interval half(0.5), one_ninth = rational(1, 9), one_27th = rational(1, 27);
    const Interval kappa = rational(11, 2700), margin = rational(1, 100000);
    const Interval a = half * (1 - b - j), c = half * (1 - b + j);
    const Interval variance = 1 - b - square(j), delta = variance - square(g);
    if (a.hi < 0 || c.hi < 0 || delta.hi < 0) return infeasible;
    const Interval omega_sq = square(x) + 2 * square(k);
    if (omega_sq.lo > (0.25 * b * (1 - b)).hi) return infeasible;
    const Interval beta = a * b * c;
    if ((square(variance * x + half * g * b * j) + 2 * square(variance * k) - beta * delta).lo > 0)
        return infeasible;

    const Interval h =
        (6 * square(g) + 16 * g * k + 32 * omega_sq - 8 * square(b) + 4 * b - 6 * square(j) - 6)
        * one_27th;
    Interval target = rational(8, 243) * b
        + kappa * (8 * (1 - g) - rational(8, 3) * b - rational(32, 3) * k) * one_ninth;
    if (b.lo > 0) target = target - 16 * kappa * omega_sq * one_27th / b;
    const Interval base = 2 * square(h) - target;
    if (base.lo > margin.hi) return projection;

    const Interval masses[] = {a, b, c};
    const Interval g_half = half * g, left = g_half + x, right = x - g_half;
    const Interval two_ninths = rational(2, 9), four_ninths = rational(4, 9);
    const Interval ell_imag = (g + 4 * k) * one_ninth;
    const Complex gamma[] = {{left, k}, {-2 * x, -2 * k}, {right, k}};
    const Complex ell[] = {
        {four_ninths * left, ell_imag}, {-four_ninths * x, -ell_imag},
        {four_ninths * right, ell_imag},
    };
    const Complex remainder[] = {
        {two_ninths * (b + j), one_ninth * j}, {-two_ninths * b, -one_ninth * j},
        {two_ninths * (b - j), one_ninth * j},
    };
    const Interval shift = j * x - b * g_half;
    const Complex minors[] = {
        {shift + x, (1 + j) * k}, {shift + g_half, j * k}, {shift - x, (j - 1) * k},
    };
    Interval budget = b * c * norm(gamma[0]) + a * c * norm(gamma[1]) + a * b * norm(gamma[2]);
    if ((budget - beta).lo > 0) return infeasible;
    budget.lo = std::max(0.0, budget.lo);
    Complex signal[3];
    for (int i = 0; i < 3; ++i) {
        signal[i] = conjugate(minors[i]) * (conjugate(gamma[i]) * ell[i] + masses[i] * remainder[i]);
    }

    // K = L diag(1, 2/3, 16/27) L*, with strict positive pivots.
    const Complex L10 = {rational(1, 3), rational(-1, 3)};
    const Complex L20 = {one_ninth, -two_ninths};
    const Complex L21 = {two_ninths, -four_ninths};
    const Interval energy =
        norm(signal[0] + conjugate(L10) * signal[1] + conjugate(L20) * signal[2])
        + rational(2, 3) * norm(signal[1] + conjugate(L21) * signal[2])
        + rational(16, 27) * norm(signal[2]);
    if ((budget * (base - margin) + energy).lo > 0) return orbit;
    return split;
}

void cover(Box box, std::array<std::uint64_t, 4>& counts, unsigned depth = 0) {
    const Result result = verify(box);
    ++counts[result];
    if (result != split) return;
    if (depth == 95) {
        for (const auto range : box) std::fprintf(stderr, "[%.17g,%.17g] ", range.lo, range.hi);
        std::fprintf(stderr, "unresolved box\n");
        std::exit(1);
    }

    // Floating priorities choose an axis only. The two closed children always cover their parent.
    constexpr double scales[] = {0.75, 1.0, 0.27, 0.50, 0.354};
    std::size_t axis = 0;
    for (std::size_t i = 1; i < box.size(); ++i)
        if ((box[i].hi - box[i].lo) / scales[i] > (box[axis].hi - box[axis].lo) / scales[axis])
            axis = i;
    const Interval old = box[axis];
    const double mid = old.lo + (old.hi - old.lo) / 2;
    if (!(old.lo < mid && mid < old.hi)) std::abort();
    box[axis].hi = mid;
    cover(box, counts, depth + 1);
    box[axis] = {mid, old.hi};
    cover(box, counts, depth + 1);
}

int main() {
    if (std::fesetround(FE_TONEAREST) != 0) return 1;
    // 363/2048 exceeds 1/(4 sqrt(2)). Both signs of k are included.
    constexpr double k_bound = 363.0 / 2048.0;
    std::array<std::uint64_t, 4> counts{};
    cover({Interval(0, 0.75), Interval(0, 1), Interval(rational(43, 100).lo, rational(7, 10).hi),
           Interval(-0.25, 0.25), Interval(-k_bound, k_bound)}, counts);
    if (counts[infeasible] + counts[projection] + counts[orbit] != counts[split] + 1) return 1;
    std::printf("Certified full midpoint interval [43/100,7/10], both phase signs.\n");
    std::printf("Infeasible %llu, projection %llu, orbit %llu, split %llu.\n",
                static_cast<unsigned long long>(counts[infeasible]),
                static_cast<unsigned long long>(counts[projection]),
                static_cast<unsigned long long>(counts[orbit]),
                static_cast<unsigned long long>(counts[split]));
}
