# Appendix A · No computable preparation cutoff

## A1. The decision problem

**Theorem 05.1.** There is no algorithm deciding finite closed classical realization of all rational finite guarded linear outcome languages with the promises below. Even a fixed finite guard structure, number of letters and upper bound on response rank suffice for undecidability when some rational probabilities are allowed to vary. Positive instances are recursively enumerable. No computable function of the entire input bounds the necessary number of initial seeds on all positive instances.

Use [Report 04 A1](../04/COMPLETION.md)'s contract. One root has an arbitrary preparation distribution. Each letter emits a deterministic value at its current point, then permutes the persistent state. There is no readback of the transcript, free private draw or date. The public experiment supplies only the chosen legal inputs. We require the exact probabilities of all finite legal cylinders. **Only selected probes have a declared inverse**, with silent output and exact inverse permutation. The two silent advances need no declared inverse, no mutual commutation and no power equation. Blank continuations carry no demand. The proof works with at most two nonsilent outcomes on any path, each in a three-symbol alphabet.

A deterministic counter program uses a finite instruction list, natural counters, unconditional jumps, increments, zero tests with decrement on the positive branch, and halt. A fresh entry instruction has no incoming program edge. Initial counters are supplied integers. We use the ordinary undecidability of halting. For clarity, a finite tape alphabet can be encoded as nonzero base digits in two stacks on either side of the scanned symbol, which is stored in finite control. Pushing is multiplication by the base and addition of a digit. Popping uses quotient and remainder, returning blank on empty. Transfer to and from an initially empty work counter, with fixed-size groups counted in control, implements these operations by increments and tested decrements. Thus even a fixed universal interpreter with variable initial counters suffices. No complexity bound on the size of the rational encoding is needed.

We first show how to impose local *linear* restrictions on unreported probabilities by guarded two-probe laws. We then force an exact counter computation with those restrictions. All mathematical variables in the reduction are shorthand for events in a candidate device. The input target itself is a finite conditional graph.

<!-- page -->

## A2. A finite language for a local constraint

A position is an input prefix $W^i Q^j$, $i,j\ge0$. Its public type is root, another time position ($j=0$), or auxiliary ($j>0$). Both advances are silent. At any position we may specify finitely many scripts

$$ R_u,\quad \bar R_u,\quad [a],\quad R_v,\qquad a\in\{W,Q\}, $$

where the bracketed step can be omitted and $W$ comparisons use time positions only. Then stop. Associate a color in $\{0,1,2\}$ with each probe name at each position on each initial seed. Since undo restores the point, each script samples the actual pair there, or across that edge. A shared prefix always gives the same first outcome law. All legal input choices, including the choice of comparison after the first color, are available on every color branch.

At each position demand a triangle of palette probes $A,B,C$. On its edges and any required disequality demand the uniform law on the six ordered unequal pairs. On equalities demand the uniform diagonal. Enforce agreement of palettes across the relevant advances. A zero cell in these tables forbids that pair on every positive seed. In a witness one globally uniform random permutation of the three color names, chosen once, realizes every such law from any proper assignment. It costs a factor of at most six.

A bit $X$ differs from $C$, with $A$ meaning false and $B$ true. Its negation is another bit differing from it. Its probability is generally **not** prescribed. For the few bits of specified probability $r$, request $(A,X)$ with mass $(1-r)/3$ on each diagonal entry and $r/6$ on each off-diagonal entry. This forces the probability and is realized by the same global relabelling. Keep distinct names for different tasks, making local copies by equality as needed. A neighbor bit can be copied back by one cross-edge equality. These are comparisons of values on the same seed.

Every script is a short finite branch of the public guard. The next conditional probabilities are obtained by dividing the pair table by $1/3$. Single outcomes for silent steps have probability one. Thus the target has a nonnegative linear representation with at most one coordinate per public node, including prefix and first-color nodes. No hidden computation occurs in that representation.

<!-- page -->

## A3. Boolean and linear constraints

**Boolean step.** To implement $R(x,y,z)$ on three bits, make $u,v,z$ a triangle and require $u\ne x,\ v\ne y$. If $x=y$, this forces $z=x$. When $x\ne y$ either bit $z$ works, by assigning the other two colors to $u,v$ in a suitable order. This is exactly the relation that $z$ can be selected from $x,y$. Chain selections ending at true to enforce a disjunction. Negations and conjunctions of clauses now express any finite Boolean constraint on a seed. For a singleton clause pin its bit by equality. The new internal probes are only compared on prescribed edges.

**Linear step.** Consider finitely many nonnegative variables at each position, bounded by one, subject to rational linear equations and inequalities within a position or between it and its indicated successor. Variables need not be linked between positions except as specified. Use slack variables and clear denominators. Write each row as equal sums of unit-coefficient terms, repeating terms and using a unit variable for constants. Bounds are themselves rows. A slack is implemented on the smaller side by the difference of the two sums. Choose $\delta=1/(4K)$ where $K\ge1$ bounds the number of ordinary terms on either side of any cleared row. An original variable $x$ is represented by an event of mass $\delta x$. Pin the unit event at $\delta$. A prescribed input value can be pinned directly at its scaled probability.

To equate the masses of two small events $E,D$, require one common filler $J$ disjoint from both, and pin both unions $E\cup J,D\cup J$ to $1/2$. For each sum take separate equal-mass copies of its terms, pairwise disjoint within that sum. Form their union and equate the two union masses by another filler. The Boolean step enforces the set operations, including disjointness. All auxiliary variables are local. Necessity follows by ordinary addition of probabilities.

Conversely, on a finite system of locations with rational values, use a common uniform grid fine enough for every mass and $1/2$. Choose any subsets for the original events. Allocate the copies consecutively on each side. Each side has mass at most $1/4$ for a satisfying assignment, including any required slack. Two equal masses $b\le1/4$ leave at least $1-2b$ outside their union, enough for a filler of mass $1/2-b$. Fill independently for different comparisons. Thus simultaneous constraints impose no unintended coupling.

<!-- page -->

## A4. An infinite list of tests from one auxiliary loop

The compiler works on a finite permutation arrangement carrying rational solutions for all obligations at each location. A location can recur under different public types. Use the same variable probes throughout. Give each constraint its own helper names. Require the auxiliary tests everywhere, add the time tests at time positions and add entry tests at the root. Thus every return from $Q$ finds its tests even at a time position, and a time return to the root finds all time tests. Take the product of the location, grid and six relabellings. The advances move only the location. The probes in this witness can be identity permutations with the specified colors, and their inverses silent identities. The preparation chooses the grid point and relabelling at the root. The converse needs no grid assumption. On any proposed device take the probabilities of the Boolean events at each prefix under the original preparation. They satisfy the compiled equations, including copies from successors, whatever the actual probe permutations.

**The tangent test.** At a time position take a triple $z=(t,x,y)$ in $[0,1]^3$. It is checked along the auxiliary ray by imposing at every $Q$ position including its origin
$$ t'=t,\qquad G_1(z)\ge0,\qquad
G_s(z)\ \ge\ \tfrac14 G_{2s}(z')\quad(s=0,1/2), $$
where prime means the next $Q$ position and
$$G_s(t,x,y)=y-2sx+s^2t.$$
These are rational linear constraints at fixed $s$. The difference in the last test is affine in $s$ since $t'=t$. Hence it is nonnegative throughout $[0,1/2]$. Iterating from $s=2^{-n}$ yields
$$G_{2^{-n}}(z_0)\ge 4^{-n}G_1(z_n)\ge0\qquad(n\ge0).$$
There is no appeal to a limiting real precision. Any violation has a finite checking depth.

Write $C_n=(1,2^{-n},4^{-n})$. Starting at $C_n$, use the cycle $C_n,C_{n-1},\ldots,C_0$ then back to $C_n$. Steps with positive index give equality in the transport inequalities. From $C_0$ back to $C_n$ the tests at $0,1/2$ hold since $1\ge4^{-n}/4$ and $1/4\ge(1-2^{-n})^2/4$. The zero triple may stay fixed. Several tracks at one time position can use the common multiple of their cycle lengths. No equality between $Q$ phases at different times is required.

<!-- page -->

## A5. The forced computation

At every time position put a nonnegative control vector summing to one and an edge variable $b_e$ per program edge. Outgoing sums are the current control and incoming sums are the next control along $W$. Add one edge from halt back to entry. The root control is entry. For each counter keep $x,y$ with a tangent test on $(1,x,y)$. At entry initialize them to $2^{-n},4^{-n}$ for its supplied natural $n$. This can use two pinned variables at every time and a gated equality at entry, so only the two probabilities change with $n$.

For an increment prescribe $(x',y')=(x/2,y/4)$ along the time edge. For a decrement prescribe $(2x,4y)$. Unchanged counters copy. A reset edge can simply rely on entry initialization. Gate each equality on its edge mass being one. For example for a difference $D$ require $-5(1-b_e)\le D\le5(1-b_e)$, vacuous at zero for these bounded expressions. Use the same convention with the entry coordinate for initialization.

At each tested decrement let $z$ be its zero-branch mass, $b$ its positive-branch mass. Impose
$$x\le1-b/2,\qquad (1-z,x-z,y-z)\text{ passes the tangent test}.$$
Use separate auxiliary tracks for all these tests, even at inactive instructions. If the actual counter is zero then $x=1$ forces $b=0$. For a positive counter $n$ put $s=2^{-n}$. The residual has
$$G_s(1-z,x-z,y-z)=-z(1-s)^2.$$
It must be nonnegative, so $z=0$. Inactive tests have both masses zero. Starting from the pure entry, induction now forces a single program edge and exactly the encoded next counters at every step. Fractional routing cannot simulate a false zero. The unused residual tests start at $C_n$ or at the zero triple, so the construction in A4 applies to every valid step.

Include one elapsed counter incremented on every ordinary edge and reset to zero at entry. This track is useful even when the physical clock is allowed to be infinite. All equations have a fixed finite list of coefficients independent of the initial counter integers, apart from the specified pinned probabilities.

<!-- page -->

## A6. Termination and support

If the program halts, make a time cycle from entry through halt and back. At each time attach its own finite $Q$ cycle through that time as in A4. Extend $W$ by fixing all strictly auxiliary locations. Its only legal edges here are at time positions. All required values are rational. The grid construction therefore gives a finite device with the declared inverse pairs.

If the program never halts, $W$ cannot be a finite permutation, since a positive power would restore the pure entry. More strongly, the elapsed event at time $i$ has probability $\delta 2^{-i}$. A fixed list of $k$ positive seeds can supply at most $2^k$ different subset sums, even allowing infinitely many internal locations. No such list exists. For any prescribed finite horizon, however, use just the required prefix of the true computation, attach checking cycles and close the time path past the last required step. No test crossing that boundary is required. Consequently even the negative instances produced here have feasible finite truncations at every depth.

This is an effective reduction of halting. A fixed interpreter gives a fixed guard, letters and linear dimension bound. If constant exact rank is desired as a parameter, taking a maximum of a proposed computable bound over the finitely many smaller ranks suffices for the contradiction. The construction also works from blank counters with the initialization compiled into the program. Then the list of instructions can grow, and a fixed bound on row width can be obtained using binary partial sums with bounded intermediate values.

**Why this defeats a seed cutoff.** On the constructed finite conditional graphs, [Theorem 04.5](../04/COMPLETION.md) decides finite realization for a proposed cap on preparation support. At each simultaneous location one color per seed must satisfy all surviving subsets and all inverse equations. Enumerate the required subset-mass equalities, solve their linear constraints and test balanced transports. Thus any computable upper bound on the minimum support of feasible inputs would decide halting. A finite physical-size cutoff fails as well. Enumerating sizes and checking equality by the guarded row-span test semi-decides positive instances. With the reduction, the problem is recursively enumerable complete.

Even disregarding the transport theorem, elapsed probabilities on a halting run give a direct proof. The $T+1$ distinct times through halt require $T+1\le2^k$. A computable support bound on positive inputs would bound the running time of every halting instance. Simulating up to that bound would decide halting.

<!-- page -->

## A7. An exact structural criterion without a cutoff

There is another useful way to state the remaining infinite condition. Use a finite permutation action of the letters with a distinguished origin, respecting each declared inverse. Call its reachable points positions. Consider all deterministic color tables on pairs (position, letter), where the color is an emitted outcome. For each table and each prescribed legal transcript, evaluate its indicator by following the **input** word and testing all its emissions. The position after a prefix is shared by every table. Retain all prescribed cylinder rows, including zero-probability next branches on legal actions.

**Theorem 05.2.** A finite closed realization exists iff for some such pointed action the vector of cylinder probabilities belongs to the convex hull of these indicator columns. The smallest number of positive columns over all these problems is exactly the least seed count. Equivalently, on some action every finite real linear combination of cylinder probabilities lies below the largest corresponding deterministic score. Negative coefficients are allowed.

**Proof.** Move the ordered tuple of all prepared points together under every input permutation. Its finite orbit is the required action, including mathematical extensions off the menu. Each coordinate supplies a table, weighted by its initial probability. In the other direction keep the table index and move the position. This realizes every cylinder with that number of initial atoms. A failed convex-hull test already fails on finitely many rows by compactness of the finite weight simplex. Finite-dimensional separation then supplies the score. For a fixed action, deterministic rows and the target are rational linear systems, so guarded span closure on their direct sum reduces testing to finitely many equations.

A feasible action with $d$ points and $k$ positive tables gives at most $kd$ physical states. The true minimum allows coincidences between the represented points, subject to identical outputs and partial injections in both directions as in Report 04. The number of positions in the tuple action can exceed the device size. No bound on its search follows from the convex-hull test.

The construction is for the declared exact classical interface. It gives no negative decision result for an experiment missing the inverse equations, an observer with access to an external clock, a terminal sampler with fresh randomness, a coherent quantum register or a fixed nonzero tolerance.
