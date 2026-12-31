# Computable overcoverage on the planted family

[Port theorem](PORTS.md) · [Program](capacity.py) · [Exact paths and bit streams](capacity.json) · [Replay](capacity.log) · [Prior C3 construction](../repair/CAPACITY.md)

## 1. Input and predicate

For integer $k\ge4$ use $N=k^2$, $h=2\lfloor(N-k-2)/2\rfloor$ and $b=h-4$. Split the $h$ prefix bits into $x_0,\ldots,x_{b-1}$ and four further bits $v$. Write
$$
 F(x,v)=[v=0000]\prod_{i=1}^{b-1}(1-x_0x_i),\qquad
 B(x,v)=F(x,v)\prod_{i=1}^{b-k}(1-x_i).
$$
These are Boolean truth indicators. As in [G1](../repair/GRID.md), emit one exactly on a marked $B$ prefix followed by an all-zero suffix of length $N-h$, zero otherwise, always enabled. The two-tape wrapper leaks precisely on $B$. Its size is $2^{k-1}+1<2^k$. The tagged CNF of this source admits **both** prefix answers. It tests an almost-unanimous reduction input, not the exclusive SAT promise itself. If the objective is finding a nonleaking prefix, the conflict branch is evaluated exactly on this family without solving any other promise. The whole printed syntax and the announced family are available. A recognizer can regenerate the canonical stream for its arity and require literal equality.

The overcover $F$ has density $(2^{b-1}+1)/2^h$. Compile the product using the disclosed star of NANDs and the rail conjunctions of [§1](PORTS.md). Check $v$ directly as four affine requirements on the raw coordinates. On every success each NAND succeeds, each combining AND has fixed inputs, and the intermediate values within each NAND take at most two values by the verified word. The probe, restoration and input rails respect that bound. This proves the peak premise for the marked set itself. Inspecting that set does not require an inverse for the solver's code. The extra guard really is sufficient on this family. There is no assertion that general solver syntax admits such a guard.

## 2. Computation of a requested capacity

Use $D=32(h+1)$. At a raw prefix $p$ with $l=h-|p|$ and $M=2^l$, intersect its assignments with the guard. If a specified guard bit is one there are no marked completions. Otherwise the guarded coordinates have a unique admissible completion, so count resolved successes of the restricted star, keeping $M$ as the denominator. Split at the first violation over the entire current affine cell and inspect all four children. The implementation retries depths $0,\ldots,d_*$ with $d_*$ least such that $2D\,3^{d_*}\le4^{d_*}$. Stop earlier if even **all** unresolved assignments number at most $M/(2D)$. At the final depth use the successful peak bound whether or not this early test passes. This costs $O(4^{d_*})$ total cells per prefix, counting retries, with the per-cell cost in [PORTS](PORTS.md). Requiring the break condition at the final depth would be stronger than the proof.

Let $C$ count only resolved successes and $a$ be $DC/M$ rounded to nearest with ties down. The true count $T$ satisfies $C\le T\le C+M/(2D)$, hence $|a-DT/M|\le1$. On non-leaves return
$$
 U(p)=\min(M,\lfloor M(a+2l+1)/D\rfloor)
$$
and on leaves return the exact indicator. By C3 this covers marks and each pair of children fits. At the root the fraction used is at most $1/32+2^{-h}+1/16<1/4$. Descend by the first child with free capacity, computing both children and requiring the sum bound at every step. Memoization on the path needs at most $2h+1$ nodes. Each integer and capacity has $O(h+\log D)$ bits. No exponentially large representation is initialized.

## 3. What was measured

| Raw bits | Prefix bits | Leaks | Root capacity | Affine cell visits | Source bits | CNF bits |
|---:|---:|---:|---:|---:|---:|---:|
|16|10|9|93|58|447|1987|
|25|18|17|24144|121|1002|4436|
|36|28|33|24876561|141|1823|7961|
|64|54|129|1678614406565366|193|4038|17426|

For the last case the root calculation leaves 4,398,046,511,104 words unresolved. It still meets the error allowance. The reported visits include retries and both siblings of each decision. A cell visit scans actual instructions and is not one bit operation. The extra closed-form audit runs **after** computing the path. The controller finds the string ending in one with every earlier bit zero. The guard alone makes this particular family easy, so it is a test of the full capacity calculation, not evidence that the calculation is necessary. The controls also re-evaluate the source, construct complete tagged assignments and reject the flipped payloads. There is no assertion that one chosen path checks all exponentially many nodes. That guarantee uses the uniform proof.
