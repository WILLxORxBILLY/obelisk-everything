# How much can exclusion read?

[Report 11](REPORT.md) · [Lean transcript lemma](Trace.lean) · [Original shared products](../../Algorithm.lean) · [Universal circuit convention](../exclusion/PROMISES.md) · [Earlier oracle comparison](../propose/ORACLES.md)

## A1. The two budgets

Here is a sharp **resource** obstruction for fully given circuit descriptions. It even allows arbitrary linear combinations of **all** their bits, independent of wiring or locality. It does not bound polynomial time on an unrestricted Turing machine.

Take $n,p,B\ge1$, $2B<2^n$. The source is a disclosed total binary circuit on $n$ raw seed bits with at most $B$ wrong outputs. Write $P$ for a syntax budget and $Q$ for a seed budget. Permit arbitrary adaptive computation subject to these charges.

* Read an affine bit over the binary field of the whole serialization, at charge one in $P$. Thus a bank of $s$ products with $w$ affine outputs is allowed for $s+w$. Read one operand per product, substitute its value so the product becomes affine, and finally read the outputs. The decoder on the readings is unrestricted. One may use more than one bank. Addresses or query descriptions chosen using these readings are free.
* At charge one in $Q$ evaluate the source on one seed, obtaining the output bit. Internal wires or a free copy of the full witness are not part of this reading.
* A deterministic controller may also call any number of exclusion problems, even **binary** exclusion. Give each target its own tape and the same two sorts of access. Charge the worst budget for **one** target tape, summed over the calls along the controller path, including the controller's own readings. An individual target tape can adapt to its readings. A target cannot recursively call exclusion. The target description is fixed from the transcript and public parameters, with the allowed accesses as input gates. Arbitrary uncharged dependence of the description or its identity on the source would already reveal syntax. Identical queries can be cached. The procedure must tolerate every consistent selection of valid answers, with arbitrary values off promise.

These are tests of a proposed reduction, with charges external to Obelisk. They include nonuniform decision trees. All paths have bounded length. The public template and lengths are known. Bits varying between instances must be accounted for, even if used in preprocessing. In particular a call passing the whole source to a genuine syntax-inspecting implementation may use more resources than this interface.

**Theorem A.** There is one explicit family on which $P\le p$ and $Q\le B$ are jointly insufficient for either

1. a zero-error procedure without exclusion, even one needing merely a positive probability of success on each input, or
2. a deterministic decision procedure using the above exclusion calls.

With $P=p+1,Q=0$, deterministic recovery works. With $P=0,Q=B+1$, zero-error recovery and deterministic recovery using binary exclusion work if $2B(B+1)\le2^n$. This proves an exact rectangular boundary in that range, even for the two strongest indicated interfaces. For the second upper bound the work need only be polynomial in this family's disclosed size. A single $D_m$ call for $m>1$ need not recover a binary answer.

## A2. The actual syntax

Encode a bit by $\operatorname{IP}_h(u,v)=\bigoplus_{i=1}^h u_i v_i$, on a separate block of $2h$ **description choices**. Encode a background bit $b$ with $h=p$. Use $B$ slots with one flag $e_j$ and an $n$-bit address $a_j$ each, every bit with $h=p+1$. The circuit computes
$$
 f(x)=b\oplus\bigoplus_{j=1}^B e_j [x=a_j].
$$
Slots may repeat. At most $B$ seeds differ from $b$. To match the strict rare promise take $B<2^{\lfloor n^\gamma\rfloor}$. For instance $p=B=n$ works eventually at every fixed positive power.

Use constant wires 0 and 1 from the [original serialization](../replace/examples.py). Generate each choice by a NOT referencing the opposite constant. Every bit of this gate reference is constant or affine in that choice. All other references are fixed. Thus an affine reading on **any positions** of the whole source is affine in the physical choices, which are themselves directly readable by selecting a differing reference bit and adjusting a constant. The tagged CNF also has exactly this property on its entire serialization. The choices cost syntax bits, not random bits. The NOT references generate fixed constants for each disclosed instance.

Set $G=p+(p+1)B(n+1)$. There are $G$ bit products in the encoders and $nB$ additional conjunctions for gated matches. The inner products use $G-1-B(n+1)$ XORs, equality uses $nB$, and the final parity uses $B$, in total $G-1$. Expand XOR by the three AND, four NOT template in [Bank.xor](../replace/examples.py). The exact counts are
$$
 A=4G+nB-3,\qquad T=6G+nB-4.
$$
This includes $2G$ initial NOTs and $nB$ negations of differences. With $V=n+3+A+T$, $w=\lceil\log_2(V-1)\rceil$, $g(t)=2\lfloor\log_2 t\rfloor+1$, the raw bit length is
$$
 H=g(n+1)+g(A+1)+g(T+1)+g(2)+A+T+(2A+T+2)w.
$$
The CNF has $c_i=(3,2A+2T+2,A)$ clauses at lengths $i=1,2,3$, $c=\sum c_i$ in total, and length
$$
 g(V)+1+g(c+1)+\sum_i c_i\big(g(i+1)+i(1+\lceil\log_2 V\rceil)\big).
$$
For a fixed description, all encoded attributes are constants. As a seed function the displayed bank needs at most $nB$ paid products and constant folding can reduce this. This differs from paying for computation **on the description**. No lower bound on optimal seed multiplication cost follows.

## A3. Why the syntax survives the readings

For every linear character indexed by $(a,c)$, the normalized signed sum of the inner product phase times that character is
$$
 2^{-2h}\sum_{u,v}(-1)^{u\cdot v+a\cdot u+c\cdot v}
 = 2^{-h}(-1)^{a\cdot c}.
$$
Sum over $v$ first. On a nonempty affine slice of codimension $d$, the bias of the bit is the sum over the $2^d$ normal characters of these coefficients with signs from the offset, by the indicator expansion. Its magnitude is at most $2^{d-h}$. Thus both values remain when $d<h$. Even at $d=h$, **zero is always possible**, since the constant character contributes positive $2^{-h}$ and the total is strictly greater than $-1$. Setting $u=0$ shows that one can disappear.

These conclusions hold simultaneously in the required direction under **mixed** affine equations. From any solution, vary one block at a time in the kernel of its columns in the equations. Its own slice has codimension at most the number of readings. The independent variations add to a kernel vector. Thus after at most $p$ consistent affine readings the slots can be set arbitrarily, and the background can still be zero. Both backgrounds remain below $p$ readings. After $p$ readings both remain if the affine transcript was taken in a background-one world.

In particular, alongside such a slice one can impose **any** table of at most $B$ distinct seed answers. For each desired disagreement with the chosen background, turn on a slot at that seed and leave all other slots off. A full path including adaptive probes is preserved by reproducing its readings.

For a zero-error procedure take a successful tape in a background-one world. The preceding lemma completes its entire path with background zero. This would be an error on a promised input. Reading the $p$ first-side bits of the background block and then the appropriate one affine combination of the second side proves the syntax upper bound. For the other upper bound inspect $B+1$ distinct fixed seeds under a uniform common translation. Return the bit only if unanimous. At least one vote is correct and a union bound on hitting any error is $B(B+1)/2^n$. This gives a legal binary target at the stated threshold. Its omitted bit determines the answer. For direct deterministic evaluations alone the familiar sharp bound is $2B+1$, by balanced replies and majority.

## A4. Why adaptive exclusion does not bypass it

The key is that a **single nonblank trace** can fix an allowed answer. At any previously unasked target, choose a legal completion of the current constraints if one exists and take one nonblank target tape. Keep its readings and exclude any colour different from the observed colour. On every later completion for which the target is legal this trace forces that colour. On an illegal completion the chosen reply remains allowed. If no legal completion exists choose a default. The adversary is mathematical and need not decide legality efficiently. Repeated descriptions receive the cached reply. This gives one consistent extension per final world.

Here are details at the sharp endpoint $p$, where an asymmetry matters. Until a split, maintain a common consistent affine system and common partial table, with both backgrounds available. On a direct reading use any completion with background one. On a target prefer a legal background-one completion if available. Its retained readings keep both backgrounds by §A3. If only background zero has a legal completion, use that trace. Below $p$ retained affine equations this still leaves both. If that last trace at $p$ equations eliminates background one, retain the new affine system for zero and the **previous** system for one. The new reply is allowed for every earlier background-one completion since that question was illegal on all of them. Keep the enlarged table on both sides. Arbitrary table extensions through $B$ are still possible on both by §A3.

After such a split no more syntax readings can occur on the charged path. Direct table answers can be identical. Any nonblank trace chosen from either legal side now uses only table entries and is reproducible on the other side with the extended common table. If neither side has a legal completion, default. Induction leaves two inputs with opposite required answers and the same entire controller transcript. This proves the second lower bound. [Trace.lean](Trace.lean) proves the one-row lemma and abstract adaptive induction under a continuation invariant. The affine calculation, two-system invariant, caching and their application are written here.

**Scope.** This bound survives arbitrary global affine preprocessing within budget, arbitrary free decoding and unrestricted tape counts of the targets. It breaks with one further affine reading. In particular the family is easy in polynomial time. A compiler may inspect more syntax, compute its own subroutine on its own code, or exploit more structure of a specific implementation. This is a lower bound for the indicated access model only.

## A5. An unconditional limit for one level of oracle calls

There exist an oracle $A$ and a **single total extension** $G$ solving binary exclusion on all disclosed $A$-circuits such that
$$
 \mathrm{prBPP}^{A}\not\subseteq\mathrm{prP}^{A\oplus G}.
$$
In fact a unary language suffices. One can simultaneously give extensions for every fixed alphabet. This consequence uses the trace argument alone. It gives the failed one-level search situation of [Report 08 §4](../propose/ORACLES.md#4-how-far-the-converse-goes) directly for specially built oracles without its intermediate-index premise.

Use the bits of $A$ of length $n$ as an almost-constant table. At large lengths require at most $B_n=2^{\lfloor\sqrt n\rfloor}-1$ deviations, with all small lengths constant. The unary answer is its majority. A single uniform length-$n$ probe decides it with bounded error. Answer nonunary inputs negatively. Enumerate deterministic polynomially clocked machines with both oracles. At each stage start with all $A$ bits through a finite cutoff fixed, plus finitely many cached $G$ values whose correctness cannot be spoiled. Choose $n$ above the cutoff with $B_n$ larger than a polynomial bound on the stage machine's direct probes plus the sum of the maximum numbers of $A$ gates per queried circuit. Such a polynomial exists by the explicit wires and query clock. Fix every other still-free length potentially relevant to the run to zero. A cutoff at the maximum of $n$ and the clock plus fixed parsing overhead suffices by the [explicit oracle gate convention](../propose/ORACLES.md#11-representation).

Run on $1^n$. Freeze direct length-$n$ answers as needed. For a new well-formed exclusion query take any legal completion if one exists, keep one nonblank trace, and cache a permitted reply as in §A4. Malformed questions get a fixed reply. At most $B_n$ length-$n$ locations are ever frozen. Complete all remaining locations with the bit opposite the decision. Every cached reply remains legal whenever required. Commit the finite cutoff and proceed. At the limit fill any still missing extension values consistently. The language defeats every clock. For multiple alphabets tag queries by the alphabet in a fixed explicit format and use the same one-row proof.

This construction separates **two interfaces**. $G$ answers questions about $A$-circuits. It is not promised to solve questions about circuits that can query $G$. Thus it does **not** establish $D_1^{A\oplus G}$ or refute Fortnow's implication, even relativized. A nested target may depend on an off-promise child answer. An arbitrary answer requested by the parent need not itself have a short persistent trace. Nor does the result separate ordinary classes with fully disclosed Boolean gates. These distinctions are essential for the question asked.
