# What a panel must read on actual promised formulas

[Promise.lean](Promise.lean) · [Probes.lean](Probes.lean) · [Dependency reports](logs/Promise.log) and [probe reports](logs/Probes.log)

These proofs are new. [G00557 and the F11 source record](../PROVENANCE.md#what-the-transfer-actually-says) require one extendible initial word of fixed positive length, arbitrary further variables and questions of the complete encoding. See the finer passage `sources/SRC-3f19d65d113bc290-Fork-Blueprint-arc.md` lines 165–168 and 244 in the [receipted ZIP](../PROVENANCE.md#source-boundary). The panel is a total map on raw formula syntax. No promise is imposed on its output at unpromised inputs.

Use an ordered CNF, a list of clauses of signed variables, keeping clause order, tautologies and repetitions. The first $K=k+1$ variables form the prefix. There are $\ell$ further variables. `Sat` gives literal-by-literal CNF semantics, `Extends` quantifies over suffix assignments and `Promised` requires exactly one extendible prefix. This models an explicit syntactic subclass of the reported problem. It assumes the encoding accepts these formulas as written. Length in the theorems counts clauses. The examples of a common size also have the same variable indices and literal counts at each position. Thus they have equal bit length under fixed-width signed literal encodings. No claim of an exact match to a missing historical serializer is needed.

## An obstruction independent of the change budget

Fix **any** panel $Q$ and $B>0$. In each of $B$ consecutive blocks, put the clauses

$$
(\neg x_i\lor x_i),\quad 0\le i<K.
$$

Call this baseline $F_0$. Replace one block $j$ by the $K$ clauses $(L_i\lor L_i)$, where $L_i$ means $x_i=y_i$. Call the new formula $F_{j,y}$. Every $F_{j,y}$ satisfies the promise and has exactly the completions $(y,z)$ for all $2^\ell$ suffixes. The baseline has many possible prefixes and only serves to evaluate the total panel.

**If no record realizes the entire cube, one word $y$ must change the record in every possible block.**

$$
\exists y\ \forall j,\quad Q(F_{j,y})\ne Q(F_0).
$$

Indeed, if each word had even one location preserving this record, those actual promised formulas would give a full cube (`all_blocks`). The same word works for all blocks at this size. Consequently a panel avoiding a full fibre must have block sensitivity at least $B$ on the baseline. The disjoint modifications affect signs alone. This remains necessary even when $Q$ is allowed arbitrary nonlinear computations.

A certificate is a set $S$ of block positions whose baseline contents already force the baseline reading on these layouts. Each unread block supplies one **different** formula per word behind that reading (`hidden`). The number of such representatives per word is at least $B-|S|$. If proper certificates exist for unbounded block counts and the record range is finite, one fixed record admits arbitrarily long formulas for each word (`recurring`). Hence failure of the infinite-multiplicity conclusion forces full certificates at *every sufficiently large size*.

A deterministic adaptive observer reading whole blocks visits a certificate along its baseline path (`path_sound`). Thus a panel with no full record needs at least $B$ probes there (`adaptive`). The worst-case lower bound also holds on promised inputs by following the baseline up to the first visit to the last new block and placing the active block there. This last path observation is by hand.

The probe count is sharp on the one-active-block family. Read the sign of the first literal in each block. XOR gives $y_0$ (`parity_exact`), excluding a full cube there (`separated`). This only costs free XORs once the input signs are exposed. The result is a necessary access condition. A polynomial-time panel can read every sign, and this particular XOR need not determine any prefix bit on other formulas. The proof does not price input access as an extra Obelisk rule.

## How far finite experiments can go

* `table` realizes **any** finite table of records and words, including repeated pairs, on distinct equal-size promised formulas. Tautologies store the record and row label in their literal order. Unit clauses fix the prefix. The same panel for a given width reads only the first signs, independent of the table. This is exact on the selected sample. It does not restrict other formulas in a global record.
* `extension` realizes arbitrary Boolean labels on any finite window of promised CNFs by equality with a fixed finite list of raw formulas. The table is chosen in the proof. Its evaluation uses syntax alone.
* `window` chooses the labels to read the first answer bit throughout that window. This rules out a full record there. Yet **every sufficiently large clause count** still realizes every answer at the same zero record. `beyond` gives this last conclusion simultaneously for any finite panel of finite lookups.

The lookup changes with the window. The [original uniform condition](../GAP.md) fixes the panel first. None of these constructions settles it for all polynomial-time questions.

## Replay

With Lean 4.36.0, the [pinned mathlib environment](../INDEX.md) and the already compiled `Cube`, `Dual`, `Degree` and `Uniform` available on `LEAN_PATH`, run from this directory.

```sh
set -eo pipefail
d=$(mktemp -d)
export LEAN_PATH="$d:$LEAN_PATH"
for m in Promise Probes Activation
do
  lean -j2 -DwarningAsError=true -o "$d/$m.olean" "$m.lean" | diff -u "logs/$m.log" -
done
```

## Strengthening to the entire activation cube

[Activation.lean](Activation.lean) and [its log](logs/Activation.log) check more. Activate **any nonempty subset** of blocks, writing the same word in each. Every such formula still permits exactly that prefix with all suffixes. For any panel failing the global cube, choose a word absent at the baseline record. For this one word, the preimage of the baseline record on the entire activation cube consists exactly of zero (theorem `point`). The baseline need not itself be promised.

Consequently the indicator on $B$ activation bits is $\prod_j(1+a_j)$ of degree $B$. Each literal sign is constant or affine in its block activation. By [the shared expansion](../GATES.md), any $w$-bit panel of $s$ changes on this fixed-layout raw encoding therefore needs $s+w\ge B$. This degree consequence is by hand. The one-active-block XOR does not extend to this family since two identical active blocks cancel. The bound alone is compatible with polynomial cost.
