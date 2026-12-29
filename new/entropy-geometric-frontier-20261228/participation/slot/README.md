# Which ordered actors give a prescribed turn product?

Let $V$ be a binary vector space with the alternating comparison $B$ of [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Let $K$ be a linear isometry satisfying $K^2+K=I$. For an ordered basis $w=(u_1,\ldots,u_n)$ use [F18 turns](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) and put

$$
G=T_{u_1}\circ\cdots\circ T_{u_n},\qquad
T_a(x)=x+B(a,x)a,\qquad L(u,v)=B(u,Kv).
$$

**The rightmost actor acts first.** Then $G=K$ exactly when $L(u_i,u_i)=1$ at every position and $L(u_i,u_j)=0$ whenever $i>j$. The upper entries are determined as well, since $L(u,v)+L(v,u)=B(u,v)$. Indeed $K^3=I$, so $B(v,Ku)=B(u,K^2v)=B(u,v+Kv)$.

## Why the order is forced

Record a bit for each position, in written order, indicating whether the comparison at that step is positive. The bit is evaluated on the target after the suffix has already acted. If the target starts at $x$, summing changes gives

$$
Gx+x=\sum_i \lambda_i u_i,\qquad
\lambda_i=B(u_i,T_{u_{i+1}}\cdots T_{u_n}x).
$$

Whenever $Gx+x=u_j$, independence makes the list of bits unique. Only bit $j$ is one. The suffix to its right has therefore done nothing to $x$. All those later positions compared negatively on $x$ itself, and position $j$ compared positively on $x$. Thus $B(u_i,x)=0$ for $i>j$ and $B(u_j,x)=1$. With $G=K$ take $x=Ku_j$, since $(I+K)Ku_j=u_j$. This direction uses only independence.

## Why the order suffices

Assume the triangular conditions and start at $Ku_j$. Every position to the right of $j$ compares negatively, then position $j$ adds $u_j$, producing $K^2u_j$. For each earlier position $i<j$,

$$
B(u_i,K^2u_j)=B(Ku_i,K^3u_j)=B(u_j,Ku_i)=0.
$$

Hence the prefix leaves $K^2u_j$ alone. The two maps $G$ and $K$ agree on every $Ku_j$. Both are linear, and $K^3=I$ ensures the transformed list spans. This direction uses only spanning. The equivalence tests any given basis. It does not assert that a suitable basis exists for every prescribed isometry.

## Formal statement and replay

[Slot.lean](Slot.lean) proves both directions in Lean using Std only. Its central statement is **TurnSlot.factor_iff**. Independent means uniqueness of subset sums indexed by positions. Spans means that every predicate closed under addition and containing zero and the actors holds everywhere. These are the ordinary binary-space conditions. The first direction needs only the stated additive laws and a Boolean comparison. In particular **TurnSlot.column** holds for any input whose displacement equals the chosen actor. The converse uses commutativity, symmetric bilinear comparison, additivity and isometry of $K$, and $K^2+K=I$. Neither implication uses nondegeneracy.

For replay set MATHLIB to the prepared checkout pinned by [replay.sh](replay.sh), with Lean 4.36.0 on PATH. Then run

    set -eo pipefail
    bash replay.sh | diff -u lean.log -

[lean.log](lean.log) records the exact source hash, strict compiler flags, exit status and axiom reports.

## A single firing window

[Participation](../README.md#one-window-can-require-the-entire-history) gives the full window theorem, including the horizon and optimal readback cost. [Return.lean](Return.lean) proves that every bit list of the right length is the firing list of exactly one target under the stated shortest-word assumptions. Its decoder applies the whole word to the subset sum. It also proves both forward crossing identities and cancellation of arbitrary known XOR masks. The shortest-path and cut arguments are written proofs.

[Direct search](ports.py) starts from the actual F18 turns and recomputes the firing bits for every input difference after each rewrite. For every nonempty view of the positions it breadth-first searches words for first distinguishing requests, then searches pairs of words and surviving difference sets for the shortest single trajectory that resolves every input. The latter search suffices for adaptive cost as well. Along the branch of zero inputs every query is linear, and the word choices are known. A nonzero difference giving zero answers throughout that branch would also follow it. Conversely if none survives, that fixed word of requests separates all inputs. Search uses all orders of basis actors in dimensions two and four up to equality of the labeled pairing matrix. Such bases are related by an isometry, preserving bits and costs. [Results](ports.log).

Run the Lean replay as above, then run `python3 -I ports.py | diff -u ports.log -`.
