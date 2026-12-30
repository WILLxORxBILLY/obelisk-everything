# What the Lean proofs certify

[Report 25](../README.md) · [Source](Action.lean) · [Script](replay.sh) · [Transcript](lean.log)

## 1. The meaning of a sufficient record

In `ObservableAction`, let $X$ index the cases and $g:X\to O$ be the actual observation. Given a required answer $q:X\to Q$, `Determines g q` means no two cases with the same reading can give different answers. `factor_iff` proves the equivalent decoding property on the attained range. For finite $X$, let
$$Q_o=\{q(x):g(x)=o\}.$$
The codomain $Q$ can be infinite. By `receipt_iff`, there is a side record with $k$ labels sufficient together with $g$ exactly if $|Q_o|\le k$ for every $o$. By `exact_receipt`, the label can be chosen as a function of $(g,q)$, preserving no further distinctions. The decoder and the choice of labels are mathematical existence statements.

Each letter $a$ acts by a specified total update $T_a$. The observation can include legality flags. If an experiment terminates on a miss, its total description must include that convention. The theorem about reversible updates requires surjectivity, which an absorbing failure can violate.

The answer $F(x)$ in `future` gives the observation after every finite word, including the empty word. By `all_words_iff`, $g$ determines $F$ exactly when it determines each $g\circ T_a$. The full future itself admits deterministic updates by `future_step`. By `smallest`, every self-updating refinement of $g$ determines $F$.

For finite $X$ with surjective updates, `reversible_capacity` proves the sharp bound
$$
 \exists c:X\to\{0,\ldots,k-1\},\quad
 \text{each letter acts by a permutation on attained }(g,c)
 \quad\Longleftrightarrow\quad
 \forall o,\ \big|\{F(x):g(x)=o\}\big|\le k .
$$
In particular the static bound for reading the whole future also suffices for reusable permutation action. The code from `exact_receipt` gives exactly the classes of $F$ since $F$ includes the present. Surjectivity descends to the attained code and implies bijectivity by finiteness, as formalized in `permutation`. This concerns the permutation on attained pairs. It neither compiles a word of fixed actors nor accounts for a separate requirement to recover the ordered history.

## 2. Evaluating the criterion by a signed compression defect

In a finite observed cell, give every case strictly positive mass $p_x$ and put $w=\sum_x p_x$. Use the same weights to form the mean $m$ of a sign $s$. Theorems `loss_zero`, `signed_loss` and `full_loss` give
$$
 \sum_{x,y}p_xp_y(s_x-s_y)^2=2w^2(1-m^2)\le 2w^2 .
$$
The left side vanishes exactly for a constant answer. On a nonempty cell equality at the upper bound means $m=0$. In the signed record model, $1-m^2$ is the defect coefficient for this reading. The maximum-entropy interpretation uses the separate binary entropy theorem. The Lean proof here is algebraic.

Apply the test on all observation cells by `all_cells`. For any family of real probes separating the retained observation, `dynamic_iff` proves that all future words descend exactly when these losses vanish after each single permitted update on every cell. The probes can be signs. Positivity on the actual cases is required to detect every possible disagreement. A nonzero loss requires at least two receipt labels by `positive_cost`.

## 3. When maximal signed losses force memory

Take $d$ binary readings of the same case and let $r(x)$ be the resulting row. For each nonempty subset $S$ use the product of the associated signs. With positive total mass, `sign_square`, `balanced_iff` and `uniform_iff` give an exact equivalence between the following conditions.

* Every nonempty product has maximal signed loss.
* Every such product has weighted sum zero.
* Every row has mass $w/2^d$.

The identity `indicator` expands $2^d$ times one row indicator as a sum of signed products. Theorems `row_mass` and `full_support` deduce the mass and surjectivity. The reverse implication pairs rows differing in a single selected coordinate in `characterSum`. Then `parity_capacity` proves that a static record on this cell recovers $r$ exactly when its available alphabet has at least $2^d$ labels, in the sense of existence of a code. Whether a jointly testable set of signs is in fact supplied is a separate operational hypothesis. No independent draws are used.

## 4. Replay

Set `MATHLIB` to the prepared Mathlib checkout and optionally `WORKDIR` to a scratch directory. In this folder run `set -o pipefail` and `bash replay.sh | diff -u lean.log -`. The script checks the pinned versions and uses an isolated temporary directory. The log records the SHA-256 digest, compiler command and exit code. The run used Lean 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Both auto-implicit modes were disabled and warnings were fatal. All 22 axiom reports use a subset of `propext`, `Classical.choice` and `Quot.sound`. The file contains no `sorry`, `admit` or `native_decide`. The report's packet identification and finite numerical controls are independent of this Lean file.
