# Exact verification after arbitrary shared evidence

[Acquisition](Theorem.md) · [Native boundary](Contact.md) · [Independent minimax and seed tests](audit.py)

## V1. From a clean cover to an optimal adaptive decision

Let $f$ be a proposed response table among finitely many fixed binary tables. A child or collection of children has handed over the merged debits $c$ of A1. Queries are reusable, may be repeated and each costs one. Only fresh delivered bits may suffer more errors. The target is the yes/no assertion **the true table is f**, with certainty on promise. This is not a request to prove physical occurrence. Distinct candidates demanding opposite decisions may even have identical accessible tables.

If f is infeasible reject, and if only f survives accept. Otherwise write $s=T-c_f$ and let K be the minimum multiset cover

$$
 \min \sum_q n_q \quad\text{over integers }n_q\ge0,\qquad
 \sum_{q:\,f(q)\ne g(q)} n_q\ \ge\ T+1-c_g
 \quad \text{for each surviving }g\ne f.
$$

**The exact worst additional adaptive price is $K+s$.** If the cover is impossible no finite solution exists. For nonunit positive costs the unit-count proof still applies to counts, with no claim of optimal weighted routing.

*Lower.* Follow the clean proposal. It cannot be rejected, and it cannot be accepted before covering every residual requirement. Just before the first such completion, at depth at least $K-1$, some rival survives. Answer all subsequent queries honestly for that rival. For the first s such positions both remain possible. At least one more observation is required. This includes $s=0$.

*Upper.* Fix an optimal clean list. Advance its pointer on a match to f. On a mismatch, **stay at the same question**, increment one global counter and reject on mismatch $s+1$. If the list finishes, accept. Acceptance contains an entire proposal-consistent subsequence, sufficient to exclude every rival after its own sunk debit. Rejection contradicts f. There can be at most K matches and s misses at acceptance, or $K-1$ matches and $s+1$ misses at rejection. No inference about which earlier calls were damaged, independence of tests or unobserved source continuity is used.

For a fixed nonadaptive panel the corresponding exact constraints have right side $1+(T-c_f)+(T-c_g)$, since different radii of Hamming balls add. This distinction matters when comparing fixed and adaptive prices. Constructing a minimum cover can be expensive. Every feasible list gives the adaptive upper bound at **its own** size plus s. At small size [audit.py](audit.py) compares the formula against an independent binary decision recursion over all 128 menus of nontrivial columns on three rivals, all $4^4$ residual vectors (dead, zero, one or two lives remaining per candidate). All 32,768 cases agree, including infinite values. The [Lean checks](Shared.lean) isolate the tail, exclusion and termination inequalities.

The same result applies to a class whose members have the **same** predictions, using the least debit in that class. It need not apply to an arbitrary composite null. The choice of next query may be constrained by an actual protocol, in which case the multiset lower bound survives but the repeated-command upper bound needs permission.

## V2. Consequences

1. **Genuine frame verification.** At no prior evidence the sharp leading adaptive price for a specified genuine frame, as $r\to\infty,\ T/r^2\to\infty$, is $(85/21+o(1))T$. Conjugate commands into the proposed coordinates, which are available in this task. B1–B2 lower-bound K by $(64/21-o(1))(T+1)$. Their finite averaging proof with target $T+1$ gives a clean cover of size $(64/21+o(1))T$ by the union bound over rivals. Apply V1. More generally the unrestricted cover size is $O(r^2+T)$ by counting. Finding it by enumerating frame tables and lists is exponential or worse. No efficient unrestricted identification claim follows. For an unrestricted calibrated cubic null versus all nonzero alternating defects on the quotient, the corresponding clean K is the shortest linear evaluation code on $\binom{r-1}3$ coefficients, with distance at least $T+1$ and rows restricted to legal triple evaluations. At zero noise this costs exactly that dimension by rank and coordinate triples. This class is much larger than frames.

2. **Exact noisy shift or local product verification.** Four unconstrained binary bits with all nonzero linear questions are available in two separate experiments below. The clean cover is a binary linear code of dimension four and distance $D=T+1$. Its exact length is $G_4(D)=\sum_{i=0}^3\lceil D/2^i\rceil$. The lower bound is the residual-code argument of C2. For $D=1,\dots,8$ use the explicit rows in [panel](audit.py), of lengths 4, 5, 7, 8, 11, 12, 14, 15. All fifteen nonzero messages are checked. Each additional simplex block of length 15 adds eight distance, exactly the increment of the lower bound. Thus adaptive verification costs **$G_4(T+1)+T$ for every T**. For $T=0,1,2$ this is 4, 6, 9. Fixed panels need $G_4(2T+1)$, giving 4, 7, 11. Adaptive identification needs 4, 7, 10 by S1. These solve different questions with the same numerical menu.

3. **Independent local attachment observations.** Suppose h separately held epochs, each potentially replaced by an equal-valued copy. A separately supplied local sensor reports whether the one selected epoch is attached. Every singleton switch is possible, all other replies can agree, and each epoch remains inspectable until the decision. With at most s sensor flips over the whole run the exact additional cost is $h(s+1)+s$. Each singleton needs its own $s+1$ clean matches and these also cover every larger substitution. V1 supplies both directions. A jointly shared global error budget uses residuals, never the nominal budget minus an unproved number of errors. Without retained access or repeated attestations the upper construction may be unavailable. With an unbound sensor that moves with the copy the price is infinite. With $h=\Theta(\log r)$ and $s=T\asymp r^2$, this **joint** problem has sharp order $r^2\log r$ even with unrestricted scalar calls, given separate unit costs and the parent acquisition bound. This gives a conditional price of authentication. It does not impose any epochs on the algebra.

## S1. A native square with an exact four-bit menu

Use the selected square $7\to39\to103\to71\to7$, the positively available chart $G=(3,35,4,68)$ and $W=\langle G\rangle$. The ten grades S are G and its six pair sums. The five missing axes H are $36,67,96,99,100$. These sets and the contact graph are inherited from the [joint synthesis](LEDGER.md). The new question concerns the actual command masks of numerical acquisition.

Restrict all three arguments to W. The calibrated defect is described by four bits, one per increasing triple in G. Every bit string occurs among the 4,608 frames. Multiplicities are two strings of 864, eight of 288 and six of 96. On a triple of S, its coefficient mask is the vector of four binary minors. Among the 120 unordered triples of distinct grades there are ten zero masks, five masks of multiplicity 16 and ten of multiplicity 3. Thus **every** nonzero linear question on those four bits can be asked by three positive grades with a known baseline correction. No general access to arbitrary vector sums is needed in this menu. [square.py](square.py) constructs the masks and enumerates all frames. The full frame list is only for the audit.

The [tree constructor](square_tree.py) stores the surviving messages by exact number of errors. For each possible nonzero mask, move disagreeing messages up one plane, dropping those above T. Recursively require feasible children at depth one less. Prune only if the sum of residual transcript ball sizes exceeds the remaining binary capacity. A singleton terminates. The delivered [trees](data/square.json) have 31, 223 and 1,375 nodes. Independent traversal tests every message and every allowed padded error pattern. Depths 4, 7 and 10 attain the volume bound $16\sum_{i=0}^T\binom{q-1}i>2^{q-1}$ one level earlier. The trees include fixed finite preprocessing, not a growing-rank decoder.

## S2. Why knowing the full square can still fail

Write B also for the symmetric binary matrix of the plant, $B^2=I$ at rank eight. Mode j means j of three legs enter the cubic multiplied by B. All three nominal grades are in S. Permuting the legs changes no complete menu by symmetry. From B1 applied to indices 1 through 4, the E/U defect on three masks is the alternating volume of their low nibbles modulo 1111. In W the nibbles span 3 and 4. In $BW$ the generators have nibbles 15, 13, 9, 13, again rank two modulo 15. **Both homogeneous modes are blind**, even on the entire linear closures. All common E/U resident pins have zero low nibble and cannot repair the first span.

Yet $C_U(3,4,v)+C_E(3,4,v)=g(3,v)$. Taking $v=B4=73$ gives one, while $v=4$ gives zero. Thus changing just the final comparator on the original operands suffices. Exactly 240 of 1,000 ordered triples separate in each mixed mode. With the E/U promise a separating scalar repeated $2T+1$ times is optimal even adaptively by V1. This is an ordinary output bit, independent of the central sign.

For full identification, knowing all four complete modes suffices. The list $(3,35,4,68,u,63,173,221)$ is a basis with the last three in $BW$. The 35 alternating coefficients avoiding u therefore suffice. Every mode is necessary for this menu. Omitting only mode 0, 1, 2 or 3 leaves respectively 4,592, 4,152, 4,152 or 4,592 classes. Both mixed modes alone leave 4,576. For each of 15 nonempty mode subsets [the exact atlas](data/square.json) provides sizes and an explicit largest-fibre collision when present. Checking triples of generators is complete by trilinearity, and these generators are themselves in the respective sets. Only the mode 0 and final-reader variant of mode 1 were implemented as generated-operand native shots. The full menu counts are mathematical controls.

In the different interface with a common linear command span L in every leg and unrestricted triples from it, all rank-eight frames can be identified iff $L+\langle u\rangle=V$. Sufficiency follows by calibration. Otherwise take nonzero $v$ orthogonal to this sum in g. It is even. The orthogonal switch $I+vv^\top$ fixes L. For weight at least four it moves E to another frame. For weight two choose a four-coordinate switch intersecting its support in one place and use that switched basis. In this basis v has weight four, so the new switch changes the frame too. Thus adding three independent directions modulo $W+\langle u\rangle$ is minimal, for example $1,8,16$. This conclusion assumes masks can actually be issued.

## S3. An axis can be authentic and useless for this discriminator

Let $Z=W^{\perp_B}$. For a single extra seed $v=w+z$ with $w\in W,z\in Z$, positive closure is contained in $W+\langle z\rangle$. In the homogeneous coefficient menu the E/U defect is detectable **iff $g(3,z)=1$**. Necessity follows because the projected plane of W in the three-dimensional volume quotient is exactly the kernel of that functional. Sufficiency uses the triple $(3,4,v)$ itself. The functional is nonzero on Z, witnessed by $z=9$. Eight of its sixteen elements pass. This test assumes the seed is usable as a reader even if it is silent to W.

| Actual seed class | Seeds | Closure size | Hit count on S | Can distinguish E/U |
|---|---:|---:|---:|---:|
| True axis | 5 | 15 | 4 | 0 |
| Shifted axis | 75 | 15 | 4 | 40 |
| Shifted edge | 150 | 20 | 6 | 80 |
| Silent | 15 | 11 | 0 | 8 |

The first four columns reproduce the joint seed law. The final column is an acquisition test. The true 36 and shifted 45 have identical internal production tables under $h\mapsto h+9$ on all axes, fixing S. Their scalar utilities differ. Adding *all* the real axes leaves the homogeneous menu blind. A separating return cannot be taken as evidence of authentic enlistment.

For a promised axis or shifted axis, separately installed complement comparisons measure arbitrary linear forms on z by nondegeneracy. The ten native internal comparisons agree for 36 and 45. The complement sensor in [audit.py](audit.py) physically models a declared extra menu by named input ports. Its accepted zero test measures membership in W. A shifted source replaced by an equal authentic value just for inspection still evades an unbound sensor. No proof of identity follows from mathematical membership.


## S4. Paired translations under noise

[Papers 11, Theorem 8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1bf0a661dee7c8644ffff73bb9ca1530dcb3c9ad/new/correspondences/11/Square.md) gives the clean seven-test result. Keep its exact model. The projected parents and produced actors are already checked. The four inputs are $p+x,q+x,r+y,s+y$ for $x,y\in Z$, $\dim Z=4$. Each charged binary question compares sums of inputs and calibrated constants. No uncontrolled branching on hidden values. We test the single proposal $x=y=0$.

**Exact adaptive price $7+2T$ for $T=0,1,2$.** Every corrected response differs from the zero case by a linear form plus possibly $Q(x,y)=B(x,y)$. Fewer than seven questions cannot isolate zero. If Q occurs, subtract one such equation from the others, leaving a kernel of dimension at least three for the linear constraints. The remaining quadratic vanishes at zero and must have another zero. On any three-space the sum of a degree-two Boolean polynomial is even, excluding a lone zero. Purely linear tests have an immediate dimension obstruction. Deleting T entries of a distance-$T+1$ cover still leaves a clean cover, so $K\ge7+T$. Apply V1.

Here is a matching comparison construction. On pairs put $P((x,y),(a,b))=B(x,b)+B(a,y)$, the polarization of Q. These eight pairs have Q equal to one and meet pairwise in P, as can be checked from the eight rows of B.

$$ (9,54),(54,63),(63,97),(134,94),(143,9),(176,87),(185,216),(209,104). $$

Their Gram matrix $I+J$ is its own inverse, so they form a basis. Take the eight duals (each basis vector plus the total) and append the zero pair. For each dual $(a,b)$ read $B(x+a,y+b)$ and remove $B(a,b)$. The clean corrected word is the eight basis coordinates with a zero appended, complemented throughout iff Q is one. At coordinate weight j, $Q=j+\binom j2\bmod2$. Thus the nonzero weight is j or $9-j$, at least three. Counts at weights 0, 3, 4, 7, 8 are 1, 84, 126, 36, 9. Puncture to the first $7+T$ rows to retain distance at least $T+1$ from zero. The repeat-on-disagreement verifier is optimal. No pairwise distance-three claim between arbitrary nonzero translations is required. The same construction works for complement dimensions divisible by four whenever the indicated all-hit Q-one basis is supplied, with $2d$ basis vectors, since the final two weights $2d-1,2d$ then have Q zero. This last observation requires a corresponding comparison law and is conditional on that basis.

[paired.py](paired.py) checks every pair, every padded error set and all three budgets. [Translation.obl](native/Translation.obl) calculates the raw comparison matrix and both actor sums in the native grade language. The exhaustive table pays 2,304 candidate comparisons plus 4,096 actor checks, with commanded preparation and sums. The adaptive controller is tested on these numerical columns. On a single installed input, expose x and y by two disagreements and allow at most two more per charged comparison, plus one known correction bit. Actor and projection certification, stored constants, retention and repeated access are separate. A clean cross bit alone answers whether the matrix flipped, a weaker task than validating both translations.
