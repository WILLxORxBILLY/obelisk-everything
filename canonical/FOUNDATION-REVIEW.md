# Historical foundation checks

The algorithm starts with an ordered case bank, its attained observations and a required answer. Keep the supplied bank, action menu and cost model explicit. Selecting probes, retaining answers under continuation and performing a physical action require different evidence. [Algorithm walkthrough at 1475e4a1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/ALGORITHM.md) · [Language reconciliation at 9aeabd2d](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9aeabd2d4c4781660b46754b95873f3574130d9a/obl-20261223/OBL.md)

## Dictionary and execution

All 32 token spellings and their order match across the Markdown dictionary, the Lean token map and the pinned Rust command output. The three positive intrinsic product annotations apply to change, branch and compose. The list concerns declared operation cost. Uniform running time requires a separate analysis. The complete edition's finite-1 contract starts with one explicit aligned nonempty bank. Historical results using other forms of the 32 words require their own scope checks. [Markdown dictionary](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) · [Lean token map](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean)

| Read or judgment | Pinned interpreter result |
|---|---|
| [Force and joint records](registry/THEOREMS.md#y02) | The first row has tuple (1,1) and receives code 0. Packing numbers tuples by first appearance. The absent label 9 refutes the three-argument determination request and satisfies the four-argument request for infeasibility. On a populated mixed fibre the least false and true rows are 0 and 2. |
| [Frozen repair](registry/THEOREMS.md#y03) | The first collision is (0,2), while the maximum number of targets behind one record is three. The record plus a fixed-width supplement uses three bits. A joint code for the six attained record-answer pairs also uses three bits. On a bank with four attained pairs split into fibres of sizes three and one, frozen encoding uses three bits and joint encoding uses two. |
| [Branch arguments](registry/THEOREMS.md#y04) | The expression agrees with Boolean selection on total arguments. A call with selector zero still evaluates an out-of-bounds read in the unselected arm. |
| [Junction witness](registry/THEOREMS.md#y05) | Lines A→B and B→A have the same traceless matrix. Their commutator is zero, so the runtime returns a positive junction flag for a line C→D disjoint from both. Changing the second input to B→C gives square 64 on the same test line. |
| [Composition as an action](registry/THEOREMS.md#y06) | With A=(1,0), D=(2,0) and B=(0,1), judging A→B→D reports a Borel collapse. Reusing its curried right composition reports an enabled successor absent from the case domain. The action realization uses endpoint IDs. The direct judgment also checks their coordinate bracket. |
| [Finite test extent](registry/THEOREMS.md#y07) | Passing the supplied test strings in decide gives a finite receipt. Appending a wrong label fails at its index. In the six-argument perp_inf fixture a one-pair list with cutoff one passes vacuously, while adding a disagreeing pair at index one fails. Uniform decision and eventual blindness require separate all-input arguments. |
| [Signed continuation](registry/THEOREMS.md#y08) | The words X,iX,-X,-iX have high phase bits 0,0,1,1. Right multiplication by iI changes the bits to 0,1,1,0. Both bits determine all four phases. Reuse of the original bit alone fails. The two bits give four states and a reversible quotient. |

For traceless matrices C,N, the identity is \(\mathrm{sq}([C,N])=\mathrm{tr}(CN)^2-4\,\mathrm{sq}(C)\mathrm{sq}(N)\). For lines with one shared direction and linearly independent outer directions, the inner commutator N is a nonzero nilpotent. Reversing a line yields N=0. Inferring incidence from the scalar equation in that case is invalid. [Witness formula and assumptions](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/UnifiedDots.lean#L92) · [Runtime](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs)

A frozen repair label needs as many values as there are distinct answers in the largest attained record fibre. Reusing labels across fibres attains the bound. Jointly re-encoding the record and answer instead requires as many codes as attained pairs. With a fixed menu, the chosen columns must separate each colliding pair. That optimization can be infeasible even when the unrestricted alphabet bound is finite. For a future profile, include every admitted continuation and its refusal events. [Historical algorithm §1.4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/ALGORITHM.md#14-the-minimum-repair)

## Entropy and the signed return

### Anonymous classes change the finite maximum

For N labelled positions, prescribe a multiset of positive class sizes \(n_j\) with multiplicities \(m_s\) for each size s. The same/different table distinguishes exactly

\[
M=\frac{N!}{\prod_j n_j!\prod_s m_s!}
\]

records. Prescribe an ordered list of sizes and count the assignments with named classes. Each table is obtained \(\prod_s m_s!\) times, by permuting names of equal-sized classes. Arbitrary fixed-length binary codewords cost \(\lceil\log_2 M\rceil\) bits.

At even \(N=2m\) with \(m>1\), the most tables over binary sizes occur at \(m-1,m+1\). Exact balance has \(\binom{2m}m/2\) tables. The adjacent cut has \(\binom{2m}m\,m/(m+1)\). Farther unbalanced choices have smaller coefficients. For \(N=10\), the two counts are 126 and 210, costing seven and eight bits respectively. Equal mass still maximizes the limiting Shannon rate. The name-erasure divisor affects the finite objective. [Historical binary count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/Obelisk-Reverse-Entropy/minimum-recovery/entropy/Counting.md)

### Exact entropy interval at fixed signed moments

Declare a measure, a binary sign \(Y\), and a retained record \(R\). On each attained fibre let \(m=E[Y\mid R]\). Set \(d=E[m]\), \(u=|d|\), \(c=E[m^2]\), and \(g(x)=h_2((1+x)/2)\). Allow arbitrary finite mixtures of biases with \(d^2\le c\le1\). The sharp conditional entropy bounds are

\[
\begin{aligned}
H_{\max}&=g(\sqrt c),\\
H_{\min}&=
\begin{cases}
1-c,&u\le c,\\
\displaystyle\frac{1-u}{1-a}g(a),\quad a=\frac{u-c}{1-u},&c<u .
\end{cases}
\end{aligned}
\]

For the upper bound, \(z\mapsto g(\sqrt z)\) is strictly concave in \((0,1)\). Its derivative \(-\operatorname{artanh}(\sqrt z)/(2\sqrt z\ln 2)\) is strictly decreasing. The maximum occurs at biases \(\pm\sqrt c\) with weights adjusted to the signed mean. At \(c=0\) there is just zero bias. The chord between \(z=0\) and \(z=1\) gives \(g(m)\ge1-m^2\). The three biases \(-1,0,1\) have weights \((c-d)/2,\ 1-c,\ (c+d)/2\), feasible exactly when \(u\le c\).

For the remaining case reflect the sign if needed so the mean is \(u\). Let \(Q\) be the quadratic matching \(g(a)\), \(g'(a)\) and \(g(1)=0\). On the nonnegative interval the Hermite remainder has the sign of \(g'''(\xi)(x-a)^2(x-1)\). This is nonnegative because \(g'''(\xi)=-2\xi/[(1-\xi^2)^2\ln 2]\), with endpoints obtained by continuity. The linear coefficient of \(Q\) is nonnegative:

\[
(\ln 2)Q'(0)=\tfrac12\ln\frac{1-a}{1+a}
-\frac{2a}{(1-a)^2}\ln\frac{1+a}{2}\ge0.
\]

Apply \(\ln(1+z)\le z\) with \(z=2a/(1-a)\) and \(-\ln(1-z)\ge z\) with \(z=(1-a)/2\). Then \(Q(-x)\le Q(x)\) for \(x\ge0\), so \(Q\) minorizes \(g\) throughout. Its expectation depends only on the moments. The two biases at \(a,1\) with weights \((1-u)/(1-a)\) and \(1-(1-u)/(1-a)\) attain the bound.

In the binary signed \(L^2\) model, \(P\) conditions on \(R\) and \(T\) multiplies by \(Y\). On the normalized record-fibre indicators \(PTP\) has diagonal \(m_i\). The return defect \(P-(PTP)^2\) has eigenvalues \(1-m_i^2\) on the record space. Their probability-weighted sum is \(1-c\). In the historical chart \(U=c-d^2\) and \(V=1-c\). Equality \(U=V\) fixes these moments and still leaves an entropy interval. At \(d=0,\ c=1/2\), it is \([1/2,h_2((1+1/\sqrt2)/2)]\). Attaining the upper value requires constant absolute fibre bias. Unrestricted conditional entropy reaches one at \(c=0\). [Signed return and cylinder evidence](ORIGINS.md#how-the-geometric-reading-works) · [F09](registry/THEOREMS.md#f09) · [G01](registry/THEOREMS.md#g01)

### Channel scores require a declared law

In the matched-cylinder reconstruction let \(T\) be the full-column-rank channel, \(\pi\) the positive stationary input law, \(D=\operatorname{diag}(T\pi)>0\), \(H=\operatorname{diag}(1/\pi)\), and \(K\) the projection to differences of the two orders. For a linear estimator with \(AT=K\), the least-covariance lift is \(A=K(T^\mathsf{T}D^{-1}T)^{-1}T^\mathsf{T}D^{-1}\). Any correction \(E\) with \(ET=0\) gives \(ADE^\mathsf{T}=0\). Its covariance increment is \(EDE^\mathsf{T}\), positive semidefinite and zero only for \(E=0\). For a score on independent output pairs, \(W=A^\mathsf{T}HA\) is orthogonal in the weighted score space to every \(Z\) with \(T^\mathsf{T}ZT=0\). Expanding the squared norm gives the exact excess \(\sum_{i,j}D_{ii}D_{jj}Z_{ij}^2\).

The same study reports that replacing the original squared loss by the stationary posterior log objective reverses 8,568 of 19,306 rule comparisons and ties 1,451. It reports 26 posterior classes and 18 old types. Both fresh codes use five bits. The frozen old code has a nine-answer fibre requiring four added bits. These finite source counts use the supplied channel and pairing tables. [Matched-cylinder study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/Result.md)

### Replaying the archived encoders

Renewed computes five columns on 32 input rows and attains exactly 26 distinct codes. Pair26 returns 351 ranks for 676 ordered inputs. The rank is symmetric and distinct on every unordered pair, including the diagonal. The twelve Admit banks cover every rank and ticket index in the 351 by 351 grid. Their returned bits agree with the integer condition ticket ≤ rank on all 123,201 rows. The archived files contain definitions and empty judgment lists. This replay decodes and compares the returned columns directly. It verifies the deterministic comparators using supplied ticket bands. The probability assignment to each band and the channel calibration have separate premises. [Historical trial and pairing setup](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/Result.md#checks)

## L2 and L3 in two scopes

The earlier StateLaw evaluates an ordered window with a fixed operative axiom and externally supplied commitment L2. When that commitment is positive and both gap endpoints exist, \(L3=n(g_{\rm start}-g_{\rm stop})\) for a strictly increasing normalization with \(n(0)=0\). Reversing endpoint order reverses the sign whenever the gaps differ. Equal endpoints force zero net change and leave every interior excursion compatible with that reading. The four well-formed verdict categories are absent, inoperative, unsigned and numeric. The unchanged proof body checks separation of the four categories and the sign theorem for readable L3 under Lean 4.36.0 with four scoped imports. [Historical StateLaw](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-theory/theory/proofs/lean/Obelisk/StateLaw.lean)

In the v3 canon a declared positive rating \(Q_\star\) and unnormalized positive semidefinite matrix \(R\) give \(L2=\min(\operatorname{Tr}R,Q_\star)/Q_\star\). Valid rest has L2=0 and no L3. Operativity failure has neither reading. At positive excitation use \(\rho=R/\operatorname{Tr}R\) and the running generator's spectral pinching \(E_H\). The headline \(D\) is the product of L2, the declared spatial connectivity \(\kappa\) and \(e^{-S(\rho)}-e^{-S(E_H\rho)}\). [v3 measurement canon](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v3/canon/measurement.md#3-l1-l2-l3-the-primary-pair-and-headline-dynamism-d) · [C13](registry/THEOREMS.md#c13)

- **Generator extremes at fixed state.** Over all Hermitian generators on a complex carrier of dimension \(n\), the attainable minimum is zero and the maximum is \(L2\,\kappa(e^{-S(\rho)}-1/n)\) when \(L2,\kappa\) are held fixed. Choose one spectral basis commuting with \(\rho\) for the minimum. For the maximum choose nondegenerate \(H\) with eigenbasis obtained by a Fourier matrix from an eigenbasis of \(\rho\). The pinched state has uniform diagonal and entropy \(\ln n\). Even a known mixed \(\rho\) can leave the score undetermined. The optimization uses abstract generators.
- **Covariance collision.** In one coordinate use either the uniform law on \([-\sqrt3,\sqrt3]\), or the equal mixture of uniforms on the two intervals of half-width \(1/2\) centered at \(\pm\sqrt{11/12}\). Both have variance one. The first interval has Neumann Poincaré gap \(\pi^2/12\). The second support admits a function constant with opposite signs on its components, smoothed in the zero-density interval, with zero weighted energy. Taking independent uniform laws on \([-1,1]\) in two more coordinates keeps the same covariance matrix and preserves those first gaps by the product Poincaré formula. A common translation and dilation place both supports in a box in the region's interior and preserve \(\lambda_{\max}\mu_1\). Matching spatial covariance and quantum factors can therefore leave \(\kappa\) undetermined.

## Replay

Run the finite moment and coding checks with **python3 -I canonical/tools/foundation_review.py**. To repeat the 18 native judgments and two runtime error cases, add **--binary** followed by the pinned Fundamental executable. Add **--cylinder** to check the fourteen archived cylinder programs at their pinned Git objects. The archived engine uses the documented replacement interfaces. The entropy bounds and covariance example have written proofs above. The sweep checks exact moments and sampled logarithmic inequalities. [Replay setup](REPLAY.md) · [Fixture driver](tools/foundation_review.py)

### Replay StateLaw with scoped imports

Use Lean 4.36.0 with Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842 and the dependency library paths from the [proof replay environment](REPLAY.md). Extract the pinned StateLaw from the repository root and replace its wide Mathlib import with the following four imports. The proof body is unchanged.

~~~sh
review_work=$(mktemp -d)
git show 243185caaf5a09a96cb0eba3c5782907bdcf5c40:20261222-repo-obelisk-theory/theory/proofs/lean/Obelisk/StateLaw.lean > "$review_work/StateLaw.lean"
{
  printf '%s\n' 'import Mathlib.Data.Real.Basic' 'import Mathlib.Tactic.Linarith' 'import Mathlib.Tactic.Positivity' 'import Mathlib.Tactic.SplitIfs'
  tail -n +2 "$review_work/StateLaw.lean"
  printf '%s\n' '#print axioms Obelisk.WindowData.exactly_one' '#print axioms Obelisk.WindowData.L3_pos_iff' '#print axioms Obelisk.WindowData.L3_eq_zero_iff'
} > "$review_work/StateLawScoped.lean"
lean -j1 "$review_work/StateLawScoped.lean"
~~~

Lean reports propext, Classical.choice and Quot.sound for those three theorems. The reconstructed import environment differs from the historical 4.34.0 project. The historical Real.Basic import name still works in this configuration and emits a deprecation warning.
