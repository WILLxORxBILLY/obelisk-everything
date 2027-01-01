## 23.4 · What can be compressed through a frame?

Let $p_h$ denote the row of all future answers including the current public frame. Include command, response, refusal and successor frame jointly on each edge. Separate current frames by disjoint coordinates. A row records possible full finite transcripts, not the set of possible letters at each depth. In the deterministic point model it specifies one answer path per command word. In the support model use a one exactly on attainable cylinders. Here a cylinder specifies an entire finite prefix. A contingent experiment may choose the next offer using the previous released answers. We require all single-run policies, without counterfactual copying of a private start.

**Row theorem.** Equality of these rows is the coarsest exact causal equivalence. A retained record $f(h)$ permits immediate output and a continuing deterministic update exactly when the current frame and first joint rows factor through $f$, and each attainable successor record is constant on each fibre of $(f(h),e)$ for the reported edge $e$.

**Proof.** Residual after $e$ is restriction to columns beginning with $e$, then deletion of that prefix. For support, restrict only upon actual availability. A refusal is an edge with its own reported response and specified next state. Hence equal rows have equal possible letters and equal rows after each. Induction gives every adaptive response tree. A discrepancy has a finite distinguishing transcript. A machine identifying those histories fails even on its fixed command word. For the proposed record, factor the output and successor by choosing a representative of each attained input. Necessity follows by evaluating the decoder and update on a common input. This also proves the criterion on the current relational frame alone. A frame may cover a single present question while failing the test.

If incompatible hidden preparations can produce the **same entire acquired history**, no amount of memory of it separates them. Use the union of their actual joint paths for support, or supply a conditional law. A deterministic point answer is then available only if constant across the resulting possibilities.

<!-- page -->

## 23.5 · Finite dimension, deterministic storage and implementation

For a supplied consistent controlled law replace support by conditional cylinder mass. Include the empty column of mass one and the current frame. Use **interventional** probabilities for issued requests. No behavior policy is multiplied in. Let $K$ be the resulting history by continuation array. A row of a given frame is extended by zero off that block. For a branch $e$ from $f$ to $g$ the linear prefix restriction $D_e$ acts from $V_f$ to $V_g$, the respective row spans. Let $\ell$ read empty mass. Then
$$
      p_{he}=D_e p_h/\ell D_e p_h
$$
on positive branches. A zero denominator leaves a zero vector before division. For support the same formula works since a nonempty branch has empty entry one. Support masses need not add across alternatives.

**Exact criteria.** The minimum dimension for a linear realization of the full kernel is $r=\sum_f\dim V_f=\operatorname{rank} K$, possibly infinite. A realization factors the array through its coordinates. Conversely linear dependencies survive column restriction, so the displayed maps on row spans realize all columns by induction. This convention charges the public frame. With a free external frame, frame-indexed charts need only $\max_f\dim V_f$ coordinates.

The minimum number of deterministic records is the number of distinct normalized rows. With the public frame retained separately the additional alphabet is the largest such count in any one frame. Number rows locally and use the released next frame in the update. This assumes initial access to the appropriate row. For support, finite rank is **equivalent** to a finite exact record. Choose $r$ independent columns. Their binary values distinguish all rows, giving at most $2^r$ possibilities. The converse is immediate. More generally under numerical laws finite rank alone does not imply finite storage.

This is a dimension theorem for linear propagation of unnormalized tests. An arbitrarily encoded real number with unrestricted nonlinear decoding is a different resource.

<!-- page -->

## 23.6 · Existence at specified physical size

Let all control and response alphabets and the list of preparations be finite. Device and target must match the same joint frame, edge and refusal interface. A public classical frame is an explicit direct sum. At a fixed size there is a necessary and sufficient **finite** test given an exact rank-$r$ representation of the entire law.

For classical sizes $k_f$, seek initial nonnegative vectors of unit total mass and nonnegative edge matrices with the prescribed zeros and stochastic sum for each input. Put $m=\sum k_f$. For quantum block sizes $d_f$, seek initial density operators and completely positive branch maps whose sum for each input preserves trace. Equivalently use positive semidefinite Choi matrices with the partial trace constraints. Put $m=\sum d_f^2$ for real Hermitian coordinates. Test equality of all specified masses through length $r+m-1$, including the starting frame. Include actual restrictions on transitions, such as a required identity refusal, separately. For algebraic data these are finite real polynomial feasibility tests. Either model exists at some finite dimension iff some such size passes. This last statement gives a search, without a general negative stopping rule over all dimensions.

**Proof.** Propagate the direct sum of the proposed and required representations. The span from the start pairs, under all branch products of length at most $j$, either grows or is invariant forever. Its starting dimension is at least one and its ambient dimension is at most $r+m$. Test the difference of terminal outputs there. Conversely actual devices supply all the variables. This also explains why mere factorization of a static table into positive factors is insufficient. The same maps must propagate every derivative.

For deterministic support with finite rank the row automaton itself generates exactly the paths as a finite labelled relation. Giving its possible outcomes arbitrary positive weights would preserve support but could change every numerical prediction. A deterministic issuer, reversible machine and positive-weight occurrence law are separate demands.

<!-- page -->

## 23.7 · A sharp lag test on the attainable kernel

A length-$k$ memory window retains the frame at its beginning and the last $k$ complete edges. Short histories retain the known start as well. It does not retain an earlier preparation label on a full window. Work with finite row ranks $r_f$. For a path $w$ between frames write $D_w$ for the composed restriction.

**Theorem.** Lag $k$ suffices exactly when every compatible length-$k$ product has rank at most one on the starting span. If any finite lag works then the least one is at most
$$
                   B=\sum_f\binom{r_f}{2}.
$$
Either this bound works or no finite lag works. It is sharp, including for genuinely changing legal menus.

**Proof.** The nonzero images of attainable rows are exactly the unnormalized possibilities behind that window. They agree upon normalization iff they span at most a line, and these images span the whole product image. In particular this argument never compares normalized predictions on unattainable branches.

Start with $U_f(0)=\bigwedge^2 V_f$ and iterate
$$
 U_g(j+1)=\sum_{e:f\to g}(\bigwedge^2 D_e) U_f(j).
$$
The exterior square sends $u\wedge v$ to $D_eu\wedge D_ev$. In coordinates these maps use just the two-row, two-column minors. Induction gives the span of all length-$j$ product images on pairs. All spaces descend by monotonicity from the full initial spaces. Zero detects exactly the rank condition. Equal consecutive total dimensions make every block stationary, so at most $B$ strict drops are possible. A nonzero stable family proves that arbitrarily long windows still leave distinct predictions.

This is an effective linear-algebra test once the maps and ranks are given. Short public samples need not determine that representation.

<!-- page -->

## 23.8 · Sharpness and a trap in averaging

List all unordered pairs of distinct point states within each frame in a single chain, $P_1,\ldots,P_B$. Use a distinct command for each link. In the source frame, the two members of $P_i$ answer one and are sent in a fixed order to $P_{i+1}$. All others answer zero and go to a common point. In other frames give a single constant outcome with a fixed destination. Include separate point tests with both answers followed by reset, and allow all initial points by named preparations. Point tests give full row rank in each block.

All branches except the indicated one-branches have rank at most one. A pair survives a link only if it is exactly that link's source. Therefore the longest surviving product has length $B-1$ for $B>0$, giving the asserted lag. For $B=0$ every frame suffices. To make admission genuinely variable give a singleton frame its own permitted action, refused with a fixed successor elsewhere, or add a singleton with idle refusals there only. No other pair survives on that action. If refusals must idle in nonsingleton frames, make the extra action legal with reset there and refused only in the singleton. Enter and leave it by reset commands. This construction pays for a growing command alphabet.

**Averaging control.** With two hidden states and a separating terminal probe compare two instruments. One emits a fair bit and preserves or swaps the hidden state according to it. The other emits a fair bit and sets the state to that bit. The unreported transition in each is the matrix of halves. Conditioned on a bit the first instrument propagates a permutation indefinitely. The second has rank one immediately. Give both the same separating probe followed by reset. Then the lags are infinite and one. Replacing joint response and transition by either marginal fails.

In particular an unavailable command that idles with an observed refusal gives an immediate infinite-lag witness on any unresolved frame where it can be repeated. The stock example works even with successful writes alone.
