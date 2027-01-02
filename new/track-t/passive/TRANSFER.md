# Exact obstruction on odd composites

**Theorem.** Let n=2m+1, K=2m, N=n(n+1). On the fast summand express the passive rows in a basis of their complete integral row lattice at two. Let η_r be the codimension in residue of the rows of orders 0,…,K+r in these coordinates. The binary map (1)–(3) below has kernel dimension **exactly η_r**. It starts with D coefficients, where D is the fast overlap count of [STAIRS](STAIRS.md). For r=0 it is square. It requires no lifted grid or search over rates.

On the unchanged rational host the dimension of the kernel through order n+1+r is at most **1+η_r** by the low-block argument at the end of [PRIMES](PRIMES.md), using the longer high window. In particular η₀=0 proves the entire staircase. The converse fails. At n=25 the test gives η₀=1 but [carrying the remaining digits](CARRY.md) gives rational nullity one. At n=39 η₀=2 and the same conclusion holds. These are counterexamples to requiring a unit high determinant in the complete lattice.

## 1. The test

Use binary polynomials Q_i of STAIRS, M=Q_m, g_i=gcd(Q_i,M), s_i=deg g_i, B_i=Q_i/g_i, H_i=B_i Q_{K−i}, and the matching π of [REPAIR](REPAIR.md). Use [A]₊ for the polynomial part at infinity and [A]ₗ for the l coefficients of X⁻¹ through X^(-l). A proper fraction represents the sequence of these negative powers starting at time zero. For each i other than m choose a polynomial P_i of degree below s_i. Set

    P_m = Σ_{i≠m} (M/g_i) P_i,
    h_i = P_i/g_i + ((X P_{π(i)}) mod g_{π(i)})/g_{π(i)}.                  (1)

Determine F of degree below m and a common sequence c by

    F = Σ_i [B_i h_i]₊ / B_i    mod M,     c=(M F+P_m)/M².                (2)

All B_i are units modulo M. In particular B_m=1. Include the center's mate in the sum even though its own g is one. The map returns

    [ H_i c + B_i h_i ]_{s_i+r}     for all i.                            (3)

The center equations vanish identically. After the first s_i equations the remaining r are equivalently the first r coefficients after multiplying the same expression by g_i, by triangularity. [transfer.py](transfer.py) uses this form. A vector of D bits specifies all inputs even when the path polynomials are not split over the binary field.

## 2. The common sequence and the depth condition

Work over a splitting field. The Smith valuations 0 and 2 and the completed lifts in [SHARP](SHARP.md) and REPAIR identify the normalized fast test in residue as follows. Ordinary path states cover the rank nK−D image in the first K+1 blocks. The D extra parameters are completed states divided by four. Indeed choose a basis in residue of the D ordinary invisible directions, lift as in REPAIR and complete to an integral basis. Dividing those D columns by four gives integral outputs at all orders and removes the complete lattice index 4^D. Ordinary changes of the lift only add ordinary path outputs. In particular η_r counts precisely the parameters whose divided outputs can be cancelled on the specified window.

For root λ of g_i put α_{i,λ}/λ³ equal to the residue of P_i/g_i at λ. Thus the sum per root is zero by (1), and h_i is exactly the forced sequence in REPAIR (1). Let v_i be the ordinary correction on the two paths of row i, and m_i^j the sum along its forced trajectory. The observed correction is Yv^j+h^j. It is zero through K+r iff its initial value is zero and

    m_i^j+h_i^j=c_j     for 0≤j<K+r.

This follows from the pooled recursion in REPAIR. By the path transfer there, existence of each row with those sums is equivalent to (3). Sufficiency follows since the unforced row sums span every sequence with recurrence H_i, by simple nodes and nonzero sums on each path mode. At m the requirement is [M c]_{m+r}=[h_m]_{m+r}, with h_m=P_m/M. All possible common sequences on this window therefore have the form in (2) with arbitrary numerator part F of degree below m.

The remaining initial mismatch has sum zero. Varying paths with fixed row sums changes it by precisely the span of the symmetric reflecting vectors φ(μ)=(Q_j(μ)) at the m roots of M. Indeed each matched row contributes a multiple of a full vector, and the center has every node. These span the symmetric vectors with center zero. A sum-zero vector belongs to this span iff it pairs to zero with every φ(μ), since orthogonality first forces symmetry away from the center. It remains to compute these m tests.

## 3. Computing the folded mismatch

Fix μ and use

    f_i(X) = μ (Q_i(μ)+H_i(X)/B_i(μ))/(X+μ).

This is polynomial since Q_i(μ)=Q_{K−i}(μ). For the row paths T_i we have f_i(T_i)1=φ(μ) restricted to the paths plus Q_i(μ)1. At a path eigenvalue ξ≠μ the identity follows by pairing the reflecting equation with the path eigenvector extended by zero, giving the factor μ Q_i(μ)/(ξ+μ) after adding the constant. At ξ=μ the sum of the reflecting path entries is 1/√μ and their squared sum is 1/μ. Here B_i(μ)=1 and H_i'(μ)=μ^(-3/2), giving the same ratio. These values follow directly from the Laurent formula in BINARY, which at a root of Q_j gives Q_{j−1}=√μ and Q_j'=μ^(-3/2). The formula also shows that the two B values on a reflected pair agree at μ.

For a forced input h_i^j=X^j with X a scalar indeterminate, compare φ(μ) paired with the initial reading to the f_i test of the corrected sums m_i+h_i. The additional term is

    E_i(X)=Q_i(μ)+f_i(X)+X·1ᵀ (f_i(X)−f_i(T_i))/(X−T_i) e
          =(X+μ B_i(X)/B_i(μ))/(X+μ).

Here e injects at the reflecting end of the length l=K−i path. For the equality use the two resolvent entries

    1ᵀ(X−T_i)⁻¹e=(Q_l+1)/(X Q_l),
    φ(μ)ᵀ(X−T_i)⁻¹e=(1+Q_i(μ)/Q_l)/(X+μ).

The second follows from the single missing neighbor in the reflecting equation. The expressions for E_i agree as polynomials, including at poles. The empty forced path occurs only where h_i=0.

In the sum over i the f_i cancel in reflected pairs except f_m=μ M/(X+μ). Its test of c gives μ F(μ) by taking the coefficient of X⁻¹. The constant part 1 of E_i cancels because Σ h_i=0. The remaining terms give μ times Σ_i [B_i h_i]₊(μ)/B_i(μ), by the polynomial divided difference formula on each simple fraction. Thus vanishing of all folded tests is exactly (2). This proves necessity and sufficiency and completes the theorem.

## 4. Prime squares collapse to degree p

For n=p² the map reduces further to a fixed point problem on s² bits where s=(p−1)/2, with arithmetic of degree O(p). See [SQUARE](SQUARE.md). In particular the full staircase at n=169, 961 and 1369 follows from binary tests of dimensions 36, 225 and 324 respectively. A positive η is only an obstruction to this sufficient test. [Receipts](transfer.json) include comparisons against independent shifted host matrices through n=27 for selected composite sizes.
