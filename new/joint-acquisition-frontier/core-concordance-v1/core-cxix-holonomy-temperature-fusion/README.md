# CXIX — Historical holonomy, tunnelling, entropy, causal action and fusion on one generated square

This is a source-composition theorem using the original Obelisk route, not a new general theorem about thermal physics. Historical V6 PortTransport square_trace, HolonomyTemperature, CausalAction, FormTemperature and CXI/CXVII give the ingredients. The result makes their relation exact on one rational family, and gives an explicit obstruction to claiming a finite fusion record determines physical temperature.

## One generated square

Set a=(1,0), b=(0,1), c=(1,1), d=(1+x,1), x>0 rational. The old projective bracket ratio

    [a,b][c,d]/([a,d][b,c]) = x

is positive and all four lines are distinct. By the old forced-transport theorem the four-edge holonomy in the basis (a,b) has eigenvalues -x,-1/x (order can be reversed by the traversal convention). The harmonic quadruple x=1 returns -I. By CXVII each rational d is constructed from the original transport T and harmonic quarter-turn J; the transport choice is not independent at each x. No arbitrary Euclidean or Hilbert reference is introduced in this rational generation.

For x≥1 the original HolonomyTemperature reading drops the overall minus sign and normalizes the positive operator. The state eigenweights are p=x²/(1+x²), 1-p, its Bloch contrast r=(x²-1)/(x²+1), and the dimensionless temperature parameter in the historical normalization is β=2 log x. The signed holonomy itself has not been replaced by its positive reading in any execution claim.

On the same eigenvalues, historical CausalAction's two-modulus spectral variance is L=(x−1/x)²/2 and W=x+1/x. Therefore

    L/W² = r²/2 = (1/2)tanh²(β/2).

Its normalization is the one explicitly stated in CausalAction (not a new normalization of Finster's full action). There is also an exact factorization into involutions A=X and B=[[0,-1/x],[-x,0]] with AB=diag(-x,-1/x), up to traversal order; B²=I and B is not symmetric unless x=1. Both eigenport pairs are rational and hence generated. In this exterior-involution model g=tr(AB)/2=−(x+1/x)/2, commutator square 4(g²−1), L=2(g²−1). This is the hyperbolic sector complementary to CXVIII's compact signed comparison sector.

Consequently the square's *declared* thermal entropy is H=h₂((1+sqrt(2L/W²))/2), with H=1 exactly at harmonic x=1 and falling monotonically to zero as x→∞; L/W² goes from zero towards 1/2. This is a relation of one generated holonomy spectrum, not equality of independent arbitrary entropy readings. The equilibrium equation of the old HolonomyTemperature follows at this β under its declared hypotheses, but the physical area scale and quantum spectrum condition are not derived by this calculation.

## Exact categorical blindness

Take any resolution n=2^k with k≥2, and x=1+nL for any positive integer L. The fourth direction d=(2+nL,1) has exactly the same reduction as d₀=(2,1) at level n. At *every* dyadic resolution, even above n, all six pairwise fusion intersection **counts** coincide with the harmonic square: the six bracket valuations are unchanged. Indeed determinants involving a are units; det(b,c) is -1; det(c,d) is -x odd; det(b,d)=-(x+1) has valuation exactly 1 because x≡1 mod4. CXI identifies each pair's intersection size g² from the gcd with the modulus.

Nevertheless β=2 log(1+nL) is unbounded, H→0, and L/W²→1/2, whereas the identical level-n labels of the harmonic control give β=0,H=1,L=0. Thus not even all-resolution pairwise fusion *counts* can bound the temperature or recover the spectral information. Exact signed marked bracket values (not just gcds), calibrated closure and the historical positive-state reading distinguish these squares. The full signed holonomy is a strictly richer physical bridge than the dimensions of its pair interfaces.

This is the explicit reason one must compose historical cone/ports, the signed geometry, and fusion instead of reducing the substrate to a catalogue of boundary dimensions.

## Validation and provenance

Exact replay checks 359 rational x, the historic four transport formula, determinant one, trace, spectral probabilities and normalized variance, and 60 same-label/all-pair-valuation controls. The general algebra above is not an enumeration-based assertion. No new Lean/native hardware execution is claimed.

Source pins: [PortTransport](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/PortTransport.lean), [HolonomyTemperature](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/ObeliskV6/Analysis/HolonomyTemperature.lean), [FormTemperature](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormTemperature.lean), [CausalAction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/CausalAction.lean), [CXI](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6006c51d16b7f64932d4c579025ce610288aeb84/new/joint-acquisition-frontier/core-concordance-v1/core-cxi-geometric-port-tower), [CXVII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6d45a2fccd486b062d6d9d30131a0bbc19996fd1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvii-historical-port-generation), [CXVIII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e6ab983db5d6a55dff7fcdeadca033603ff961e6/new/joint-acquisition-frontier/core-concordance-v1/core-cxviii-entropy-fusion-causal).
