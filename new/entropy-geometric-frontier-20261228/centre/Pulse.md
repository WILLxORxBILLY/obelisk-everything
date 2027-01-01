# The exact reusable optimum and its trigger

## Full future on the same 512 labels

Here the installed operation advances one phase. It never interchanges names. This is a separate continuation from taking another letter within one attached route. For a stable record, equality at an offset implies equality at that offset everywhere by repeated advance. The offsets preserving every value form a subgroup. Thus stable partitions are exactly residues modulo $p\mid512$. An initial record of period $p_0$ permits exactly $p$ divisible by $p_0$. For any supplied positive credits the joint absolute entropy optimum exists under a budget $k$ precisely when one such $p$ has zero global bias, every residue has absolute bias $1/\sqrt2$ and no old value contains more than $k$ distinct residues. This tests all stable refinements, with a construction by local residue indexing. Holding only, or specifying an external phase instead of a deterministic update from the retained state, changes the problem.

Under the archived lap the coarsest nonconstant partition is parity, with sign totals $-20,20$. Refinement cannot increase $U$ or $C$. The bound $U\le4071/4096$ is attained only at parity among the nonconstant stable partitions. Indeed the four totals modulo four are $0,0,-20,20$, so every further stable split changes the means. This proves strictness for $C$ too. With any additional positive credits **even support** forbids cellwise balance for $p\ge64$, because three classes are already pure at 64. At $p\le32$ every class is mixed.

The signed gate and the reversible history give distinct ways of forgetting at cut six on the [same attached routes](../rollback/Charge.md). The signed future state uses the comparison bits of masks $3,32$, the unlabelled undo state uses $1,2,32$. The former has sign counts $(70,70)$ and $(58,58)$ each twice. The latter has $(38,34),(32,36),(30,26),(28,32)$ each twice. All twelve cells give `force` free. Undo costs a bit over the signed state and reduces $U$ to $42671/42840$. The least sign collision is $(0,27)$ in both. The seventh signed cut adds mask 16 and fixes mask 51 by XOR. Exact undo also fixes it. Thus the calibrated squared radius drops from $16/21$ or $1199351/1574370$ to $36/49$.

Repeating this whole experiment one phase later is a stronger contract. The first collisions of the next records occur at $(0,7)$ and $(0,8)$ respectively. Inclusive windows of lengths 7 and 3 suffice to learn the current sign. Full phase alignment takes 9 and 5. The largest supplements over the one-step records have 140 and 72 symbols respectively. Both final partitions have 512 states and zero hidden sign. A blank grade endpoint alone stays blank under whole-phase advance. The same endpoint under a menu of guarded letter actions has its own future, as shown in [the signed calculation](hinge/Hinge.md).

## Classification without a linear restriction

Let the instantaneous public record be **any** function of the six taps. Form the graph on the 64 attained profiles joining $x_i$ to $x_{i+256}$. Factoring through components is necessary and sufficient for the record to have period dividing 256. The [computed components](law.json) have 32, 12 and 20 marks with 416, 36 and 60 occurrences and sign counts $(208,208),(10,26),(38,22)$. Replacing 256 by 128 makes this graph connected. These checks use union of endpoints for each of 512 edges. Relabelling by least representative leaves the partition unchanged.

Hence exactly four nonconstant partitions up to relabelling, the three binary cuts and the three-way distinction, have any proper future quotient. All four have period 256. Every other nonconstant function has period 512. Mask 45 isolates the large component and is the only nonzero linear mask with proper quotient. In the four-exception class the future pairs are the same 64 double positives, 64 double negatives and 128 split. Thus $d=0,r^2=U=C=1/2$. This is **the lower chord** at the equilibrium radius. The gap from the upper sum bound is $f(1/2)-1/2>0$. No entropy interpretation was required to identify these classes.

## Which joint score actually wins

Allow any reusable partition of a single active address. The ten divisors exhaust the choices. Exact bounds in [the census](law.json) give
$$
 (S+C)_{128}=g(\sqrt{25/32})+25/32
 >g(\sqrt{1/2})+1/2=(S+C)_{256}.
$$
At 128 the 100 fair and 28 pure classes give $U=C=25/32$. The two scores are $1.10093822661\ldots$ and $1.10087603669\ldots$. Every other score is smaller. This is an optimum of $S+C$ over stable phase records, distinct from the conditional optimum at the blank reading.

If all eight active names are retained and can have different stable partitions, form the historical spectral entropy **once** from the pooled $U$. At zero depth the winning multiset has six mod-64 and two mod-512 records with $r^2=345/512$. Including all the flat names with their original credits the unique winning multiset instead resolves all eight addresses completely, giving $r^2=36/49$ and $C=0$. This does not maximize the conditional entropy or preserve the crossing. [The exhaustive bound](construct.json) checks all $\binom{17}{8}=24310$ multisets in each contract. No preference functional or choice of assignment is a primitive.

**Error certificate.** For every rational $x$ in the score comparisons, [integer bounds](bounds.py) enclose $f(x)$ by iterating powers with outward floor and ceiling at scale $10^{27}$. Use 60 terms of the series. After term $J$ the omitted sum before division by $\ln2$ is at most
$$
 x^{J+1}/((1-x)(2J+2)(2J+1)).
$$
Endpoints are exact. The log denominator uses $2\operatorname{atanh}(1/3)$ with 40 terms and geometric tail less than $3/3^{81}$. The best lower endpoint exceeds every rival upper endpoint in each search. The [2,625 grid entries](grid.csv) certify the separate directional inventory comparison.

## Minimal additional access without an answer table

No instantaneous six-tap reading generates the winning 128 partition. Two adjacent six-tap words suffice. Set $x=x_i,y=x_{i+1}$ and write bit numbers from zero. The unique minimum sensor set among coordinate subsets is
$$
 x_0,x_1,x_3,x_5,y_2,y_3,y_5 .
$$
For any subset, identify its observed keys at $i$ and $i+128$. A reading with period exactly 128 exists iff positions separated by 64 lie in distinct components somewhere. Necessity follows by invariance, sufficiency by a component indicator. The [finite check](construct.py) scans all 3,302 subsets of size at most seven. Only mask 2859 in $x+64y$ passes. Its two components contain 4 and 508 phases. The exceptional residues are $125$ modulo 128, with masked keys $41,778,2088,2827$.

These keys form an affine plane in seven bits. With addition modulo two its indicator is
$$
 x_3(x_1+x_5)(x_3+x_1+y_2)(x_3+x_1+y_3)(x_0+x_1+y_5).
$$
Indeed the first factor must be one and the five independent equations have just those four solutions. The formula uses four `change` nodes, no external constant and no lookup in the implementation. On this minimum sensor set the 99 square-free monomials through degree four including the unit have rank 99, and appending the trigger raises rank to 100 by binary elimination. Its complement has the same obstruction. Every circuit with $c$ products has degree at most $c+1$. Replace the first product by an independent variable and use induction, then substitute the quadratic once per multilinear monomial. Thus four products are necessary even with shared nodes. This optimum concerns generating a nonconstant exact-period signal on the minimum wires. It does not price loading a residue from scratch.

With all twelve sensors the minimum degree is instead three. The spaces through degree 1, 2 and 3 have attained ranks 13, 79 and 266. Their subspaces invariant by shift 128 have dimensions 1, 1 and 2 including constants. To verify, form each monomial column as a 512-bit vector $z$ and subtract the rank of the difference columns $z+\operatorname{shift}_{128}z$ from the attained rank. At degree three the second direction is the indicator of residue 55 up to complement. The [monomial certificate](construct.json) gives an explicit realization. Additive and sensor budgets differ.

The [pulse](native/Pulse.obl) is a signal, not a self-updating residue. The [native factor](native/Factor.obl) compiles its 128 rotations. The quotient map commutes with advance and the bit agrees at every phase. A known start can use a cyclic register. Synchronizing by seeing the trigger takes at most 127 consecutive readings counting the first, because absence throughout 127 leaves one possible alignment and 126 blanks leave two. The next-phase probes must be acquired or retained across a step. The construction cannot manufacture simultaneous access, a reset or a physical copy of the raw phase.
