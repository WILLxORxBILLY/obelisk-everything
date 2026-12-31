# A tall tree certifies a complete lower layer

[Height.lean](Height.lean) · [Replay](replay.sh) · [Lean output](lean.log)

Fix a cut of the enacted trees. Write $h(t)$ for tree height, with seeds at zero and a fusion one above the higher child. **Height.certificate** proves that if one present tree has height
$$
H>\max(d,h_0)+2,
$$
then every abstract tree through height $d$ is present at this cut.

## The assumptions that matter

* Each abstract tree has a meaning in $F$. A positive comparison allows a fusion with XOR meaning. This applies even to trees awaiting construction. The comparison is additive in its second input.
* Every silent pair of meanings in $F$, including equal meanings when silent, has a common positive neighbour in $F$. Every meaning in $F$ has an abstract witness of height at most $h_0$. The witness can itself be absent.
* The present trees contain the children of each present fusion.
* **OwnStep** applies to both operands of every present fusion. For operand $p$ with partner $q$, it requires every abstract tree touching $p$ of height **strictly less** than $h(q)$ to be present. A check confined to partners already built does not imply this hypothesis.

## Proof

Choose a child $q$ of height $H-1$ and write $p$ for the other child. A tree $z$ of height at most $d$ touching $p$ is already required by **OwnStep**. Otherwise choose a shallow witness $y$ for a common neighbour of the meanings of $p$ and $z$. The abstract fusion $t$ of $z$ and $y$ exists and satisfies
$$
B(p,t)=B(p,z)\oplus B(p,y)=0\oplus1=1,
\qquad h(t)\le\max(d,h_0)+1<H-1.
$$
Here $B$ acts on the meanings of the displayed trees. **OwnStep** forces $t$ to be present, and downward closure forces $z$ to be present. The Lean lemmas **extension** and **from_operand** separate these two steps.

The argument works at any single cut and needs no counting or finiteness assumption. Applied to increasing cuts with unbounded enacted heights, it gives eventual inclusion of every fixed finite layer. It does not establish that a particular scheduler satisfies **OwnStep** or reaches unbounded heights.

## Replay

Run `bash replay.sh` with Lean 4.36.0 available through elan. The proof imports only `Std`. The script uses `WORKDIR` if supplied, treats warnings as errors and prints all three axiom reports.
