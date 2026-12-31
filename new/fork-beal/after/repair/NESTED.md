# Two levels with a bound on nested calls

[Report 11, A5](../pure/ACCESS.md#a5-an-unconditional-limit-for-one-level-of-oracle-calls) · [Earlier oracle conventions](../propose/ORACLES.md) · [The implementation question](../pure/LEAKAGE.md)

## N1. Result and scope

There are oracles $A,G_1,G_2$ and one unary language $L$ with the following properties.

* One uniformly random length-$n$ query to $A$ suffices for bounded-error decision of $L$ at $1^n$. For any fixed rational $0<\gamma<1$ chosen in the construction the number of incorrect tapes is less than $2^{\lfloor n^\gamma\rfloor}$.
* $G_1$ is a single total solution to binary exclusion on all disclosed $A$-circuits. $G_2$ is a single total solution on all disclosed $(A\oplus G_1)$-circuits. Both are correct on every legal input. Even off-promise answers are consistent on repeats.
* No polynomially clocked deterministic machine with all three oracles decides $L$ if the **sum** of the numbers of $G_1$ gates inside its $G_2$ questions, on each run on $1^n$, is $o(n^\gamma/\log(n+2))$. This includes arbitrary polynomial numbers of direct $A,G_1$ queries and of $G_2$ questions with zero such gates. For tagged variable queries count each gate that could request $G_1$ as one. Malformed queries are answered by a fixed default.

Here the little-oh condition can even be imposed only on the actual oracle runs. A polynomial number of nested calls of arbitrary degree is outside the bound. The proof handles child questions which are all blank, have mixed colours, or fail density, with arbitrary data-dependent child descriptions. It constructs one adverse pair of extensions. Other choices may have different computational power. Binary colour prediction and exclusion differ by a complement, so throughout the proof store a predicted bit. The construction extends to any fixed finite palettes by predicting a legal colour and excluding its cyclic successor, with a fixed factor in the count below.

This is a **written relativized obstruction** about a bounded use of nesting. It does not prove $D_1^{A\oplus G_1\oplus G_2}$, which would require solving problems about all three oracles. It places no restriction on a program using its own full syntax in the ordinary setting.

## N2. Menu for the first extension

At a finite stage only the length-$n$ table of $A$ varies. Denote its $2^n$ locations by $X$. Fix all other bits needed in the stage. For a first-level question $Q$, each nonblank tape evaluated to a bit $b$ gives a partial table $t$ of at most $w$ addressed locations and values sufficient to reproduce that computation, where $w\ge1$ bounds the gate counts in all relevant queries. Collect every such trace over **all** binary tables, irrespective of legality and of any decisions so far at this stage. Each trace on its own guarantees the tape output $b$ under every extension, by induction through the gates.

For a complete provisional table $y$, let $D_y(t)$ be the locations where $t$ disagrees with $y$. Define $p_b(Q,y)$ as follows.

* It is infinity if a $b$-trace has empty disagreement set.
* Otherwise it is the largest number of $b$-traces whose disagreement sets are pairwise disjoint, zero if there are no such traces.

Write $C_b(Q,y)$ for the minimum number of locations that, when fixed to their $y$-values, conflict with **every** $b$-trace. Set it to infinity if there is an empty disagreement set. For finite $p_b$, take the union of the disagreement sets in a maximum packing. Every other disagreement set meets this union, so $C_b\le w p_b$.

**Use a slack menu.** Set $W=w^4$. Permit prediction $b$ whenever
$$
 p_b=\infty\quad\text{or}\quad C_{1-b}\le W p_b .
$$
At least one bit is permitted, since a maximizer of $p_b$ works. On a legal query the common colour has infinite packing and the other bit is forbidden since the common colour cannot be blocked. For a fixed larger alphabet replace $C_{1-b}$ by the maximum of $C_c$ over $c\ne b$.

Two certificates are useful. Retaining a nonblank witness makes $p_b$ infinite. Alternatively, for finite $p_b$, retain a blocker of the opposite traces and the **full domains** of $p_b$ packed traces at their original $y$-values. Every completion has at most the same blocker size and at least the retained packing number, because the disagreement sets of those traces are unchanged. The answer stays permitted even though the witnesses in the packing need not themselves occur at $y$. Merely blocking opposite traces would not ensure membership in a menu computed from all original traces.

The menu for a given complete table uses the original trace collections throughout the stage. Recomputing them only over completions of new partial assignments could invalidate earlier assertions about impossible parent computations.

## N3. Simultaneously retaining one parent tape

Fix a provisional $y$ and choices from the menu. Consider one tape of a second-level circuit. Include its direct length-$n$ readings and the previously retained table entries in a set $T$ fixed to $y$, and discard child questions whose answers were previously locked. Ignore malformed and already fixed shorter queries as well. There are at most $h$ distinct new first-level questions on the tape. Let $K=2w(h+1)^2$.

**Small packings.** While some requested child prediction $b$ has $p_b\le |T|+K$, apply the second certificate in N2. Add to $T$ the blocker locations and packed domains, keeping their values at $y$. This locks the prediction under all future completions. Each such step increases $|T|+K$ by at most a factor $D=1+W+w$. For a fixed alphabet of size $a$ use $D=1+(a-1)W+w$.

**Remaining packings.** For each remaining requested prediction there are $K$ traces with disjoint disagreement sets avoiding $T$. At most $|T|$ elements of a packing were disqualified. For an infinite packing value just repeat one trace with empty disagreement set $K$ times. Independently select one candidate for each remaining question. For an ordered pair of distinct questions the chance that the first selected disagreement set meets the second selected trace's entire domain is at most $w/K$, conditioning on the second choice. A conflict of two selected partial tables requires such an intersection in one direction, because one value must differ from $y$. The sum over ordered pairs is at most $h(h-1)w/K<1$. Thus some selection is jointly consistent, and it is also consistent with $T$.

Retain all selected partial tables, possibly changing $y$ outside $T$. They lock their predictions using actual nonblank witnesses. All new child answers are now permitted independently on every future completion. Keep these answers fixed. The original parent tape follows the same adaptive computation because its own direct readings and all its requested child answers have been retained. With $t$ entries before the direct readings, the new size is bounded by
$$
             D^h(t+w+K)+hw .
$$
This procedure does not require any legality assumption on the child calls. The interesting case is a prediction obtained at an entirely blank child, where there need not have been a child witness on the provisional table.

## N4. Diagonal run

Fix for each enumerated machine an integer polynomial bound $w=w(n)$, at least $n$ and at least two, on the clock and on all oracle query lengths including the explicit descriptions, counting direct and embedded gate arities. The entire stage for this machine uses these same $w,W=w^4$ and has cutoff $w$, irrespective of which path is taken. As in [the explicit format](../propose/ORACLES.md#11-representation), every question wire is written and costs bits. Use separate oracle ports or the tagged simulation with a fixed polynomial allowance. Start beyond all lengths fixed at earlier stages, keeping their answers. Fix all fresh lengths through the new cutoff except $n$ to zero in $A$. Previously answered short questions depend only on already fixed oracle data. This can be implemented by taking the same cutoff on the lengths of the three oracles, since the explicit description bounds all its query lengths.

Maintain a partial table and locked first-level answers allowed on every completion. A direct $A$ query retains one bit if necessary. For a fresh direct $G_1$ query choose a completion with some nonblank trace if one exists, retain that trace and answer its predicted bit. When no trace occurs on any remaining completion, use the following cheaper argument to avoid paying a large multiplicative factor per direct query.

**Direct blank calls.** Let $t$ be the number of retained locations and take any $y$ consistent with them. Those $t$ entries block all traces of either colour. Pick a bit $b$ of maximum packing $p_b$ at $y$, necessarily finite. If $p_b\ge\lceil t/W\rceil$, retain the domains of just $\lceil t/W\rceil$ packed traces at their $y$-values. This costs at most $w(t/W+1)$ additional locations. Every completion has $C_{1-b}\le t$ by the old entries and $W p_b\ge t$ by the newly protected packing. Otherwise $p_b<t/W$. Retain its full packing domains and a blocker of the opposite of size at most $w p_b$, using maximality of $p_b$ among colours. This costs less than $2wt/W$. The direct update therefore always satisfies $t'\le (1+2w/W)t+w$ in the binary case. In particular for $t=0$ and no possible trace, the menu already allows every answer. For a fixed alphabet of size $a$, use the bound $(1+aw/W)t+w$ and protect the blockers for all other colours.

A fresh $G_2$ question is handled as follows.

1. Search mathematically over all completions of the partial table and all simultaneous first-level choices from the menu respecting the locks. If no such pair has a nonblank parent tape, give a default. This stays valid because the possible pairs only shrink.
2. Otherwise select one such tape, apply N3 and predict the colour of the retained tape. Every future legal realization of the parent must have this colour. Cache all answers, including the newly locked child answers.

This finite existence argument has no efficiency requirement on the adversary. At all times every completion of the retained table has a consistent set of first-level choices. At the end any compatible choices preserve every earlier second-level prediction whenever that question is legal.

For an explicit cap set $B=2^{\lfloor n^\gamma\rfloor}-1$ and $K_*=2w(w+1)^2$. After at most $w$ controller steps and total nested gate count $H$, the number of retained table entries is at most
$$
                 8w(w+K_*+w^2+1)D^H .
$$
Indeed each step contributes at most $w+K_*+w^2+1$ inside its multiplicative bound. All direct factors together are at most $(1+2w/W)^w\le\exp(2/w^2)<8$. The same bound holds with $a$ in place of two once $w$ is large enough for the fixed alphabet. Direct calls and cached answers contribute zero to the exponent in the retention estimate. For the asymptotic statement take the largest integer $H_*$ for which this bound is at most $B$. For every fixed polynomial clock, at sufficiently large $n$ this includes $H=0$ and $H_*=\Omega(n^\gamma/\log(n+2))$. Count the syntactically charged nested gates when checking the cutoff, even when the proof saves work by caching.

If the next query would exceed $H_*$, stop before answering it. The already fixed transcript ensures this actual run will breach the cutoff regardless of further answers. Otherwise on completion fill every untouched location with the bit opposite the machine's decision. In the overflow case use zero. At most $B$ values disagree with the chosen bit, which is the majority. Take all small initial lengths constant to ensure bounded error uniformly. Finish the stage by filling unrestricted first-level values through the cutoff from the menu respecting all locks, then assigning every still-free second-level value through the cutoff consistently with its promise. No later stage can change the data used by these answers.

Enumerate all polynomially clocked machines **infinitely often** on fresh increasing lengths. For any machine meeting the little-oh restriction on the final oracle, all sufficiently late assigned stages for that machine finish without overflow. On those stages the output is wrong. Define $L$ on unary inputs by majority at the corresponding length and reject nonunary strings. This proves N1.

## N5. The remaining obstacle

The factor $D$ enters when an all-blank child has few disjoint changes available to either colour. Protecting the chosen prediction can consume up to $W+w$ previously uncommitted entries for each already protected entry plus the reserve. A long series of such protections can exhaust the exception budget in this proof. N1 alone gives no lower bound on the necessity of that growth. Thus N1 extends the single-level trace obstruction, while leaving unrestricted polynomial nesting and the ordinary implementation implication open.

## N6. Matching upper bound on the very same extensions

**Sharpened theorem.** In N1 we can require simultaneously
$$
 L\in\mathrm{prZPP}^{A\oplus G_1}
 \quad\text{and}\quad
 L\in\mathrm P^{A\oplus G_1\oplus G_2}
 \ \text{with one }G_2\text{ call using }O(n^\gamma/\log(n+2))\text{ inner gates}.
$$
The N1 lower bound persists for every deterministic polynomial clock. Thus the **order of growth** in the total nested gate count is tight for one fixed triple of oracles. This construction specifies how to fill the unlocked part of the first extension. Arbitrary extensions need not have this upper bound.

**Addressing convention.** To make the upper procedure uniform also between diagonal stages, place the table $H_n(x)$ at $A(1x)$ for $|x|=n$. Set $A(0\,1^n)$ to the activity indicator and all other unused bits to zero. Inactive tables are zero. For this variant N1's “length-$n$” query means $n$ address bits plus one tag. The bounded-error algorithm still makes just one query, to $H_n$ on a uniform seed. The deterministic upper algorithm first checks the activity bit and answers zero on inactive lengths. On an active stage the marker is fixed **before** the diagonal run. The only variable bits are the $2^n$ data cells. The marker discloses no data. Previous stages cannot have used this length because of the fresh cutoff. Choose the current polynomial bound $w$ large enough also to cover all encoded sizes of the upper procedure at $n$, and start its diagonal attempts at sufficiently large $n$ for this clock. This only changes constants in the $\Omega$ lower estimate.

**Child circuit.** Let $S,T$ be disjoint nonempty sets of addresses. For a reference bit $z$, a child $Q(S,T,z)$ has one tape per element of their union, with unused binary indices blank. On an address with value $z$ blank. At a disagreement output zero in $S$ and one in $T$. No other data cells are queried. Trace collections can use a dummy repeated address for padded tapes whose outputs are disabled. For a set $S$ on which all entries are $z$, its zero traces have singleton disagreement sets, one for each element of $S$. Thus $p_0=|S|$. When $T$ also agrees, $C_1=|T|$. When $T$ contains **any** disagreement there is a live one trace and $C_1=\infty$. In particular for $|T|\le W|S|$,
$$
 H_n|_S=z
 \quad\Longrightarrow\quad
 \big(0\ \text{is permitted as prediction}\ \Longleftrightarrow\ H_n|_T=z\big).
$$
The forward implication uses the special menu. A bare promise solver would be unconstrained on a child having just one rare nonblank tape. We never infer the reverse for an already locked answer. It only guarantees permission to choose zero on unlocked descriptions.

**One parent tape.** Let $k=\lfloor n^\gamma\rfloor$, $B=2^k-1$ and $L_0=2^k$ (here $L_0$ is a length). On a uniform $n$-bit seed $x$, take the ordered addresses $x\oplus i$, $0\le i<L_0$, using $n$-bit codes for $i$. Read $z=H_n(x)$. Starting at $s=1$, set
$$
 t=\min(ns,L_0-s),\quad S=\{x\oplus i:i<s\},\quad
 T=\{x\oplus i:s\le i<s+t\}.
$$
Ask $G_1$ for the prediction on $Q(S,T,z)$. Require zero and update $s\gets s+t$ until $s=L_0$. Use only the fixed number $u=\lceil k/\log_2(n+1)\rceil$ of gates. If any test fails blank the whole tape, otherwise emit $z$. Always decode prediction from the complemented exclusion reply if using exclusion bits externally. Induction from the first read proves every emitted bit is common to $L_0>B$ distinct addresses and hence is the true majority. This includes locked replies.

**Completing the oracle.** At N4's final step for the first level choose prediction zero whenever the menu permits it and the description is unlocked. Do this after filling the data table. No earlier second-level commitment depends on any specific such choice, since its chosen tape has its own locks or there was no possible tape. A direct query can lock at most one first-level description. Each new second-level answer can lock at most $w$ more. Thus there are at most $w(w+1)$ current locks. Earlier stages' descriptions have length less than $n$ and cannot coincide with the children, which explicitly reference an address of length $n+1$.

For fixed $n$ the children are encoded injectively in $(x,z,s)$ by retaining also the literal bits of those three fields as unused constant references in order, of fixed widths $n,1,n+1$. No earlier short description can alias them. At most $w(w+1)$ seeds can therefore visit any lock. A union bound over the $L_0$ translations gives
$$
  \Pr[\text{parent blanks}]\ \le\
  \frac{L_0 B+w(w+1)}{2^n}<\frac12
$$
at sufficiently large active lengths. Indeed if no slot is an error and no child is locked, every prediction is zero. The strict bound holds even though the polynomial $w$ varies by stage. For **each** enumerated clock choose the fresh $n$ so large that this actual inequality holds before the stage. Along with the original cutoff and small-arity requirements these are finite, eventually satisfied conditions. This gives a legal second-level query at every active length. It also supplies the clocked zero-error procedure with $A,G_1$ alone. All active $n$ are chosen large, and all other cases use the marker.

**Explicit costs.** There is no large lookup table in the query. Use $n$ seed wires for the index $i$, XOR with embedded bits of $x$, the tag, one $A$ gate of arity $n+1$, one comparison against $z$ and binary comparisons to printed $s,s+t$. Use $n+1$ bits for boundaries. The comparators scan the high bits with equality and order flags. Each bit uses a fixed constant number of gates. Including the unambiguous padding, each child has $O(n)$ gates and $O(n\log(n+2))$ bits in the explicit [oracle serialization](../propose/ORACLES.md#11-representation). Keep both constant references and the same wiring pattern at each variable position. A bit of the child stream is fixed or selected between two fixed bits by the parent input or the initial $z$ wire. The parent can therefore produce all child descriptions with $O(un\log(n+2))$ gates and the same order of reference occurrences, giving $O(un\log^2(n+2))$ bits. A fixed polynomial bound independent of the diagonalized clock suffices. If tags share a port, use typed ports or a fixed leading tag and count just the $G_1$-capable ports. The direct input read uses its own $A$ port. The number $u$ is computed by integer growth with saturation, with no floating-point convention. The first-level wires may be run in parallel after the initial reference bit.

## N7. Two sharp checks on the proof method

**Growth really can be exponential.** In N6 take $|T|=W|S|$ without truncation for $h$ gates, with $(1+W)^h\le 2^n$. On the all-zero table and prediction zero throughout, each child is blank and zero is permitted at equality. To preserve this particular parent tape and its replies on *every completion*, a table restriction must fix the entire final region of $(1+W)^h$ cells to zero. Otherwise flipping one uncommitted cell in that region either changes the reference bit or invalidates one of the menu choices. Conversely fixing exactly this region suffices for the child predictions to remain permitted. These circuits have the same small descriptions as above, since just the binary boundaries are printed. This explains the exponential scale of N3 for retaining specified tapes. It does not force an arbitrary adversary to select this tape.

**Why replace a literal maximum by a menu?** At the zero table let zero traces require the fourth bit to be one and one traces require any two of the first three to be one. Both packing numbers are one. Even if the first two bits stay zero and thus block all one traces, setting the third bit to one raises their packing to two. The old tie would no longer permit zero under a strict maximum rule. Furthermore if a first oracle always maximizes the packing, a known monochromatic region of size $s\ge2$ can test a new region of size up to $s-1$ **exactly**, by the child above. The new region is monochromatic in the same bit if and only if the prediction is zero. Otherwise one is forced by the live trace. From two equal probes repeated growth reaches size $B+1$ in $O(\log(B+2))$ steps if all trials succeed. This is a test of agreement on a selected region, not a deterministic method to find a suitable region. The menu in N2 gives the adversary freedom to decline the certification of some monochromatic regions.

[Lean](Nested.lean) checks the finite menu inequalities, preservation condition, step charge, union-bound arithmetic and propagation induction. [Finite controls](obstruction.py) test 32768 trace-family/table combinations, enumerate the two-choice failure and exhaust the growth examples. [Data](obstruction.json) · [Log](obstruction.log). In the scale table $w=n^2$ is an illustrative polynomial in the bound and the integer lower and upper indices bracket the cutoff by bit lengths. The value $-1$ denotes a vacuous budget. These controls do not instantiate the infinite oracle construction.
