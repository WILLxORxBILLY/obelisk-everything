// Validated high-gauge covers for the critical midpoint quartic.
// Generate critical_midpoint_jet.inc with verify_critical_midpoint_high.py --emit.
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

Result verify_middle(const Box& box) {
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
    Interval base = 2 * square(h) - target;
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
    Complex signal[3], res[3];
    for (int i = 0; i < 3; ++i) {
        res[i] = conjugate(gamma[i]) * ell[i] + masses[i] * remainder[i];
        signal[i] = conjugate(minors[i]) * res[i];
    }

    // K = L diag(1, 2/3, 16/27) L*, with strict positive pivots.
    const Complex L10 = {rational(1, 3), rational(-1, 3)};
    const Complex L20 = {one_ninth, -two_ninths};
    const Complex L21 = {two_ninths, -four_ninths};
    auto energy_norm = [&](const Complex* values) {
        return norm(values[0] + conjugate(L10) * values[1] + conjugate(L20) * values[2])
            + rational(2, 3) * norm(values[1] + conjugate(L21) * values[2])
            + rational(16, 27) * norm(values[2]);
    };
    const Interval energy = energy_norm(signal);
    res[0] = res[0] + Complex{-one_ninth, -rational(1,18)};
    res[2] = res[2] + Complex{-one_ninth, rational(1,18)};
    const Interval full_base = 2 * energy_norm(res) - target;
    if (full_base.lo > base.lo) base = full_base;
    if ((budget * (base - margin) + energy).lo > 0) return orbit;
    return split;
}

Interval sqrt_range(Interval x) {
    if(x.hi<0) std::abort();
    return {x.lo<=0?0:down(std::sqrt(x.lo)),up(std::sqrt(x.hi))};
}
#include "critical_midpoint_jet.inc"
const Complex L10={rational(1,3),rational(-1,3)}, L20={rational(1,9),rational(-2,9)}, L21={rational(2,9),rational(-4,9)};
Interval kernel(const Complex* v) {
    return norm(v[0]+conjugate(L10)*v[1]+conjugate(L20)*v[2])
        + rational(2,3)*norm(v[1]+conjugate(L21)*v[2])+rational(16,27)*norm(v[2]);
}

Result verify_endpoint(const Box& box) {
    const auto [t, A, B, X, Z]=box;
    const Interval t2=square(t), A2=square(A), B2=square(B);
    const Interval delta=1-A2-B2;
    if(delta.hi<0) return infeasible;
    const Interval g=sqrt_range(1-t2), p=1/(1+g);
    const Interval k = Z + B * 0.25;
    const Interval b=t2*B2, j=t*A;
    const Interval a=(1-b-j)*0.5,c=(1-b+j)*0.5,ac=a*c;
    const Interval V=1-t2*(A2+B2);
    if(ac.lo<=0 || V.lo<=0) return split;
    const Interval R_c=(ac*delta-square(V*X+g*t*B*A*0.5)-2*square(V*k))/(ac*V);
    if(R_c.hi<0) return infeasible;
    const Interval R(std::max(0.0,R_c.lo),R_c.hi), chi=1-t2*R;
    if(chi.lo<=0) return split;
    const Interval wa = (rational(289,24300)-rational(137,4050)*t);
    const Interval wx = (rational(578,18225)-rational(137,4050)*t);
    const Interval head=wa*A2+wx*square(X)+rational(1156,18225)*square(Z)+rational(199,97200)*R;
    // Use the desingularized jet as a fallback. Positivity of head and the
    // jet remainder allows t=0 in closed boxes without division.
    const Interval jet=jet_remainder(t,p,A,B,X,Z,R);
    if(!(wa.lo>0 && wx.lo>0 && jet.lo>0) && (head+t2*jet).lo<=0) return split;

    if ((head+t2*jet-ac*chi*rational(1,100)*R).lo>0) return projection;
    // Y-independent spare projection bound, using a completed square on its cross term.
    const Complex w={X,k}, om=t2*B*w;
    const Complex cs[]={{rational(2,3),rational(1,3)},{rational(2,3),0},{rational(2,3),rational(-1,3)}};
    const Complex gamma[]={Complex{g*0.5,0}+om,-2*om,Complex{-g*0.5,0}+om};
    const Complex ell[]={g*rational(1,3)*cs[0]+rational(4,9)*om,
        Complex{0,-g*rational(1,9)}+rational(-4,9)*om,
        -g*rational(1,3)*cs[2]+rational(4,9)*om};
    const Complex rem[]={{rational(2,9)*(b+j),rational(1,9)*j},
        {-rational(2,9)*b,-rational(1,9)*j},{rational(2,9)*(b-j),rational(1,9)*j}};
    const Complex mid_amp=-2*(conjugate(w)*ell[1])+B*rem[1];
    const Complex qsp[]={
        (norm(gamma[0])/a)*ell[0]+gamma[0]*rem[0],
        -2*t2*(w*mid_amp),
        (norm(gamma[2])/c)*ell[2]+gamma[2]*rem[2],
    };
    const Complex neg_gamma[]={
        -chi*rational(1,3)*(gamma[0]*cs[0]),-chi*rational(1,3)*(gamma[1]*cs[1]),
        -chi*rational(1,3)*(gamma[2]*cs[2]),
    };
    const Complex diff[]={qsp[0]+neg_gamma[0],qsp[1]+neg_gamma[1],qsp[2]+neg_gamma[2]};
    if((kernel(qsp)-3*kernel(diff)-rational(1,100)*chi).lo>0) return orbit;
    return split;
}
void cover(Box box, std::array<std::uint64_t, 4>& counts,
           Result (*verify)(const Box&), const std::array<double, 5>& scales, unsigned depth = 0) {
    const Result result = verify(box);
    ++counts[result];
    if (result != split) return;
    if (depth == 95) {
        for (const auto range : box) std::fprintf(stderr, "[%.17g,%.17g] ", range.lo, range.hi);
        std::fprintf(stderr, "unresolved box\n");
        std::exit(1);
    }

    // Floating priorities choose an axis only. The two closed children always cover their parent.
    std::size_t axis = 0;
    for (std::size_t i = 1; i < box.size(); ++i)
        if ((box[i].hi - box[i].lo) / scales[i] > (box[axis].hi - box[axis].lo) / scales[axis])
            axis = i;
    const Interval old = box[axis];
    const double mid = old.lo + (old.hi - old.lo) / 2;
    if (!(old.lo < mid && mid < old.hi)) std::abort();
    box[axis].hi = mid;
    cover(box, counts, verify, scales, depth + 1);
    box[axis] = {mid, old.hi};
    cover(box, counts, verify, scales, depth + 1);
}

void run(const char* label, const Box& box, Result (*verify)(const Box&),
         const std::array<double, 5>& scales) {
    std::array<std::uint64_t, 4> counts{};
    cover(box, counts, verify, scales);
    if (counts[infeasible] + counts[projection] + counts[orbit] != counts[split] + 1)
        std::exit(1);
    std::printf("%s: %llu infeasible, %llu projection, %llu orbit, %llu splits.\n",
                label,
                static_cast<unsigned long long>(counts[infeasible]),
                static_cast<unsigned long long>(counts[projection]),
                static_cast<unsigned long long>(counts[orbit]),
                static_cast<unsigned long long>(counts[split]));
}

int main() {
    if (std::fesetround(FE_TONEAREST) != 0) return 1;
    run("Endpoint t in [0,9/32]",
        {Interval(0, 9.0/32), Interval(0, 1), Interval(0, 1),
         Interval(-0.625, 0.625), Interval(-0.875, 0.625)},
        verify_endpoint, {0.125, 1.0, 1.0, 1.1, 1.55});
    run("Middle gauge in [7/10,24/25]",
        {Interval(0, rational(51,100).hi), Interval(0, 0.715),
         Interval(rational(7,10).lo, rational(24,25).hi),
         Interval(-0.25, 0.25), Interval(-0.177, 0.177)},
        verify_middle, {0.51, 0.715, 0.26, 0.40, 0.28});
}
