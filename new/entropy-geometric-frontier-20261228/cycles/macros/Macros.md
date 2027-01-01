# Autonomous words, switching and reversible contact coverage

## A rigidity theorem for arbitrary switching

Use the total-call [guarded action](../../fibres/Loops.md) at [Report 43](https://github.com/WILLxORxBILLY/obelisk-everything/tree/032fcf1f39290ef9947829dc6cbf2111706446dc/new/entropy-geometric-frontier-20261228/fibres). A word induces a permutation $g$ of signed states $(i,s)$ commuting with the reversal $J(i,s)=(i,-s)$. Here $i$ is a grade and $s$ the current inversion sign. Credit one departure per **whole word**. Test all starting states unless otherwise stated. These are additional experimental choices. In particular no word, repetition or sign reference is forced.

Say a permutation winds on a grade cycle when it returns to its initial grade with opposite sign after one grade lap. It winds everywhere iff every signed orbit cancels on every grade. Indeed a winding lap has an opposite second lap, and an ordinary lap has one sign per visited grade. The scalar test alone also accepts ordinary laps with equally many signs of each kind.

**Theorem.** For any nonempty menu of such permutations, available at every state, all switching cycles cancel on every grade iff the menu induces a single permutation winding everywhere. With a specified start restrict the assertion to the reachable states.

Each generator is invertible with a positive power as inverse, so all edges are recurrent. Under the claimed balances there is a common vector potential $F$ satisfying
$$
 F(gx)-F(x)=s(x)e_{i(x)}
$$
on every allowed edge, by path integration in each component. Each individual generator winds everywhere, so the reachable set is closed under $J$. Replacing $F$ by $(F-F\circ J)/2$ preserves the equations. Fix one generator $g$. From $x$ to $Jx$ along its orbit the total charge is $-2F(x)$, supported precisely on that grade cycle with entries $\pm1$. Within this orbit each step reverses one coordinate of $2F$, and each coordinate is reversed once per half-lap. Thus its $2\ell$ values are distinct for grade length $\ell$. Distinct orbits have disjoint nonempty supports. Consequently $F$ is injective. Since $F(gx)=F(hx)$ for every pair of generators, they coincide. The converse follows by pairing laps. The proof works on every finite two-sheet carrier, even outside this specific guarded kernel.

### The exact five-vertex census

Of the 3,840 permutations, exactly **705** wind everywhere. Let $\pi$ be the underlying permutation of five vertices and $t$ its order. The total parity of sign flips over ten grades is even, since every generator has this property. Winding everywhere therefore requires an even number of grade cycles. The action on pairs has the same permutation parity as the action on vertices, since a vertex transposition exchanges three pairs of grades. Hence $\pi$ is even. A double transposition would make $g^2$ flip precisely the eight nonfixed grades. This is the complete graph minus two disjoint edges, violating the even-degree kernel constraint.

For orders 3 and 5, $g^t$ is a kernel pattern invariant under $\pi$. A five-cycle has two edge orbits of length five. Even size forces both or neither. For a three-cycle the two fixed vertices have a joining edge, two spoke orbits to the triangle and a triangle orbit. Even degree at each fixed vertex equates the joining bit and both spoke bits. Even size then equates the triangle bit too. Hence $g^t$ is identity or $J$. As $t$ is odd, the latter is equivalent to winding on every grade orbit. Multiplication by $J$ exchanges the two possibilities, giving 16 of 32 lifts per permutation. At order one only $J$ works. This gives $1+20\cdot16+24\cdot16=705$. Distinct lifts are counted once, irrespective of how many words implement them.

The [exact search](macros.py) composes the four pinned generators in breadth-first order, keeping the alphabetical first shortest program for each action. It finds 996 scalar successes, including the 705 above. Both goals first succeed at six calls with ABACAD. Its two signed orbits each have length ten. ABACBD and ADBACBAD each wind everywhere. Alternating them permits the two-state boundary cycle $10,15$ with scalar zero and unit charge magnitude on two grades. Thus individual and even scalar joint success can conceal the switching obstruction.

For the scalar goal the largest universally safe menu has **twelve distinct actions**. There are seven such largest menus. The least possible longest program at widths one to twelve is respectively
$$
 6,\ 7,\ 7,\ 7,\ 8,\ 8,\ 9,\ 9,\ 9,\ 9,\ 10,\ 11
$$
issued calls. These are exact finite search results. First discard the individual failures. Test every pair by assigning potential zero at each fresh component root, propagating increments along every reachable arrow and rejecting inconsistent revisits. Only 2,670 pairs survive. Every valid menu must form a clique among these pairs. Recursively adjoin later common neighbours in increasing index order, which visits every clique exactly once. Retest the potential on every entire clique. This leaves 47,547 nonempty menus. In particular 144 pairwise compatible triples fail the joint test. ABACDACDB, ABACDBACB and ABCDBACDB admit the cycle $8,2,14,5$ using the first, first, second and third respectively, with total $+2$.

### The experiment changes inside a word

Crediting every **issued call** instead counts departures before every letter, including misses. If a word winds everywhere at its boundaries, every fixed intermediate position also pairs by $J$, since all prefixes commute with $J$. Even recording the position keeps these pairs together. The converse fails. ABACAD twice as one word has the same intermediate stream as before but fails the endpoint test. ABDC cancels scalar charge over issues on every orbit and fails at the endpoints. ABDCAA induces the identical terminal permutation and fails both. ABACBAD passes only the scalar endpoint test.

The [recount](macros.log) enumerates all $4^\ell$ scripts for $1\le\ell\le6$ without merging words. At four calls eight scripts first achieve scalar cancellation on every issue-counted orbit. The first grade-wise successes occur at six calls, with 192 scripts. For larger lengths, issue counts in the catalogue describe only the chosen shortest representatives.

## Grade-local choices at single hits

Remove misses and allow a nonempty subset of hit actors at each grade, the same on both signs. Every member of each subset remains possible on every visit. For the ten grades the unoriented graph is $K_4$ with each edge subdivided. Four grades containing star correspond to the four original vertices. Six ordinary grades correspond to the subdivisions. Traversing from star grade $i$ to star grade $j$ through the ordinary pair has a sign flip exactly for the two pairs AB and CD in the installed inversion convention. This follows by the two actual updates. Thus triangles have negative sign, quadrilaterals positive sign, and immediate retracing positive sign.

All signed cycles cancel on each grade precisely when every cyclic strongly connected component of the base menu is a directed subdivided triangle. Indeed every simple base cycle must wind negatively, or a single ordinary lap violates the requirement. This leaves only triangles. Two distinct triangles through a common grade form consecutive opposite-sign-return laps giving a signed loop with a singly visited grade. Opposite orientations on the same triangle already permit a retracing. Hence only disjoint triangles can survive. Every internal edge of a strongly connected component lies on a simple cycle. Conversely a directed triangle as the entire cyclic component pairs its two laps. As any two triangles in $K_4$ meet, a successful nonblocking menu must ultimately confine service to **six** grades.

There are $2^6 3^4=5,184$ deterministic assignments and $3^6 7^4=1,750,329$ nonempty menus including those assignments. Prune every bidirectional sign-preserving edge by the two-call witness. On the remaining 4,377 menus, test scalar and coordinate potentials within each strongly connected component. Exactly 3,937 pass the scalar test and 296 pass the grade test. The deterministic counts are 372 and 96 respectively. Restriction of choices is new control. The test supplies no selector.

## A finite reversible carrier can restore coverage

Require a finite permutation of physical states projecting onto all twenty signed states, advancing by a hit at each step. Every physical orbit must cancel separately on each grade. Call the controller sign-blind if there is an involution over $J$ commuting with the update and preserving the chosen actor. This models a sign-independent controller on paired copies. It assumes no external source of random bits.

**The sharp state counts are 24 with unrestricted selection and 28 with this symmetry.** The two parts of the hit graph alternate, so the twelve distinct signed ordinary states require at least twelve star-state visits. For 24, start at signed index 12 and use BADDCBDDACDACDAABCAADBAD on a single cyclic carrier. The [replay](catalog.json) gives each signed state, verifies all hits, both signs equally often within each grade, and multiplicity at most two.

With the involution, take the quotient by paired copies. The projected permutation has even size by alternation, at least twelve. At exactly twelve, every ordinary grade occurs once. A quotient cycle must wind negatively, else its ordinary grades appear with a single sign on each lift. Suppress the ordinary visits, treating a return to the same star vertex as a zero-crossing excursion. The remaining edges of $K_4$ are used at most once in the whole quotient. On each orbit they form a connected even-degree graph if nonempty, hence a simple cycle. Only triangles can wind negatively. There cannot be two edge-disjoint triangles and the fourth star vertex cannot be visited. This contradicts coverage. At fourteen quotient states the script BAABCABBDCBBAD from 12 ends at 13, covers all grades and uses hits exclusively. The opposite lap completes a 28-state orbit, with at most two copies of any signed state. These are controller existence proofs under specified selection rights. Both need one extra binary distinction locally above the signed record.

## Universal contact coverage and a sharp precision law

Strengthen service to cover every signed directed grade-and-actor contact on **one** finite permutation orbit. Count either all calls including misses or hits only. For $2\le p\le N-2$ let $E$ be the number of directed contacts on the unsigned base.
$$
 E_{\rm hit}=2p\binom{N-1}p,\qquad
 E_{\rm all}=(N-1)\binom Np .
$$
Each ordinary $p$-set has $p$ removals to $(p-1)$-sets and each removal has its reverse. Every miss stays put with positive sign multiplier. A traversal and its reverse have equal multipliers.

**Theorem.** The minimum number of states is $2E$ under unrestricted selection and $2(E+6)$ under sign-blind selection. In both constructions each base contact sees both signs equally often. Only the first can visit all directed contacts equally often on a single finite orbit.

The base incidence graph is connected by exchanges. Its shortest negative circuit has length six. Misses can be removed. Bipartiteness precludes odd lengths and distinct $p$-sets share at most one $(p-1)$-subset, precluding simple quadrilaterals. Backtracking is positive. Choose a $(p+1)$-set of ordinary positions, with A and B initially present, C absent and all other members fixed. ACBACB hits at each step and returns the grade. The two visits to each of A, C and B cancel the initial-mask contribution to the inversion increment. Each pair alternates, contributing one modulo two. Thus this circuit reverses sign. The signed graph is connected and Eulerian. Following one Euler tour covers its $2E$ directed contacts exactly once, attaining the counting lower bound.

On a single orbit a commuting fixed-point-free involution must be the half-period shift. The first half projects to a closed base walk of length $L$ with negative sign product. It must cover each directed base contact, since its second half repeats exactly those actions with opposite signs. The inventory of all base contacts once has positive product by pairing reverse directions. Subtracting it leaves a nonnegative circulation with negative product, containing a negative circuit. Thus $L\ge E+6$. Adding one shortest negative circuit to the base inventory and taking an Euler tour attains equality. Any integer number of copies of the entire inventory has positive product, ruling out equal frequencies. For the actual fixture this gives 48 and 60 hit states, or 80 and 92 all-call states.

### Best approximation to equal contact counts

This is a comparison to a declared target. No equal exposure law is inferred. Let $n_e$ count each directed base contact in the first half, and measure the discrepancy by total variation
$$
 V=\frac12\sum_e\left|\frac{n_e}{L}-\frac1E\right|.
$$
This equals the discrepancy on the full signed contact panel because the second half is paired. For any admissible parity with integer $L\ge E+6$, put $r=\min_k |L-kE|$. Here hits-only requires even $L$, while all-call admits either parity. Then
$$
 f=\max(r,6+(r\bmod 2)),\qquad
 \boxed{\min V=\frac{(r+f)(E-r)}{2LE}} .
$$
In particular $L=kE$ costs exactly $3/L$ for $k\ge2$. The sign stays conditionally fair given the base contact at every feasible budget.

Take a nearest $k$ and choose $\epsilon=\pm1$ so $x_e=\epsilon(n_e-k)$ has sum $r$. It is an integral circulation. Reverse negative coefficients to get a nonnegative circulation with the same sign product, still negative. Its total length $\sum|x_e|$ is at least six, at least $r$ and of parity $r$. Therefore $A=\sum_{x_e>0}x_e\ge(r+f)/2$. Since $r/E\le1/2$,
$$
 LV=\sum_{x_e>0}(x_e-r/E)\ge A(1-r/E).
$$

For $r\le6$ start from an oriented negative six-cycle, adding a stationary miss if $r$ is odd. Give $(r+f)/2$ of its arcs coefficient $+1$ and the others coefficient $-1$ on the reversed arcs. For $r>6$ extend the six-cycle to a circulation with $r$ distinct directed arcs using unused opposing pairs and, when allowed, misses, all with coefficient $+1$. This is possible because at most $E/2-6$ extra arcs are needed and $E-12$ are available outside the cycle and its reverse. Hits supply pairs, and in the all-call menu at least one miss is available for parity. Set $n=k\mathbf1+\epsilon x$. For $k\ge2$ this has full support. For $k=1$ the budget requires $\epsilon=1,r\ge6$ so no negative coefficients are used. The resulting positive circulation is connected and has negative product. An Euler tour realizes it with equality. This proves both the entire feasible range and its sharp gap.

## Reproduction and interpretation

Run `bash verify.sh` in this directory. The [word search](macros.py) verifies the SHA-256 of [the original action](../../fibres/native/tests.json), then independently rebuilds every generator from hit, mask and inversion. Use `bash verify.sh --full` to compare the pinned Git object too. The [Euler verifier](coverage.py) checks 97 explicit budget witnesses through $L=3E$ in the five-vertex fixture and 499 further constructions across all interior layers through eleven vertices. The general theorems use the arguments above.

[Catalogue](catalog.json) indices start at zero. State $2i+b$ has subset `subsets[i]`, mask `masks[i]` and sign $(-1)^b$. The letter order of `steps` is ABCD. Each `rows` item records the first shortest word, permutation, cycles, vertex order and two test results. Code 2 means grade-wise success, 1 scalar only, 0 failure, and null no issues. `short` lists all words by length as triples of endpoint code, issue code and count. `frontier` includes a witnessing menu and twice its odd potential on the positive sheet. `two` and `three` give explicit switching failures. `lifted`, `coverage` and `precision` list signed departure states. For a blind record repeat its listed word twice. [Menus](menus.json) enumerates all valid scalar menus by catalogue indices and all unpruned grade-local choices by their signed destinations from each positive sheet. A service clock, authenticated reference, routing policy, and exposure of issues remain separate from these mathematical certificates.
