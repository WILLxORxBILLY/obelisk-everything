# C76 after removing the endomorphism contraction

**With duality of the boundary wires alone, detection is impossible at every finite depth.** This includes the unlabelled free preparation, composition, duals, evaluation, coevaluation, repeated whole-circle vacuum readings and cyclic rotations. One simultaneous change of signs removes the twist from every such closed calculation. The old equal-action projector even has a matrix entry that is forbidden in each theory separately.

**If duality is also available on vacuum vector spaces, one split on four wires detects C76.** The construction uses the horizontal composition of two vacuum vectors and the transpose of the corresponding composition of covectors. Neither a simple-line sweep nor the old End(R) average enters it. The scalar is 6 for zero and 2 for C76. Any number of splits on at most three wires still collides. One split of width four and one final bit are optimal for this extension.

These answers differ because a cup for a wire R makes an R and its dual. It does not resolve the identity of the space of all maps from the vacuum to R². The latter resolution allows independent invariant projections on two parts of the same circle. This distinction matters even when both operations are called duality.

[Main Lean file](Duality.lean) · [Guarded interface](Probe.lean) · [Kernel log](duality.txt) · [Guard log](probe.txt) · [Exact calculation](verify.py) · [Numerical output](verify.txt) · [Replay](replay.sh)

## Model and scope

Keep the previous gauged two-site boundary, with H the quaternion graph, odd central crossing and a cyclic axis L. In the reduced chart write Q = Q₈, L = ⟨i⟩, and use parity bits x(i)=1, x(j)=0, y(i)=0, y(j)=1. Quaternion order in the files is 1,i,j,k,−1,−i,−j,−k. A superscript star means a dual wire. The bulk bit t is zero or C76. The selected boundary object is still supplied.

Free induction here has its previous meaning. Prepare the free two-site matrix R by inducing a seed row with one vector to each destination. At the slot p→q a forward wire has arrow index a with y(a)=p and offset e=p⊕q. Its dual keeps a,e and reverses the endpoints. All arrows and both offsets occur. No shift, axis generator, kernel character or product law is exposed for reading. A free wire is transported by

    a ↦ ga,      sign (−1)^[t e x(g) x(a)].

This is the twisted regular representation. See Cups.multiplier and regular_action, which use the guarded CosetTransport chart. The dual action is inverse transpose, the same signed permutation on the matched dual basis. We use the ordinary matrix evaluation and coevaluation, Kronecker pairing and its dual sum. There is no supplied isomorphism R ≅ R*, noncanonical pivot, arbitrary junction, selector, or endomorphism-algebra operation. Access to induction as a source of R does not grant every unit, counit or projector of an induction–restriction adjunction.

The proof uses paths in one closed boundary circle. A word of composable matrix entries along the circle has even total offset. The gate semantics are as follows.

* Ordinary identity and reassociation keep the path. Composition sums over intermediate paths. Tensor juxtaposition concatenates. A coevaluation inserts a word and its reversed dual. Evaluation deletes a matched pair. Taking mates reverses the dual words. These are the terms of Cups.Bare. The proof allows additional reflections and cyclic shifts, so orientation and planarity restrictions can only reduce this set.
* Whole-circle closure can average the action of Q on the current path. Each summand translates every wire by the same g. Cups.History allows any sequence of such terms, adjoints and bare operations. A group term is an internal expansion of the projector. No ability to choose g is required. Tensoring bare arrows in arbitrary contexts is included. Independent projections on subwords of one circle are treated separately below.
* Closing a history sums diagonal terms. A disconnected product of closed answers or any classical function of them stays blind. Linear combinations use common coefficients in both theories. The Lean matrix calculation uses integers, sufficient after clearing denominators. The equality of each path sign also holds before multiplying by any complex coefficient.

The Lean statements concern this explicit finite semantics. The interpretation of categorical diagrams by their matrix entries and the extension to complex linear combinations are written deductions. This is a calculation inside the boundary endomorphism category, beyond the object product of Lin–Wang–Zheng. No theorem about all operations of a fusion 2-category or microscopic hardware is claimed.

## Why every ordinary closed diagram collides

For each path w, keep the parity of occurrences of each exchange index, ignoring orientation. Equivalently define

    p_f(w) = XOR over wires (a,e) of e f(a)

for every Boolean f on Q. A matching dual pair contributes twice and cancels. Thus bare terms preserve the entire parity profile. Left translation by g instead contributes a sign exponent

    χ(g,w) = x(g) p_x(w).

The composition law for χ holds on paths of even total offset. The key issue is a stabilizer of a profile. When x(g)=1, g²=−1. Mark the exchange indices with x(a)=1 in the negative half of the chart. The mark XOR its translate by g² equals the contribution to χ. If g preserves the profile, both mark totals agree and the sign is positive. For x(g)=0 the sign is positive immediately.

Consequently, translations with the same profile endpoints always give the same sign. Choose a representative for each orbit of profiles and transport to it. This defines a bit η(w) for all paths at once. Cups.switch and all_paths prove, for any history u→v,

    total twist exponent = η(u) XOR η(v).

Every closed history therefore has exponent zero. At matrix level Cups.conjugate gives a common diagonal change of signs for open entries. Cups.collision proves equality of the entire reading functions. Cups.impossible applies Obelisk.recovery_iff_constant_on_fibres to exclude a decoder. This argument allows unbounded word lengths and any finite nesting depth. The basis choice is in the proof, with no need for an experimenter to choose it.

A second invariant counts **all** arrow indices modulo two. If all counts are even initially they stay even, since whole-circle translation only permutes the counts. In the two-copy vacuum slice a representative (1,1) cannot reach (1,−1), even allowing arbitrary translations at the ends. But the earlier equal-action projector has entry 2/4 there for either twist. See Cups.selection, missing, zero_entry and not_generated. This rules out synthesizing that projector even in one fixed theory.

## The first separating extension

Let A = R R and V(X) = Hom(1,X). Write C for the cup around an input pair, D for the cap on the middle two wires, and Z = V(A A*). On the circle the cup crosses the drawing seam without a braiding. Use horizontal composition

    m : V(A) ⊗ V(A*) → Z.

The extra capability is to treat this as a linear map of vacuum spaces and close its two inputs independently. With the site-normalized inner products the operation is the orthogonal projection onto the image of m. Equivalently take the transpose of the composition map on vacuum covectors using the nondegenerate vacuum pairings, then compose forward. In raw path coordinates with unnormalized columns M this projection is M M† / 32. The † here is the ordinary transpose in the signed real chart, or conjugate transpose in rephased coordinates.

The measured scalar is the trace of D P C with P the projection just described. By cyclicity it can also be read by tracing M† C D M / 32 over the two vacuum inputs. This version does not require a separate trace-pairing gate on End(R). Access to evaluations of whole vacuum spaces and composition as a linear map is precisely the stronger assumption. Cups and caps of R alone cannot do it.

![One fixed contribution showing the separating minus sign](wires.png)

### Direct four-wire calculation

Use an input b,c* and insert a,a* around it to give a,b,c*,a*. Transport the forward pair by g and the dual pair by h. They must agree on the seam site, so y(g)=y(h). Cap the inner two and require the original trace indices to return. This forces

    b=ga,   c=ha,   gb=hc,   hence g²=h².

Conversely these equations close the contribution. Its sign is

    (−1)^[t y(g) (x(g) XOR x(h))].

There are eight choices of a. Of 32 site-compatible (g,h) pairs, 24 close. Eight closing pairs have a minus sign for C76. For example a=1, g=j, h=k gives b=j, c=k and the inner pair −1,−1*. The whole-circle action excludes this term. Cups.live_split, negative_split and split_not_generated check the witness.

| Closure | Positive contributions | Negative contributions | Divisor | Trace |
|---|---:|---:|---:|---:|
| Shared, either theory | 64 | 0 | 8 | 8 |
| Independent, zero | 192 | 0 | 32 | 6 |
| Independent, C76 | 128 | 64 | 32 | 2 |

![Full two-transport signed matrices](returns.png)

### Derivation without a supplied projector

The component of a vacuum basis vector on (a,b) has relative index s=a⁻¹b. Its phase comes from transporting (1,s) by a. The dual pair uses the conjugate phase. Therefore a column (s,r) of M is supported on

    (a, as, (cr)*, c*)    with y(a)=y(c).

Each of the 64 columns has 32 unit entries. Its two relative indices can be read back uniquely from a row, so distinct columns have disjoint supports. Their squared norm fixes the divisor 32. They span the products of vacuum vectors by construction. For input (a,b,c*,a*) and output (b,d,d*,c*) the column labels are respectively (a⁻¹b,a⁻¹c) and (b⁻¹d,c⁻¹d). Equality forces d=b(a⁻¹b). The signed product of output and conjugate input entries is exactly the transport term above after substituting g=ba⁻¹ and h=ca⁻¹.

Cups.transport_slice, column_unique, size_group, forced_cap, gram_entry, change_variables, gram_result and gluing check the finite identities and both trace sums. The path-to-matrix explanation above identifies the normalization with the column norm. Cups.crosscheck compares the scalar to the old result only after deriving it. Equality of traces asserts no equality between the two operations.

### Sharp lower bound

A split here acts on the entire current circle divided into two separately closed subwords. Width counts every oriented wire on that circle at this operation. If the width is at most three, some part has length at most one. A closed one-wire word has zero offset. This part has empty exchange profile and cannot affect the sign. Translate the entire word by the other part's transport instead. The resulting parity profile and sign are unchanged. Cups.erase_split and short_split make this replacement, even allowing different transports without requiring site agreement for the lower bound.

Cups.Small allows arbitrarily many such small splits interleaved with unrestricted ordinary histories. Cups.limited_collision and minimum_split exclude all decoders there. Exactly one width-four split suffices, followed by the bit “trace below four”. The minimum is over this specified split operation, independent of the number of ordinary gates. There is no finite minimum within the strict wire-only language because the entire record collides.

## Reproducibility and limits

Run `bash replay.sh` from this folder. It verifies the frozen inputs, checks each Lean 4.36.0 file separately with `-j1 -DwarningAsError=true`, audits each theorem, replays 19 historical fixtures and five further controls, reruns the exact calculations and checks the interactive matrices. [Replay log](replay.log) · [Source hashes](sources.sha256) · [Manifest](SHA256SUMS). No build or library write is required. The PNGs are reproducible with `python3 -B figure.py` on macOS.

* [Duality.lean](Duality.lean) has 82 theorems. [Probe.lean](Probe.lean) has five including retained guarded controls. It uses the guarded bulk transport, classification for all rational decorations, continuation memory, and the unique inverse of each simple. The finite signed calculation uses the reduced quaternion chart. The allowed axiom sets are subsets of propext, Classical.choice and Quot.sound.
* [verify.py](verify.py) imports the frozen parent prism code. On 192 gauged cases and 24 central cases it constructs the unreduced vacuum entries and checks the four-wire sum. For each seed multiplier the difference from the reduced chart is d(a) + (−1)^y(a) d(g) − d(ga) modulo 4096. The d(a) terms give entry rephasings, and the signed site differences telescope around a closed word. [Chart witnesses](changes.json) record the cochains and counts. The 16-arrow central sector gives 12 versus 4. This is a separate finite check.
* [Parity data](orbits.json) and [output](verify.txt) give 128 even profiles in 21 orbits, 1,024 moves, 256 negative moves and zero inconsistent returns. The 16-arrow extension gives 32,768 profiles in 2,108 orbits, 524,288 moves and zero inconsistent returns. [Oriented rotations](rotations.json) include all 30 orientation strings through length four. The replay checks 559,232 path signs and 205,056 cup insertions. [Split matrices](split.json) come from the uneliminated five-index trace conditions.
* The [native finite receipt](checked.json) was resubmitted as [expected](expected.json) and checked. It handles the 60 oriented states and the one-bit repair derived from the split. [Local recovery](recovery.json) checks the same cost. These finite checks are separate from the unbounded proof. The [query ledger](queries.txt) includes the closed-route checks. The older pairing and higher-defect witnesses concern different premises. This calculation assumes only the stated two-site setting and duality conventions.

## 1. What the record forced

The strict wire calculus has one common closed record for the two bulk bits. All future choices in that calculus remain blind. The ability to resolve the two vacuum factors of horizontal composition changes the record. One four-wire trace then determines the bit.

## 2. What it did NOT force

The two theories remain distinct as guarded composition tables. The collision is operational. Even the nonzero open sign does not reveal a closed difference. The missing (1,1) to (1,−1) entry and the j,k split term show exactly where the two broader constructions leave the strict calculus. We supply the two-site boundary, free seed, ordinary duality and exact scalar readout. The larger model additionally supplies separate vacuum-space pairings. A microscopic gate set and statistical sample complexity are unspecified.

## 3. Exact minimum repair

With only ordinary wire duality there is no separating closed diagram. For the vacuum split extension, zero splits fail, any sequence of splits of width at most three fails, and one split of width four succeeds. Return one precisely when the resulting trace is below four. A single bit is necessary and sufficient for the two-theory target.

## 4. Next foundational reduction

Consider a specific induction–restriction adjunction with its unit and counit as available morphisms. Can those maps synthesize the transpose of vacuum composition, or another separating operation, without supplying a vacuum-space pairing? The wire-only obstruction remains valid for maps that preserve the parity profiles and have twist-independent coefficients. A proposed adjunction map must be checked against those conditions before extending the obstruction.
