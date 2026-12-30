# What witness verification adds to the finite cap

[December 21 evidence](../../PROVENANCE.md) · [CNF promise](../Promise.lean) · [Finite cap](../CAP.md) · [Independent lists](../atlas/ORDER.md) · [Prior atlas](../atlas/README.md)

This is new work from `181ae2f6f4c5568341ea431d14fc28d2ac8b4510`. The original rules and archived files are unchanged.

## 1. Which restrictions survive?

[Fixing report](FIX.md) · [15 Lean reports](Fix.log) · [Eight finite membership columns](native/README.md) · [41 native judgments and reversals](native/verify.log)

Survival of a partial fixing means one **common** old witness realizes every committed value. All surviving restrictions keep the old prefix. The sets of suffix positions simultaneously fixable to zero realize precisely the downward closed families containing the empty set. The single long disjunction gives a uniform counterexample to any bounded local consistency test. The two-variable equality fixture separately shows why neither parity nor signed mass is an existence test.

## 2. One proposed fix on an easy base

For an arbitrary ordered CNF $G(u)$ with $n$ declared variables, put a new prefix $x$ and suffix bit $s$ first. The [Lean construction](Guard.lean) uses

$$
 B_G=(x)\land\bigwedge_{D\in G}(\neg s\lor D).
$$

The assignment $x=1,s=0,u=0^n$ is known. The prefix is unique. Appending $s=0$ always works. Appending $s=1$ preserves the promise **if and only if $G$ is satisfiable**. Every surviving prefix is still 1. The proof includes empty clauses and empty lists. For the latter, both branches work. For $G$ containing an empty clause, only the zero branch works. In both cases reporting the old bit on every branch satisfies the promised-answer contract. This refutes reading branch validity from the guaranteed answer alone. An observation may of course inspect the syntax.

Write $C,L,\ell_j$ for the clause count, literal count and clause lengths of $G$. With $r=0$ or $1$ appended switch units the new counts are $V=n+2$, $C'=C+1+r$, $L'=L+C+1+r$. In the [explicit gamma format](../atlas/scale/README.md) the exact length is

$$
 g(n+2)+g(1)+g(C+2+r)+(1+r)g(2)+\sum_j g(\ell_j+2)
 +(L+C+1+r)(1+\lceil\log_2(n+2)\rceil).
$$

This is polynomial in the complete explicit input, even with empty clauses. Under binary variable counts a full ambient assignment can be exponentially long in its description. A certificate needs only one bit per distinct mentioned variable in increasing index order. The verifier checks syntax, index bounds and every literal and extends unmentioned positions arbitrarily. A promised prefix variable must occur, since otherwise flipping it preserves satisfaction. Thus the sparse certificate is polynomial, while the full assignment output may be too long even to write. For example $x$ alone with $2^q$ declared variables uses $3q+9$ bits under this format and has a one-bit sparse certificate.

On the total family indexed by $G$, survival of this one fix is NP-complete by the identity above and ordinary CNF satisfiability. On general promised bases the same witness test verifies survival, given the promise. No membership test for the promise itself is assumed.

With `Fix.olean` and the earlier pins on `LEAN_PATH`, `lean -j2 -DwarningAsError=true Guard.lean` exits zero with [six standard dependency reports](Guard.log). The bit arithmetic, sparse certificate convention and complexity interpretations are written arguments.

## 3–5. Total languages and certified histories

[Structural consequence and proof](TOTAL.md) · [Lean pullback and trace theorem](Trace.lean) · [Six reports](Trace.log)

A finite cap $c>1$ would make every total language in NP and coNP $\lceil\log_2 c\rceil$-cheatable. Applying the Amir–Beigel–Gasarch results gives polynomial-size circuits and, under their self-reducibility hypothesis, membership in P. A general promise restriction has no such totality guarantee.

[Uniform scale plot](scale/fix.png) · [128 sizes](scale/sizes.csv) · [Exact masks](scale/masks.json). In `scale` run `python3 -IB scale.py --render`. The isolated run exited zero with 254 masks, 43,688 assignment checks and 128 duplicate-unit controls. In this directory, with [Independent](../atlas/Independent.lean) on `LEAN_PATH`, `lean -j2 -DwarningAsError=true Trace.lean` reproduced `Trace.log` with exit zero.

## 6–8. Certified omissions

[The hierarchy obstruction](OMIT.md) shows that even a sound, total polynomial certificate excluding one possible threshold of survival on nested commitments would imply Boolean hierarchy collapse. The cap alone gives no such certificate.

## 9–11. Rank, shared cost and weighted counts

[Uniform tag comparison](TAGS.md) realizes a triangular rank of $2^p-1$ with $p+1$ paid products. Three panels sharing the comparison have worst ambiguity $2^m$, 2 and 1. [Independent Blueprint proof](blueprint/README.md) gives an exact permanent identity and separates weighted mass from unweighted count, parity and existence. [Exact controls](controls.json) · [Run log](uniform.log).
