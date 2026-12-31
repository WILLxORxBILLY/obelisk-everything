# Ellis and Turok: exact acquisition and size bounds
2026-12-27. Mathematical supplements to existing archived source, not newly recovered historical dialogue, native execution, or fresh Lean kernel replay.

## 1. Readable loop word versus physical itinerary

**Source:** [EllisNet.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb6f70268cd6148fbcc4fffe5df071ba8d83f22e/framework-20261223/checks/EllisNet.lean), blob c583e60a56155b7453fbf1fe0cd1045c5d143f27. The exact source and original fifth-run audit were already preserved in Codex-Ellis-fifth-graph-completeness-20261226.zip, SHA256 f6a94b7ebf221198a2a718852c6795c3e60c13034bb178c15fd5b66d49fb5d84. It defines a path by an edge vector, not by the sequence of crossing events. A closed edge set has even degree at every vertex; in this source's pure-step model, read charge is zero exactly for even edge count.

**Additional explicitly supplied interface.** One walk, one undirected edge per tick, repetition permitted, closed return, no jumps or resets. Its record is the set S of edges traversed an odd number of times. Fix nonempty even-degree S. Let k be the minimum cardinality of F contained in the complement of S for which the union S∪F is connected on its support; if there is a prescribed starting vertex, require that this connected support include it. If none exists take k=infinity. Then the exact minimum tick count is
$$L(S)=|S|+2k.$$
This can equivalently be expressed as the minimum tree size connecting the contracted components of S, with the prescribed start included as a terminal where applicable.

**Necessity:** every successful closed walk traverses each edge of S at least once and each traversed extra edge at least twice (its parity is zero). Its support is connected, with the given start. Hence its length is at least |S|+2k. **Sufficiency:** choose a minimum connector F. The multigraph with one copy of each edge of S and two copies of each F edge is connected, with even degrees, so it has an Euler tour. Start it at the prescribed vertex if supplied. Its length and parity are exactly as stated. No walk exists when the necessary support cannot be connected. The empty record is separate: zero ticks suffices via the stationary walk.

Two disjoint triangles contribute six edges, an even readable closed word. A simple bridged pair with bridge path of d≥1 edges has no simple even cycle. The bridge is the only connecting path, so the same six-edge word costs 6+2d ticks. Six-cycle cost is exactly six. Two disconnected triangles cannot be read in one contiguous walk under this interface. Even at fixed word weight, cost can grow without bound. This distinguishes the rank of the available word space, how many word directions are supplied, and the cost of acquiring a word. The proof only preserves mod-2 crossing parity; it does not show equality of the full sequential operation, an Obelisk firing law, a gravitational law, or hardware feasibility.

**Independent reproduction:** exact BFS on (vertex, current edge parity) from every starting vertex, compared to enumeration of connecting sets, for 1,213 nonempty even closed sets across 1,099 labeled graphs on 1–5 vertices plus eight triangle-pair fixtures (one disconnected, d=1..7). In all 1,221 cases it agrees, including 6,122 prescribed-start checks. Code in verify.py and full counts in verification.json.

## 2. Turok three-place rigidity, with exactly one parity degree left

**Source:** [SizeInput.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean), blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423, and [Size_1_Places.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/obl/Size_1_Places.obl), blob 78e5594b920bd1de9e52ce864440cd5904e6bd60. The former proves four-place quadratic rigidity and a two-place parity witness; the latter gives a finite supplied menu, with three places insufficient to force its quadratic type.

**Exact theorem.** Let f: Z→R. Suppose that f(x)+f(y)+f(z) depends only on x²+y²+z² over every integer triple. Then, and only then,
$$f(n)=an^2+b+c\mathbf1_{n\text{ odd}},\quad a,b,c\in\mathbb R.$$
This gives the entire ambiguity, not simply a witness of insufficiency.

Comparing (n,0,0) against (-n,0,0) forces evenness. The triples (n+2,n-2,1) and (n,n,3) have equal squared norm 2n²+9. Thus
$$f(n+2)-2f(n)+f(n-2)=f(3)-f(1).$$
Set a=(f(3)-f(1))/8 and subtract an². On each parity class the remainder has zero step-two second difference, hence is affine in its integer class parameter. Reflection n→−n forces each slope to vanish. This proves necessity. Conversely, a square is congruent modulo four to its parity, and a triple's number of odd entries is exactly its norm modulo four in {0,1,2,3}; all three terms in the formula consequently have the required invariance. For four places the three-place property follows by padding with zero. The equal norm-four vectors (2,0,0,0) and (1,1,1,1) then force c=0, since their summed f values differ by 4c. Four or more places give precisely the quadratic family.

For a strictly positive product-weight model, f may be taken as the logarithm of each single-site weight. The symmetry alone never fixes a, b, or c (except c=0 with four or more places). Normalizability on all integer n requires a<0, with a separate normalization fixing b; for three places there remains an arbitrary positive odd/even multiplier exp(c). No probability or physical decay constant is determined by the count.

**Finite verification:** on 0..32 unordered tuples, group by squared norm and subtract each group's reference count vector. 6,545 triples give 4,631 constraint rows and 1,914 groups; modular rank 30 over F_1013. 58,905 quadruples give 55,504 rows and 3,401 groups; modular rank 31. Rank modulo a prime lower-bounds the real rank, and the explicit independent solution functions give matching upper bounds. Thus the finite real nullities are 3 and 2. The general theorem is the recurrence proof rather than numerical extrapolation. The old .obl menu is a regression fixture, not a proof of the universal classification.

## 3. Sharp resource bound for rational pooled-count rays

**Source:** same pinned SizeInput.lean, theorem two_rows. It uses two signed integer rows with pooled counts (A²,AB,AD) on the ray (A,B,D), using a main coordinate plus Δ=AD−B² unit coordinates of the second row. This is an existence construction, not a minimum-width bound.

Let (A,B,D) be a nonzero rational positive-semidefinite Gram ray, i.e. A,D≥0, AD≥B², clear denominators to integers. A slot is one shared coordinate of the two integer rows x,y. Their Gram triple (||x||²,x·y,||y||²) need only be a positive scalar multiple of (A,B,D); not necessarily the exact original unscaled triple. If A=0, then B=0 and one slot suffices.

**Universal five slots.** For A>0 use Lagrange's four-square theorem to write Δ=u1²+u2²+u3²+u4² with integers. Then choose rows (A,0,0,0,0) and (B,u1,u2,u3,u4). Their Gram triple is (A²,AB,B²+Δ)=A(A,B,D). This bounds the number of slots, not the magnitudes of entries, nor total bits or physical measurement costs.

**Exact criterion for at most four slots.** Δ is a sum of three integer squares (zeros allowed). Sufficiency uses the preceding layout with three extras. Necessity: pad any candidate rows to length four and treat x,y as quaternions. The scalar part of conjugate(x)y is x·y and squared quaternion norm multiplies. Thus the three imaginary coordinates have total squared norm
$$\|x\|^2\|y\|^2-(x\cdot y)^2=\lambda^2(AD-B^2).$$
The ray factor λ is positive rational (e.g. ||x||²/A), hence Δ is a sum of three rational squares. Clearing denominators, the integer three-square theorem of Legendre says the positive Δ is forbidden exactly when Δ=4^a(8b+7); multiplying by any nonzero integer square preserves this obstruction. Indeed factoring out powers of four absorbs the square of the even part, while an odd square is 1 mod 8. Consequently the rational and integer three-square criteria coincide. Δ=0 is trivial.

**Sharp obstruction:** ray (1,0,7) is forbidden in four slots because 7 is not a sum of three rational squares. It is realized exactly in five by rows (1,0,0,0,0) and (0,2,1,1,1). Thus the worst-case upper bound of five is attained, across all candidate integer rows, not just the source layout. A nonzero rank-one ray needs exactly one slot. For positive determinant, at most two slots iff Δ is a square: a two-slot integer Gram determinant is the square of the 2×2 determinant, so dividing by λ² gives a rational square Δ; since Δ is integer, its rational square root is integer. The one-extra-slot construction is sufficient. This does not classify all three-versus-four-slot cases.

**Independent verification:** 58,912 admissible triples 1≤A≤40, 0≤D≤40, |B|≤40, including 232 with Δ=0, 14,460 excluded by the three-square criterion, and 2,164 positive square determinants. All five-slot Gram counts verified exactly by enumerating four-square decompositions; three-square criterion checked against enumeration; 48,000 nonzero square-scaling comparisons. Generality rests on the proof and classical square theorems, not this finite test.

## Evidence and scope

refs.json records the full read-only comparison of all nine known obelisk-everything heads and four additional archive refs against the preceding pinned checkpoint: all identical. Prior source snapshots are preserved separately; no unchanged payload has been needlessly repackaged. The three supplements above are new independent mathematical derivations. They do not close any of the 121 recorded-screen continuity boundaries or the 44 historical index-only references, and none is a physical experiment or native recovery. All queued for Drive, which was still at its sign-in chooser at this check.
