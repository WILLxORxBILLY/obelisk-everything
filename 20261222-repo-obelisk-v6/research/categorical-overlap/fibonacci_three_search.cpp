// Exact bounded nonvanishing for six Fibonacci strands. C++17, no dependencies.
// Compiling: c++ -std=c++17 -O3 fibonacci_three_search.cpp -o fib3 && ./fib3
//
// Labels 0 = vacuum, 1 = tau. Coordinates 010,011,101,110,111 record
// (x2,x3,x4) of a left path to vacuum. Divide ordinary amplitudes by
// sqrt(psi)^(number of zeros), psi = z+z^-1, and remove the R_tau phase.
// Then the upper triple vacuum state is e101 up to a scalar, and the
// all-tau column functional is y101 - y111 up to a scalar. The computation
// below covers all signed words, with NO restriction on their permutations.
//
// Work in the two evaluations of Z[z]/Phi5(z) at z and z^-1 modulo p.
// Exact zero implies both evaluations vanish. Generate the projective
// prefix orbit of the vector and transposed suffix orbit of the functional.
// Scalar normalization in either field preserves the test. Prefixes can
// also be quotiented by reversing strands (swap 011 and 110, generators
// i <-> 6-i), and changing all crossing signs (swap evaluations), since
// each involution preserves the starting vector, the test functional and
// the set of all possible suffixes of any given length.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <cstdlib>
#include <vector>

namespace {
using U = std::uint32_t;
constexpr U p = 27581, z = 5898, zi = 8871, psi = (z+zi)%p;
constexpr U power(U a, U n) {
    U r = 1;
    for (; n; n >>= 1, a=a*a%p) if (n&1) r=r*a%p;
    return r;
}
constexpr bool prime() {
    for (U i=2; i*i<=p; ++i) if (p%i==0) return false;
    return true;
}
static_assert(prime() && z!=1 && power(z,5)==1 && z*zi%p==1);
static_assert(5ULL*(p-1)*(p-1) < (1ULL<<32));
using Point = std::array<U,5>;
using Pair = std::array<Point,2>;

void normalize(Point& v) {
    for (U e : v) if (e) {
        U a=power(e,p-2);
        for (auto& x:v) x=x*a%p;
        return;
    }
    throw std::logic_error("zero projective vector");
}

Point step(Point v, int generator, bool dual) {
    U r = generator>0 ? p-zi : p-z;  // R_1/R_tau or its inverse
    auto scale = [&](int i) { v[i]=r*v[i]%p; };
    auto mix = [&](int i,int j) {
        // Mixed matrix = I + psi*(r-1) * (1,1)^t (psi,1).
        U s = dual ? v[i]+v[j] : psi*v[i]+v[j];
        U t = (s%p)*(psi*(r-1)%p)%p;
        v[i]=(v[i]+(dual ? psi*t : t))%p;
        v[j]=(v[j]+t)%p;
    };
    switch (std::abs(generator)) {
        case 1: scale(0); scale(1); break;
        case 2: mix(0,3); mix(1,4); break;
        case 3: scale(0); mix(2,4); break;
        case 4: mix(0,1); mix(3,4); break;
        case 5: scale(0); scale(3); break;
    }
    normalize(v);
    return v;
}

Pair prefix_representative(Pair v) {
    auto sort_pair = [](Pair& q) {if(q[1]<q[0]) std::swap(q[0],q[1]);};
    sort_pair(v);
    Pair w=v;
    for (auto& e:w) {
        std::swap(e[1],e[3]);
        normalize(e);
    }
    sort_pair(w);
    return std::min(v,w);
}

std::vector<Pair> orbit(Point initial,int depth,bool dual) {
    std::vector<Pair> current{{initial,initial}};
    for (int level=1;level<=depth;++level) {
        auto next=current;  // include shorter words
        for (const auto& v:current) {
            for (int g=-5; g<=5; ++g) if (g) {
                Pair w{step(v[0],g,dual),step(v[1],-g,dual)};
                next.push_back(dual ? w : prefix_representative(w));
            }
        }
        std::sort(next.begin(),next.end());
        next.erase(std::unique(next.begin(),next.end()),next.end());
        current.swap(next);
    }
    return current;
}

bool annihilates(const Point& f,const Point& v) {
    U a=0;
    for (int i=0;i<5;++i) a+=f[i]*v[i];
    return a%p==0;
}
}

int main(int argc, char** argv) {
    // The Python path calculation checks every column of every signed
    // generator and its transpose in both evaluations.
    if (argc == 2 && std::string(argv[1]) == "--basis") {
        for (int g=-5;g<=5;++g) if (g) for (bool dual:{false,true}) {
            for (int i=0;i<5;++i) {
                Point v{}; v[i]=1;
                for (auto e:step(v,g,dual)) std::cout << e << ' ';
                std::cout << '\n';
            }
        }
        return 0;
    }
    if (argc != 1) return 2;
    constexpr int left=10,right=8;
    const auto vectors=orbit({0,0,1,0,0},left,false);
    const auto forms=orbit({0,0,1,0,p-1},right,true);
    std::cout << "prefixes " << vectors.size() << ", suffixes " << forms.size() << std::endl;
    std::uint64_t candidates=0;
    for (const auto& v:vectors) for(const auto& f:forms) {
        if (annihilates(f[0],v[0]) && annihilates(f[1],v[1])) ++candidates;
    }
    std::cout << "length <= " << left+right << ", surviving pairs " << candidates << '\n';
    return candidates ? 1 : 0;
}
