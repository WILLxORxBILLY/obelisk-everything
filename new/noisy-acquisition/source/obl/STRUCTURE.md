# 17.6 · Exact learning and refusal at bounded product width

[Report](REPORT.md) · [Receiver](receiver.py) · [Data](receiver.json) · [Replay](receiver.log) · [Native driver](install.py) · [Native evidence](install.json)

## 6.1. The weaker promise

**Theorem.** Let the only mathematical output of each call be a stable binary scalar
$$
 C(x,y,z)=\sum_{i=1}^{m} (a_i^t x)(b_i^t y)(c_i^t z),\qquad m\le r+k
$$
on freely chosen public $r$-bit legs, in reference orthonormal coordinates. The three linear projections may be independent, hidden, redundant, singular or learned. Assume the **architecture** is guaranteed. There is no calibration, symmetry, unit, reuse or frame promise. For fixed $k\ge0$, deterministic polynomial-time identification of the unordered frame, with exact refusal if the entire tensor is not a frame tensor, has worst-case scalar complexity **$\Theta(r^2)$**. The upper bound uses $O((1+k^3)r^2)$ calls and $r^{O(1+k)}$ elementary work. A second version uses $O((1+k^2)r^2\log(2r))$ calls and polynomial computation even for variable $k\le r$, with no costly local search. One can always cap query cost by reading the unrestricted table. No leading-constant claim for validation.

This includes the binary CP (sum of three-factor outer products) layer, including all ordinary frames, and is strictly weaker than assuming a frame. Width $r+1$ permits one extra monomial. Even among **calibrated symmetric** candidates with the unit, width $r+2$ permits [the positive rank-six failure](tester/README.md). With tied factors $a_i=b_i=c_i$ each of odd weight, a sharper parameter applies below. If these tied odd rows have full calibration $A^t A=I$ then the excess is even. Indeed the orthogonal complement of the columns of $A$ is nondegenerate and alternating because $Au$ is the all-ones word. Thus two is the least possible positive excess in this subclass. At zero excess calibration alone forces an orthogonal basis.

The rank budget is checkable **from the implementation**. A fixed dataflow with linear pre-processing in three separate legs, up to $r+k$ aligned triple products and XOR reduction has the displayed form. Count paths after resolving aliases, intermediate sharing and any post-map to a scalar. A common matrix or weight tying is unnecessary. A circuit parser can carry linear coefficient lists through XORs, checking pure input legs and the displayed output wiring, excluding extra nonlinearities, hidden state and input-conditioned weight changes. A list of actual resident turns with fixed same-resident returns yields the tied version after the known correction (for odd lane count include the unpaired public middle contribution). The issuer and actual connection require a separate guarantee. A source declaration, an architectural budget or an ordinary numerical loss is insufficient if substitution or another response path is allowed. If the complete weights and their binding are trusted, direct polynomial-time symbolic evaluation already suffices. The result prices **hidden weights with exposed interface type**.

## 6.2. A low-rank cut follows from the width

Apply A2 as a candidate generator. Every path compatible with any frame must produce that frame. If the path fails, refuse. On an arbitrary path the maintained lists are still orthogonal until refusal. Each split pairs to zero with all other blocks and the two children are orthogonal since $g(a,a)=g(a,u)=g(a,b)$. Thus the same clock suffices. Work in the coordinates of the returned candidate. All subsequent requests are transported linearly back to public coordinates.

Fix a leg to obtain matrices in the other two legs. Use both the first and second choices of fixed leg. Write either family
$$
 M_y=U D_y V
$$
with $U$ of size $r\times m$, $V$ of size $m\times r$, and $D_y$ diagonal and linear in $y$. First test $M_u=I$ in full for each family, with $u$ the sum of candidate axes. A frame must pass.

Apply the classical Strassen commutator bound (V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra and its Applications 52–53, 1983). Here is a self-contained binary proof, including singular channel masks. Write $X,Y$ for any two slices. Consider the map on three words
$$
 (a,b,c)\mapsto (Xb+Yc, Xa+c, Ya+b).
$$
Each individual channel with selector bits $p,q,e$ for $X,Y,I$ acts on its three input bits by a three-by-three symmetric zero-diagonal matrix with upper entries $p,q,e$. It has rank at most two. Subsequent linear readout cannot increase the resulting bound of $2m$ on the joint rank. On input $(a,Ya+b,Xa+c)$ the outputs are $([X,Y]a+Xb+Yc,c,b)$, with bracket given by XOR. Hence
$$
 2r+\operatorname{rank}[X,Y]\le 2m,\qquad \operatorname{rank}[X,Y]\le2k.
$$
[Width.lean](Width.lean) formalizes the two-bit packing and the bound as $|I|\,|V|^2\le4^m$ for any index set $I$ of distinct commutator images on a finite binary space $V$. Take one input per image. The argument works for completely independent legs. In the tied odd case the two rectangles below are transposes, halving the individual bound.

## 6.3. Recursive certificate

At a node of $s$ candidate axes split nearly in half as $A,B$. At the root the entire tensor is in play. At every later node all mixed entries between this node and its exterior have already been proved zero. Consequently restricting any slice indexed within the node to this node commutes with forming its commutator with another such slice.

* Read the whole local slice with selector the sum of $A$. Demand exactly the coordinate projection $P_A$. Use both orientations of the fixed leg unless tied.
* For every selector basis vector within this node the commutator with that projection is precisely the two off-diagonal rectangles, with the two diagonal blocks zero. Ranks of the rectangles add. Each rectangle therefore has rank at most $2k$. For tied odd channels each has rank at most $k$ by transposition. Certify zero of each necessary rectangle using the deterministic linear-size panel of 6.4. Its every entry test is **one binary triple**, with selector fixed and the other two binary masks supported on opposite sides.
* In the first orientation we now know all entries whose last two labels lie on opposite sides. In the second we know the same of first and last labels. Together these exhaust mixed triples. Symmetry suffices to use only the first orientation in the tied case. Recurse. Check the single diagonal bit at each leaf.

This checks exactly the candidate tensor. The accepted path yields a reusable compiler for all input triples and the continuations of F2. Every refusal has a failed necessary condition. A learned candidate can be tested directly. If it fails, execute A2 before concluding that the **source** has no frame. The lower bound is A2's bit count even on the valid subfamily. The proof needs no assumption that wrong inputs are close to valid ones.

The more general sufficient condition used after discovery is a certified bound on ranks of commutators of these restricted slices, with closure at already checked cuts. The product-channel model establishes it by architecture. In the unrestricted oracle model it would itself require justification.

## 6.4. A uniform binary panel for a rank-bounded rectangle

Here are details to keep the complexity assertion independent of a conjectured coding primitive. Given only binary bilinear access to an $a\times b$ matrix $R$ of rank at most $d>0$, put $s=a+b$, $\ell=\operatorname{bitlength}(s+1)$, $h=\lceil a/\ell\rceil$, $w=\lceil b/\ell\rceil$. Pad with zeros. Use a binary extension field of degree $\ell$, a basis $\beta_i$ and a multiplicative generator $\gamma$. The field is solely a recipe for **binary** masks. Construct it by enumerating binary monic moduli with constant one and testing whether the residue of the indeterminate traverses every nonzero word. Existence follows from the standard finite field and cyclic multiplicative group theorems. A successful test certifies inverses, and $2^\ell=O(s)$.

**Pack blocks.** For each $t=0,\ldots,\min(d,\ell)-1$ map every $\ell$-square block $B$ to
$$
 \sum_{ij} B_{ij}\beta_i\beta_j^{2^t}.
$$
This yields an $h\times w$ field matrix of rank at most $d$ by linear compression over the extension. Any nonzero block of rank $p$ survives at some $t<p$. Write the block as a sum of $p$ binary outer products with both lists independent. Packing gives $\sum_{i=1}^p u_i v_i^{2^t}$ with the $v_i$ independent over the binary field and the $u_i$ nonzero. The square matrix of those powers is invertible. A dependence of rows would give a nonzero polynomial of degree at most $2^{p-1}$ vanishing on the whole binary span of size $2^p$, by additivity. Impossible.

**Fold diagonals.** For each such matrix $W$ try $j=0,\ldots,\min(d,h,w)-1$ and $h+w-1$ distinct field elements $a_0$. Evaluate
$$
 \sum_{i,l} W_{il}a_0^i(\gamma^j a_0)^l .
$$
For a nonzero matrix take its first occupied antidiagonal by increasing $i+l$. Its $p'$ nonzero entries form the diagonal of a triangular minor after reversing their column order. Hence $p'\le\min(d,h,w)$. The coefficient on this antidiagonal survives some $j<p'$ by the Vandermonde matrix on the distinct $\gamma^l$. The resulting polynomial has degree at most $h+w-2$, so it cannot vanish on every tested $a_0$.

**Return to bits.** Each field test is two field vectors against $R$. Split them in the $\ell$ binary coordinates. The associated $\ell$-square matrix of binary bilinear answers has rank at most $d$. A nonzero field test implies at least one nonzero entry. Querying all entries is the fast version. For fewer probes, hit every nonzero such small matrix with $O(d\ell)$ pairs. There are at most $2^{2d\ell}$ matrices by factorization. Every nonzero matrix is hit by at least a quarter of all binary pairs. By averaging, a greedy pair removes at least a quarter of the remaining list. Enumerate the small matrices and pairs to choose it. This uses $s^{O(1+d)}$ work, independent of the undisclosed target. Each pair combines the coordinate readers by XOR before calling the source.

Thus the rectangle costs $O(d^3s)$ scalar tests with the greedy construction or $O(d^2s\log(2s))$ without it. Each node uses $O(s^2)$ projection entries and $O(s)$ rectangles. Balanced recursion has $\sum s^2=O(r^2)$ across the tree. Substitution proves 6.1. A rank-zero rectangle requires no queries. All input directions have explicit length $r$ and policy choices can be replayed. $q$ requests can be printed with $(3r+1)q$ bits plus headers. No constant-cost field call or free arbitrary matrix entry is assumed.

## 6.5. What actually ran

The reference implementation uses coordinate tests when the small greedy search offers little benefit. For modest nodes it can tile the rectangle by $(d+1)$-squares. Read each square off its diagonal and query adjacent pair sums in both legs (the same pair on both sides). All zeros force a scalar identity, necessarily zero by rank. Read partial tiles directly. It uses this option only when its price is covered by the stated asymptotic bound. This is an engineering fallback, not a pointwise improvement over full tensor reading. The large greedy branch has a high polynomial exponent. The fast folded test uses no matrix enumeration. On a $256\times256$ rank-two rectangle it produced 20,050 distinct nonzero-mask pairs versus 65,536 coordinate pairs. The [finite tests](receiver.log) exhaust invisible matrices on small cuts, exercise multiblock folding at five sizes and reject all 343 independent nonzero extra terms on three axes.

The [native replay](install.log) reuses the actual three-turn expression generator. Each request gets a fresh model with exactly the same installed list and return identities, with the header hidden from the receiver. It checks the parsed scalar and the restored profiles and records the complete cost in [install.json](install.json). E and U each take 7 discovery, 60 slice, 6 leaf and 12 continuation calls. D is refused after 30 total. H is refused during discovery after 7. The extra slices and repetitions deliberately exercise the generic receiver. With known calibration the $D=\binom53=10$ ambient probes already suffice in this tiny rank. The verifier has a real dependency on the width contract. If one falsely certifies zero excess at rank six, calibrated mask 288 passes the entire 73-call identity path with only nine independent defect rows. This is a value-level negative control on a false structural promise.

**Relation to learned geometry.** [Papers 03, Acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/03/Acquisition.md) studies signed real wedges and the loss of cross-group information under independent projections. [Bridge §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/03/Bridge.md) gives the exact binary reduction of a plane determinant. A binary factor stream followed by triple products and parity is an interface on which the theorem applies directly, even for independently selected linear projections. An exact integer implementation preserving reduction mod two also works. A real wedge, projected energy, floating activation or trained head does not in general expose those bits. If the full learned input consists only of the common operator, ambient pairing, bank and common launches, E and U supply identical data for **every** parameter choice. Their different scalar requirement cannot be met on both, even with unbounded training. This counterexample disappears only if the feature path obtains relevant additional information. No claim is made about fitting CAN or extracting provenance from its parameters.

## 6.6. Enforcing the promise in a declared program

[Wiring checker](wiring.py) has two deliberately restricted input types. On the native harness, a separate monitor holds the initial fixture as a private immutable tuple, verifies width, oddness and aggregate by arithmetic, builds the comparison table from that mount and the public launch, and checks the entire submitted source against a closed grammar. The grammar fixes aliases, forward turns, reverse turns, public corrections, scalar reader and diagnostics. It uses a separate construction from the native source emitter. Unrecognized programs are outside the certificate. All 207 released requests passed, while the four one-source substitutions on each list were rejected. This validates the submitted model under the fixed evaluator semantics. It neither attests an external mount nor hides weights from someone inspecting the harness. No incoming actor list is passed to the recovery policy.

On the independent projection example the checker types a topologically ordered XOR/product graph. Each linear wire carries one of the three input-leg types. A product must unite disjoint types, XOR inside a leg remains linear, and the sole release sums full triples. Thus by induction each released term is a product of three linear forms. It counts those terms, permitting reused linear and two-leg intermediates. This is a sufficient syntax rule. Rejecting a graph outside this grammar makes no statement about its semantic rank. The model needs an actual fixed data path to each requested input leg, with full requested binary precision. There is no inferred gate identity or progress rule.
