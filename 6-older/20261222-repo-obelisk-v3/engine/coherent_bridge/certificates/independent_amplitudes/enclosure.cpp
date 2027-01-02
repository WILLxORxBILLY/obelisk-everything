/*
 * Arithmetic enclosure for verify.py. Let u=2^-53 and S denote a positive
 * transform of absolute input coefficients. All Bernstein weights lie in [0,1].
 * Round to nearest, with contraction disabled except for explicit std::fma.
 *
 * The sparse input limbs sum exactly to the signed integer. TwoSum normalizes
 * them before multiplication. A weight is stored as its rounded value plus its
 * rounded exact residual. Its error is at most 2*u^2 times the weight. For
 * normalized pairs |low| <= 2*u*|high|. The fused product residual and TwoSum
 * are exact up to underflow. Summing the rounding bounds for the low terms and
 * the omitted low-low product gives errors below 32*u^2*|a*b| in multiply()
 * and 16*u^2*(|a|+|b|) in add(). Partial sums are bounded by twice the sum of
 * absolute terms. In each dot of length <100 this costs less than 4000*u^2*S.
 * Propagating both sparse passes costs less than 1e-27*S. Keeping only the
 * final high component additionally costs at most 2*u*|high|.
 *
 * Each of three explicit dense dot products has length <100. Including the
 * rounded weights, their cumulative error is below 1e-13 times the positive
 * transform of the input magnitudes. The verifier uses 1e-12 times the positive
 * transform of |high|+1e-14*S. Rounding in the nonnegative magnitude sums is
 * covered by the same slack. Underflows in these short sums contribute far
 * below the 1e-100 absolute allowance (weights <=1, <10^8 input terms).
 *
 * Twice the error of an imaginary coefficient bounds its imaginary-part error
 * in the basis (1,i*sqrt(2)). Subtracting the sums of entry errors from each
 * diagonal gives a Hermitian lower bound. In the Schur step let C be the
 * largest pivot-row component. Each real or imaginary update before rounding
 * has magnitude <=3*C*C/pivot. The guarded running maximum bounds the input
 * and update scales. With <10 arithmetic operations per component, the margin
 * 1e-13*n*maximum pays their row sums and rounding of the diagonal subtraction.
 * Diagonal entries only decrease on accepted pivot chains. The finite scale and
 * pivot guards bound intermediates and the effect of underflows in the updates.
 */
#include <algorithm>
#include <cfenv>
#include <cmath>
#include <limits>

extern "C" bool arithmetic_supported() {
    return std::numeric_limits<double>::is_iec559 &&
           std::numeric_limits<double>::digits == 53 &&
           std::fegetround() == FE_TONEAREST;
}

struct Pair { double high, low; };

static Pair two_sum(double a, double b) {
    const double sum = a+b, v = sum-a;
    return {sum, (a-(sum-v))+(b-v)};
}

static Pair add(Pair a, Pair b) {
    const Pair sum = two_sum(a.high, b.high);
    return two_sum(sum.high, (sum.low+a.low)+b.low);
}

static Pair multiply(Pair a, Pair b) {
    const double p = a.high*b.high;
    return two_sum(p, (std::fma(a.high,b.high,-p)+a.high*b.low)+a.low*b.high);
}

extern "C" void sparse_dot(int n, const int* start, const int* index,
                           const double* high, const double* low, const double* weight,
                           const double* tail, double* out, double* remainder) {
    for (int i=0; i<n; ++i) {
        Pair acc{0,0};
        for (int j=start[i]; j<start[i+1]; ++j) {
            const int k = index[j];
            // The integer limbs need normalization before dropping low * low.
            acc = add(acc, multiply(two_sum(high[j],low[j]), {weight[k],tail[k]}));
        }
        out[i] = acc.high;
        remainder[i] = acc.low;
    }
}

extern "C" void transform_axis(int n, long columns, const double* weights,
                               const double* input, double* output) {
    constexpr int tile = 256;
    for (long start=0; start<columns; start+=tile) {
        const int length = std::min<long>(tile, columns-start);
        for (int i=0; i<n; ++i) {
            double accum[tile] = {};
            for (int k=0; k<n; ++k) {
                const double w = weights[i*n+k];
                if (w==0) continue;
                const double* row=input+k*columns+start;
                for (int j=0; j<length; ++j) accum[j] += w*row[j];
            }
            std::copy_n(accum, length, output+i*columns+start);
        }
    }
}

// A cell holds the upper triangle as real and i*sqrt(2) components.
extern "C" long certify(long count, int n, const double* x, const double* bound) {
    const int width = n*(n+1);
    for (long cell=0; cell<count; ++cell, x+=width, bound+=width) {
        double re[10][10], im[10][10], loss[10]={}, maximum=0;
        int offset=0;
        for (int i=0; i<n; ++i) {
            for (int j=i; j<n; ++j, offset+=2) {
                re[i][j] = x[offset];
                im[i][j] = i==j ? 0 : x[offset+1];
                const double error = 1e-12*(bound[offset]+2*bound[offset+1])+1e-100;
                loss[i] += error;
                if (i!=j) loss[j] += error;
                maximum = std::max({maximum, std::abs(re[i][j]), std::abs(im[i][j])});
            }
        }
        if (!(maximum>1e-90 && maximum<1e90)) return cell;
        for (int i=0; i<n; ++i) re[i][i] -= loss[i]*(1+1e-12)+maximum*1e-14;

        // Each computed trailing block is lowered to enclose its exact Schur complement.
        for (int k=0; k<n; ++k) {
            const double pivot = re[k][k];
            if (!(pivot>1e-90)) return cell;
            if (k==n-1) break;
            const double inverse = 1/pivot;
            double column=0;
            for (int j=k+1; j<n; ++j) {
                column = std::max({column, std::abs(re[k][j]), std::abs(im[k][j])});
            }
            maximum += 4*column*column*inverse;
            if (!(maximum<1e90)) return cell;
            const double guard = 1e-13*n*maximum;
            for (int i=k+1; i<n; ++i) {
                const double a=re[k][i]*inverse, b=im[k][i]*inverse;
                for (int j=i; j<n; ++j) {
                    re[i][j] -= a*re[k][j]+2*b*im[k][j];
                    im[i][j] -= a*im[k][j]-b*re[k][j];
                }
                im[i][i] = 0;
                re[i][i] -= guard;
            }
            maximum += 2*guard;
        }
    }
    return -1;
}
