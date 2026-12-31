# What a nearly exact capacity would buy

[Report 12](REPORT.md) · [One-slice construction](CAPACITY.md) · [Lean](Precision.lean) · [Exact sources](tight.json) · [Tests](tight.py) · [Log](tight.log)

## P1. Keep the original promise on both sides

Report 11 requires a missing dimension, not an optimal code for the leaked set. A tempting strategy would first pack the leaked prefixes into essentially the number of places suggested by the bound on their count. Here the precision matters.

Fix the square-root scale $n=k^2$, $q=4$, $r=\lfloor(n-k-2)/2\rfloor$, $h=2r$, $d=n-h$, $K=2^{k-1}$. Use the two-colour [G1 planted family](GRID.md#g1-a-fixed-implementation-already-tests-the-whole-search-problem) and its explicit two-tape wrapper on restrictions. All the relevant replies are determined by evaluating two tapes. A given $D_m$ solver can be used for the fallback if extending the wrapper to all inputs, with the same construction on a larger fixed alphabet by rounding $h$ to a multiple of the corresponding field width and padding the colour code. No oracle for an NP predicate is assumed.

Let $F$ be a disclosed Boolean circuit on $v\ge1$ bits with $t$ accepting assignments. Choose $k>v+1$ large enough that $h\ge k$. Among $h$-bit prefixes mark only those with their first $h-k$ bits zero. On the remaining $k$ bits use the following predicate.

* If the first bit is zero, mark exactly when the second bit is zero.
* If the first bit is one, mark when $F$ accepts the next $v$ bits. Ignore the remaining $k-v-1$ bits.

The actual source emits colour one exactly on a mark followed by the zero suffix of length $d$. Its prevailing colour is zero. The wrapper leaks on exactly the marks. Let $R=2^{k-1-v}$. Then
$$
 |E|=K/2+Rt,\qquad |E|\le3K/2<2^k,\qquad
 |E|\le K\ \Longleftrightarrow\ t\le 2^{v-1}.
$$
Both sides of this last equivalence stay within the strict original error budget. Padding costs $n-k$ literal checks and the two selector cases. If the input has $A$ ANDs and $T$ NOTs and references already remapped, the source can use exactly $A+n-k+3$ ANDs and $T+n-k+5$ NOTs, retaining unused wires. Use [the original bit formulas](../pure/ACCESS.md#a2-the-actual-syntax). For a circuit with explicitly listed gates and $v$ bounded by its length, $n$ polynomial in that length gives a polynomial-bit source. No chart indexed by its truth table is required.

## P2. Conditional barrier for packing under a public cap

Fix rational $0<\alpha\le1$. Suppose a deterministic polynomial-time compiler is required only for $|E|\le K$. It outputs a polynomial-size circuit for an injective map on the prefix cube sending all except at most a known polynomial $J(H)$ of the leaks into a publicly specified range of size at most
$$
                           K+\lfloor K\,2^{-\lceil k^\alpha\rceil}\rfloor .
$$
Use an initial interval, or any fixed efficiently tested target of that capacity. The compiler can choose its own permutation and need not give the inverse. Its polynomial clock is global. It can inspect the entire disclosure and the wrapper. There is no correctness requirement above the public cap. A polynomial list of candidate maps, at least one working, also suffices.

**Then $\mathrm{PP}=\mathrm{NP}$ and $\mathrm{NP}=\mathrm{coNP}$.** These are consequences of this stronger compiler specification, with no conclusion that such a compiler exists.

Let $l$ bound the size of the given majority circuit and its explicitly named variables. Choose $k$ polynomial in $l$ with $\lceil k^\alpha\rceil\ge 2l+4$, for instance the ceiling of $(2l+4)^{1/\alpha}$. Then $R$ exceeds the additive slot allowance plus $J(H)$ for all sufficiently large $l$, since $H$ is polynomial in $l$ and $R=2^{k-1-v}$. Bounded cases are decidable directly. On a strict majority, every output candidate must fail. An NP certificate for failure consists of one of the following.

1. The output syntax or prescribed bounds are invalid, checked directly.
2. Two distinct prefix words have the same image.
3. $J(H)+1$ distinct marked words have images outside the target.

If the map is injective, the last certificate exists by the count. The certificate uses a polynomial number of polynomial-length words checked by actual circuit evaluation. For a list require a failure certificate for every candidate. If $t\le2^{v-1}$, the compiler guarantee prevents such a certificate. The procedure therefore recognizes strict majority in NP. It neither decides failure by brute force nor trusts the compiler above its cap.

For completeness, every PP computation with a polynomial clock has such a circuit for its acceptance on fixed-length fair coin strings, by padding and uniform simulation. NP embeds in PP by accepting on one half and testing a witness on the other. PP is closed under complement in this formulation. Combine a copy of the rejecting paths with an additional equal-size branch. For $t$ accepting paths among $2^v$, the number needed on the extra branch is $2^{v-1}+1$ to make $(2^v-t)+(2^{v-1}+1)>2^v$ equivalent to $t\le2^{v-1}$. Implement this number directly by comparison. Thus PP containment in NP gives the two claimed collapses.

## P3. If the program prints a tight root estimate

Stronger still, suppose on **every** such rare source there is a deterministic estimate $U$ satisfying
$$
             |E|\le U\le |E|+\lfloor K\,2^{-\lceil k^\alpha\rceil}\rfloor.
$$
The same padding makes the allowed error smaller than $R$, so $\lfloor(U-K/2)/R\rfloor=t$. This counts accepting assignments exactly, including zero. Every polynomial-time witness count can be put in this form by simulating its verifier on fixed-length witness bits with canonical padding. Hence all such counts are in FP. The converse for a printed predicate is immediate by counting exactly. For the public-cap compiler of P2, we only deduced the NP verifier, since an adversarial output outside its cap need not print a truthful estimate.

[Lean](Precision.lean) checks the threshold jump, the collision-free lower bound on outside positions and integer recovery. The uniform constructions are mathematical. In C3 the rounding precision was inverse polynomial relative to the **entire prefix space**. Here the error scale is far smaller even than the exponentially sparse public cap. An optimal ranking argument cannot be inserted into C3 for free. No claim is made about every intermediate precision.

## P4. A finite check

Take $k=8,n=64,h=54,d=10,v=3$. Then $K=128,R=16$. The [fixtures](tight.json) print two sources for $F(z)=[z<t]$ with $t=4,5$. The same eight-term truth-table template is used for the **three-bit control only**. The reduction uses $F$ directly. Both sources have 91 ANDs, 97 NOTs, 2478 bits, 472 clauses and 10919 tagged bits. At $t=4$ there are 128 leaks. At $t=5$ there are 144. An injective map into a target of 136 places must leave at least eight leaks outside in the latter case. This already defeats an allowance of two exceptions. The finite slack of eight is an independent numerical example.

[tight.py](tight.py) evaluates each of the 256 active low-bit choices at two suffixes as well as inactive controls, verifies complete models and rejects flipped prefixes on both disclosures. It exhausts all 256 three-bit predicates for the counting identity, with sixteen estimate errors each. Larger graph sizes use exact printed gate and clause formulas.
