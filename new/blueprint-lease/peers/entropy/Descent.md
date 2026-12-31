# The conserved comparison and the obstruction to a linear public record

[Complete orbits and records](descent.json) · [Proof checker](descent.py) · [Results](descent.log) · [Blueprint 19](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a2354b7bb/new/blueprint-transport) · [Joint frontier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2bbb6a3ee/new/joint-acquisition-frontier/Transport-Entropy.md)

## 1. The sign is intrinsic to the installed calibration

In the given rank-six dot chart, put $N=D+I$. There is one chain
$$
       1\ \longmapsto\ 33\ \longmapsto\ 8\ \longmapsto\ 60\
       \longmapsto\ 3\ \longmapsto\ 51\ \longmapsto\ 0
$$
under $N$. The six nonzero vectors are independent. In a relation apply the highest remaining power of $N$ to isolate the earliest nonzero coefficient. Thus $N$ is a single nilpotent block. Since $D$ is symmetric, the only nonzero invariant linear comparison is mask 51. In fact
$$
                 N^5x=51(51\cdot x),\qquad \Delta u=51 .
$$
[Conserved.lean](lean/Conserved.lean) checks the installed chain identity, closure obstruction and lifted conservation. The first identity follows from symmetry and rank one over the binary field, the second by the displayed columns. This singles out exactly the measured four-slide comparison on our wiring. It singles out neither that wiring nor the probabilities. On an unmarked phase bank it cannot even assign six samples.

Here is a stronger physical statement. For **any** minimal direct-sum graph extension $A$, the full vector $(51,0)$ is fixed. Indeed $D(51)=51$ in column notation and $51\in\ker F$. Also $B(51)=51$. By symplecticity its pairing with an arbitrary full input is conserved. Consequently the lab reader with mask 51 gives the same value **even on arbitrary auxiliary inputs and unrefreshed iterations**, whereas the full base vector generally fails to follow $D^2$ on a second application. This argument holds whenever a conserved direction has zero auxiliary image. With extra unused space zero image of that particular vector must be checked.

More explicitly write the upper-right block of $A$ as $H$. If $He=0$, then $A(0,e)=(0,e')$ is orthogonal to the initialized graph. Surjectivity of $F$ implies $e'=0$ and hence $e=0$. Therefore the base after two applications is $D^2x+HFx$, equal to $D^2x$ exactly for the four inputs with $Fx=0$. On this packet 484 phases disagree. The clean inverse is a different action. These tests hold for the pinned 13-turn word, both published seven-turn words and the five-turn graph extension. The latter differs from the full map on 768 of 1,024 states. The signed conservation is stronger than an agreement confined to blank starts and weaker than equality of the full histories.

## 2. What the reusable quotient can hide

Now require a record $f$ on the base alone to update itself under the **projected calibration**, $f(Dx)=\pi(f(x))$. This tests downstream reuse of $Dx$ as fresh ingress. It is not an instruction to iterate an unrefreshed lift, undo it or advance the phase. The count distribution stays on the original starts, even though $D$ does not preserve it. Since $D$ is bijective on the attained set, $\pi$ permutes the labels.

A linear record with mask space $W$ descends exactly when $D^tW=W$. Every nonzero such $W$ contains 51 by following its last nonzero difference. More generally any single held nonzero parity repeatedly evaluated on $D^j x$ determines the sign after at most six visits, by expanding the last nonzero power of $N$. The bound is sharp for mask 1 by the independent chain. The sign is conserved and the full counted maximum is impossible with a nonconstant **linear** descending public record. This phenomenon occurs for any single unipotent block with the final dual direction as target, independently of weights with full support. The [algorithm's row 98](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a40d4c11/algorithm-20261223/ALGORITHM.md) tests descent for one transvection. Here the whole calibrated boundary map is the requested update.

Partial disclosure can be earlier. Starting from the 240 fair planes, none keeps fairness after also retaining its reading of $Dx$. Otherwise the enlarged span would stay two-dimensional by the endpoint theorem and would be invariant, impossible. Of the 47 safe lines, 30 stay fair for two visits and none for three. A failure of fairness can precede full determination. The [distribution of first determining visits](descent.log) distinguishes these thresholds.

## 3. Sharp nonlinear exception

The actual masses admit exactly **18** descending deterministic partitions preserving the four-slide maximum, counted without label names. There is one constant partition, ten with two labels and seven with three. Six of the latter interchange two public labels on each step. The minimum worst hidden input count is **25** and the minimum worst phase count is **194**, attained together by the tenth entry of [the list](descent.json) in one-based order. Its output update is $0\mapsto0$, $1\leftrightarrow2$. The public transcript of repeated projected calibrations adds no information once its first label is known. These 194 states concern recovery of the original phase given that label at the original cut, with no fresh phase tap.

Here is an exhaustive proof. $D$ has order eight. The twelve input cycles in least-representative order have signed masses
$$
 (14,-55,5,40,-63,28,32,-61,86,42,-77,9).
$$
Each public cycle pulls back to a union of these cycles with signed total zero. Of the 4,095 nonempty subsets, 21 qualify. A public period $b$ must divide every constituent period. On each constituent, labels must walk through the public cycle in order, so the only parameter is an initial offset modulo $b$. Normalize the first to zero. Keep exactly those offsets with signed sum zero **in every label**. This yields 21 possible fixed cells, six possible two-cycles and no longer cycle. Recursively choose the cycle containing the least unused input orbit and remove its constituents. This enumerates each partition once. Direct tests of every resulting action and every cell verify the counts and minima. [Colour.obl](Colour.obl) executes this partition on the installed six-bit inputs. The [compiler](colour.py) converts its two output columns to square-free polynomials in the available chart bits by binary subset inversion. It applies the identical polynomials to the projected output of the full thirteen turns and proves the two output bits exchange. The [checked readouts](colour-check.log) give positive and negative counts $(63,63),(96,96),(97,97)$. Thus the sign stays fair under every further label update even though the last two label masses exchange. Stationarity is stronger. The finite audit uses 64 parallel cases, 832 literal turns and 246 written products across the two vectorized evaluations. Loading the installed word, obtaining the six taps, retaining history and executing the next physical step are additional work.

## 4. Audit of the advancing proofs

The joint frontier gives the uniform-input formula for a public linear record with kernel $K$. Let $h'=\dim F(K)$. Under full support there are $2^{h'}$ possible tags on each cell and $2^{4-h'}-1$ forced nonzero tag characters. These labels span $4-h'$ independent questions. The actual gap from that formula is measurable. For conditional probabilities $p_e$ on that affine set, averaging **all sixteen** characters,
$$
 \overline{\mathcal D}=1-2^{-h'}-\sum_e(p_e-2^{-h'})^2,\qquad
 H(FX\mid\text{cell})=h'-D_{\rm KL}(p\Vert{\rm unif}).
$$
The first is Parseval and the second follows by expansion in bits. Remove the trivial character by multiplying the first average by $16/15$. Actual mean conditional sign entropy for the same probe list uses $g(m)$ instead of $1-m^2$. It reaches the unforced fraction exactly when all unforced signs are fair, equivalent by inversion to the same uniform conditional tag law. Thus the two uniform upper bounds have precisely the same equality hypotheses. Our induced counts give this equality on all cells of only **10 of the 2,825** linear records. Five determine the tag and five leave exactly one uniform tag bit. None leaves two or more uniformly hidden. The geometric maximum for the single conserved question can still hold. The simultaneous requirement is strictly stronger.

[Blueprint 19's machine](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2354b7bb/new/blueprint-transport/machine.py) also supplies an important interface counterexample. Its serial path extracts the base of the first signal by three turns and XOR per auxiliary plane, reverses the intact lift, and uses the projected signal against the second. For a hyperbolic pair $a,b$, the sum of turns with actors $a,b,a+b$ removes precisely the two pair coordinates by expansion. Thus **four** extra coordinates can preserve all original middle hits if a separate projected copy and this serial processing are allowed. The six and eight lower bounds in Appendix A require both operands of the actual comparison to be individually isometric whole-chart inputs. The serial path replaces that premise. The simultaneous common path can instead correct with the original turn $T_XY$ because the lifted pairing equals $B(X,Y)$. The native appendix uses the earlier rack's explicit pairing correction. Its 126-turn scalar count and Blueprint 19's 127-turn paper variant refer to distinct bodies. Neither count is a universal lower bound.

Finally [Origin 57](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b17d33106/new/relational-origin/REPORT-57.md) uses the actual before/after versions 7 and 39. Replaying its nested resident displacements gives paired sums $(59,58)$ versus $(59,48)$ at six and $(118,100)$ versus $(118,109)$ at eight. The final comparison distinguishes E and U in both. Our unit experiment never does by corrected scalar alone. Contact continuity and an informative choice of operands are separate requirements.
