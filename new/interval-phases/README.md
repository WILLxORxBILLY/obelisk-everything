# More than four rays can be tested with two rotations

In the stationary hidden-qubit model, exact delivery forces a family of **interval sums of forbidden amplitudes to vanish**. The sums apply to every adaptive controller, even with arbitrary extra paired modes and internal measurements. A finite family of physical tuples gives an inverse-polynomial error bound whenever these tests cover a strict majority of the simulated rays. The test can also be applied on every translated posterior at the last cut. It uses no purchase or sign contract.

[Quantitative result for the six-call 1948 prefix](HAAR.md) · [Checks](replay.txt) · [Handoff](HANDOFF.md) · [Ledger](LEDGER.md)

![When two contact pairs separate, and how much the direct tests leave unresolved](interval.png)

## 1. Set-up and a one-change rule

Use the [single-insertion notation and interpolation proof](../single-phase/README.md). Pad to N contacts on isolated sharp blanks. Fix a refined record with reports r, indexed chronologically from 1 to N. Let $V_t$ be its unnormalized visible miss vector with phase bit $t_i$ on occupation $h_i$ at each contact. It includes the complete free suffix with flags. A phase depending on the report is evaluated separately on each record. Norm squares below sum over records and average over independent classical coins.

Let a and b each be functions from the sector bit to one bit. Fix also a bit c. For every j form a word with entries $a(r_i)$ before j, $b(r_i)$ after j and c at j. For each fixed a,b,c the sum over j of these V norm squares is at most $N^2\epsilon$, where $\epsilon$ bounds miss probability on the finite test family described below. This includes the singleton result.

To see this, take the real rotation at angle $\theta$ with its sine multiplied by $(-1)^{(c\oplus b(r))h}$, followed by the diagonal with entries $(-1)^{a(r)h}$ and $z(-1)^{b(r)h}$. Start memory at zero and differentiate the output memory-one vector at zero. The term at j has the specified phase and factor $z^{N-j+1}$. Nth roots z separate the positions. Trigonometric interpolation gives derivative norm at most $N\sqrt\epsilon$ before Fourier averaging. This argument runs simultaneously on all refined records because no device depends on the record.

## 2. Interval identity

For $i<j$ give the pair its signature

$$\sigma(i,j)=(r_i,r_j,k_0,k_1),\qquad k_s=|\{m:i\le m<j,\ r_m=s\}|.$$

Fix a,b as above and two independent endpoint bits c,d. Form $t(i,j)$ by using a outside the closed interval, b in its strict interior and c,d at its two endpoints. Then

$$\boxed{\sum_\sigma\left\|\sum_{i<j:\,\sigma(i,j)=\sigma} V_{t(i,j)}\right\|^2\le N^4\epsilon.}$$

The signature grouping is inside each record. In particular every such sum is zero for an exact protocol. Multiplicity matters if a phase word occurs twice. For a singleton signature the corresponding phase is certified individually.

### Physical implementation of the test

Write

$$R(q,x)=\begin{pmatrix}\cos x&-\bar q\sin x\\q\sin x&\cos x\end{pmatrix},\qquad |q|=1.$$

At all contacts use the same four unitary matrices

$$M_{r,h}=\operatorname{diag}((-1)^{a(r)h},z_r(-1)^{b(r)h})\,
 R(g_r(-1)^{(d\oplus a(r))h},\phi)\,
 R(l_r(-1)^{(c\oplus b(r))h},\theta).$$

Here $z_0,z_1$ vary independently over Nth roots, and $l_0,l_1,g_0,g_1$ over cube roots. Differentiate the final memory-zero miss vector once in each angle at zero. If the first transition at i uses the theta rotation and the return at j uses phi, the scalar multiplying the phase vector is

$$-l_{r_i}\bar g_{r_j} z_0^{k_0}z_1^{k_1}.$$

Indeed the memory occupies state one at the diagonals from i through $j-1$. The endpoint toggles cancel the diagonal signs there and at j to give c and d. If phi occurs first, the l and g exponents reverse signs. The cube roots distinguish these orders. Two transitions at the same slot have both k counts zero, whereas $1\le k_0+k_1<N$ for a genuine interval. Thus the retained Fourier coefficients are exactly the claimed sums up to sign.

Use the $2N$ angle nodes $(2m+1)\pi/(2N)$ for each angle. Each trigonometric degree is at most N even after including the other rotation. The [Riesz weights](../single-phase/README.md) have absolute sum N. Their tensor product bounds the mixed derivative norm by $N^2\sqrt\epsilon$. Parseval on the six independent roots proves the inequality. The finite test set contains at most $32N(2N)+64\cdot81N^2(2N)^2$ tuples, counting repetitions. The experiment is a mathematical test on stationary devices, with no private inverse, visible clock or position-dependent matrix. Actual sampling precision is a separate cost.

## 3. An obstruction at every ray count

Use the [paired simulation](../phase-deadline/README.md#3-a-paired-simulation-with-a-uniform-affine-posterior) and its cut immediately after the last raw projection and phase. The sampled affine set A gives a uniform mixture on $L=2^d$ orthogonal rays, with repetitions identified. The enlarged live set D from admitting both phases even at forced contacts is affine. Its tableau signs are affine in the phase word. For any $x\in D$ and $a_0\in A$, the translate $A+x+a_0$ lies in D and gives the same number of rays. A fixed Pauli sends every ray of A to its corresponding translated ray, since the difference of signs on a full independent generating set is constant. Such a Pauli exists by nondegeneracy of the binary symplectic form. A Majorana monomial changes signs of matching edges and preserves pairing. Thus every translated mixture is paired.

For a fixed cut first mark phases outside D, the one-change words and the isolated interval words. An interval sum with precisely one unmarked term certifies that term as well. A marked live phase certifies its whole ray. Iterate to stability. Exactness requires **at most half the rays marked in every translate**. Otherwise a free suffix would deliver the cat on a strict majority of a paired mixture. This also justifies a more general pruning operation. Given a superset of D, a translate of A with a strict majority certified can be deleted from the superset, since if any point were alive the whole translate would be alive. The same reasoning works at an earlier cut if the certificates guarantee success under every remaining simulated extension.

There is a direct robust version. Run the identity device and let H count distinct sampled rays represented by one-change words or by singleton signatures before any iteration. Let p be the unnormalized identity probability at the cut. All sampled kets at that cut have this same squared norm. The selected H rays must contribute at least $p\max(0,H-L/2)$ in total miss since the L rays contribute at least $pL/2$. Select one representative per counted ray. Summing the two physical tests over 32 and 64 choices gives

$$\mathbb E_{\mathrm{identity}}\big[(H-L/2)_+\big]\le(32N^2+64N^4)\epsilon.$$

In particular a positive probability of a strict majority gives a worst-device error floor by dividing that probability by $2(32N^2+64N^4)$. This count is valid for all d. The older constant is sharper under its narrower singleton assumptions. No estimate for iterative propagation is used here.

## 4. A genuine distinction

At four contacts with report 0011 the pairs (1,3) and (2,4) have different signatures. The pattern 1010 is certified directly, although it is outside the one-change list. For 0000 the same two endpoints with zero background and toggles one give only

$$V_{1010}+V_{0101}=0.$$

Replacing this sum by two separate zeros would require another argument. [E](E.obl) and [U](U.obl) check on all 16 fine histories how the two characters differ and reject a single-character replacement. The script retains repeated terms.

For example a legitimate simulated record opens two Bell-pair blocks at positions 1 and 3. Use a fixed zero-sector Bell visit at 2 and a fixed one-sector Bell visit at 4, selecting positive Bell readings. Compare the two block signs by the [retained comparison](../triangle-decoder/README.md), retaining equality before 4. On reports 0011 the sampled words are 0000 and 1010. The second has no singleton representative. The interval test certifies both and excludes success. This local test also applies when a controller has previously exceeded four rays, provided its actual terminal labels satisfy the same coverage condition.

[interval.py](interval.py) computes all normalized reports through eleven contacts on the full cube without using ray coincidences. The graph shows the mean fraction left unmarked and the range over reports. At six, 16 of 32 normalized reports have empty residual. At seven none do. The line after closure gives a sufficient test, so a nonempty residual is inconclusive. It is not a construction. Direct enumeration uses polynomially many interval terms per report plus the exponential phase cube. A sparse implementation may instead operate on the listed terms and known affine constraints. The unrestricted deadline remains 12–34.
