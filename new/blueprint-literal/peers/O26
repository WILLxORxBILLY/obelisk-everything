# 26 · When neither end is marked

[Live native realization](junction/Live.obl) · [Source generator](junction/live.py) · [Smallest orientation trap](junction/Trap.obl) · [Lean](junction/Stars.lean) · [Exact tests](evidence/stars.txt)

[24](REPORT-24.md) used a public head and optional incidence queries. Here **hide the orientation**, give all named endpoint membership reads, and allow right composition with observable refusal. This is a different, directly testable native interface. A useful consequence is that continuation depth one suffices, even for the complete future equivalence. A second consequence is an exact repair bound.

## Theorem · Unmarked arms

As before the outer join is known. Suppose a positive number of addressable incident arms survive at a cut. In a possible configuration they are $E_{j x_i}$ with common actual junction $j$. Their other tips can be unknown. For each arm $i$ specify a fixed menu $G_i$ of right commands. They leave other arms alone. There is no read of order, source receipts, histories or raw host tuples. Menus already include whatever macros can be issued. The admissible population can be restricted arbitrarily. For global claims use all genuinely reachable configurations together on each common public fibre, including different paths to the same cut.

**Two distinct possible junctions $a,b$ are indistinguishable precisely in the following configuration.**

1. On every arm the two cases are $E_{ab}$ and $E_{ba}$ respectively.
2. In every corresponding menu, all departures from $a$ end at $b$, and all departures from $b$ end at $a$. Empty departure sets are allowed.

*Proof.* Equal readings for every named port imply identical unordered endpoint sets arm by arm. Each must contain both $a$ and $b$. An enabled action in either case reveals the orientation immediately because its source is a different head in the other case. The only matched-source commands that fail are those returning to the tail. Thus failure to separate in one step leaves both configurations with no enabled action, which settles all lengths. The converse follows by the same refusal calculation. If junctions agree and unordered sets agree, every oriented value already agrees. [Lean `obstruction`](junction/Stars.lean) proves the exact one-step equivalence.

Consequently the weakest condition here is **absence of that reversed pair on the actual support**. No separation of histories within one junction class is required. To check all cuts in a fixed independent network, start with the actual joint population. From each initial tuple $(j,x_i)$ close each tip under reachability in $G_i$ with $j$ deleted, take their product for that tuple, then union. This is exact since enabled walks on different arms can be interleaved. Taking independent marginals before the union can introduce false collisions. For correlated commands use the actual reachable support instead. Unrelated visible data must also agree for a collision.

[Trap](junction/Trap.obl) realizes both orientations on the original four ports. Label tests and the two reverse-pair commands all fail to distinguish them. The available command $E_{qp}$ is refused after $E_{qs}$ and accepted after $E_{sq}$. An arbitrary test that projects the ordered operands would change this result. With an actual unmarked arm and no commands, a single unordered pair can leave two candidates. Two arms with different other ends force their unique intersection. Thus two suffice and one can fail in this worst case. One suffices already if only one endpoint is feasible.

### Exact number of additional right actions

Make an undirected graph on possible junctions. Put an edge for every pair witnessing the obstruction on some common public fibre, allowing multiple initial configurations and future cuts. Assume a common addressable arm and a **safe** noncandidate destination $z$ with no onward route to a candidate in that arm. Charge one unit per new individual menu entry. No new macro closure, reorientation or deletion of previously reachable cases is allowed. The minimum permanent repair is the vertex-cover number $\tau$ of this graph.

Every old edge persists as a possible pair. Both endpoints were dead. To change their first observable use at least one new action must depart from one of them. The set of sources of all added actions must therefore cover the graph. Conversely, on the common arm authorize $E_{az}$ for each cover vertex $a$. [Lean `outlet`](junction/Stars.lean) separates its incident pairs. No newly reached configuration can be a member of a reversed candidate pair since that arm now has an end outside the candidate set for the rest of its run. The old pairs have been covered. A pre-existing spare terminal port suffices. If no safe outlet is supplied the lower bound still applies to menu additions, while this upper construction is conditional.

The worst case on $m$ candidates costs $m-1$ entries. For example start one arm at a public noncandidate tip with edges to every candidate, no departures there. Each possible tail can reach every different candidate as its other tip. Every pair is then an edge. No archive is needed for either the obstruction or its repair. [Exhaustive check](junction/stars.py) compares continuation refinement, reachability, the graph and actual repaired networks on all 4,096 one-arm four-vertex menus and all 4,096 two-arm three-vertex menu pairs. Graph sizes exclude the spare outlet. The starting tip is common in these tests. The proof allows arbitrary initial tuples.

## The Dec 21 product arises from actual incidence

For this static construction endpoint orientation is immaterial. Let the two unordered arms have endpoints $\{j,x\},\{j,y\}$ with $x\ne y$. At any candidate $q$ let $u,v$ be the two native endpoint readings. Then

$$[j=q]=[q\in\{j,x\}]\,[q\in\{j,y\}]=uv.$$

If both answers are true and $j\ne q$, then $x=q=y$, impossible. This is [`twoArms`](junction/Stars.lean), with no axioms in its Lean dependency report. The equation is derived from incidence. Here is a full population with actual junctions $s,q$ and the same outer $E_{pr}$. Each row is a simultaneous wiring. Its common end determines which operands to join.

| West | East | $u$ | $v$ | $u\oplus v$ | Forced $j$ |
|---|---|---|---|---|---|
| $E_{as}$ | $E_{bs}$ | 0 | 0 | 0 | $s$ |
| $E_{as}$ | $E_{qs}$ | 0 | 1 | 1 | $s$ |
| $E_{qs}$ | $E_{bs}$ | 1 | 0 | 1 | $s$ |
| $E_{qa}$ | $E_{qb}$ | 1 | 1 | 0 | $q$ |

One **bit** per arm at the selected port suffices, and either bit alone fails. The full arm values can carry additional information. The actual Dec 21 TwoBits verdict follows. Disagreement forces a negative answer, agreement is free, coverage by disagreement fails. The two-bit joint record covers the question. Equivalently the missing distinction is exactly between 00 and 11. Given a suitable nonlinear device, a single precomputed product bit suffices for this particular binary answer. Rejecting 00 or assuming equality always means participation would change the population.

### A working input to Observer 26

Use the [Observer 26 `3 word](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1df77244/new/observer-composition/REPORT-26.md), in execution order `x58x3y5x3y5y3x85x`. Its synthesis and shortest-word result belong to Observer. The extra step here is to wire the live inputs. In [Live.obl](junction/Live.obl) the port profiles are $a,b\mapsto1$, $q,s\mapsto2$, $p\mapsto4$, $r\mapsto8$ in the adjacent-pair rank-four chart. In particular $q,s$ have **the same profile**. No profile-only continuation on their common meaning distinguishes them. The west and east first endpoints on the declared population are themselves available to act, yielding profiles $1+u,1+v$ in the numerical rail notation. An endpoint read and a profile read verify this agreement separately. It would fail on arbitrary arm orientations.

The generator uses each of those same actual port names in both the native line and every occurrence of its actor. It constructs the original operands from the unique common label of the supplied pair. The issued turn word receives neither that label nor the target column. The two fixed profiles 3 and 5 are generated by `other` and used only as actors. The recipient is 1 or 2. Four independent comparison probes verify that its final value toggles exactly for $j=q$, and that executing the reversed word restores it. Omitting the last letter fails a native check. [All 19 judgments](evidence/stars.txt) were reversed individually as negative controls.

This realizes a scheduled answer without maintaining a trace. The native file unrolls the same word on eight supplied cases. The physical premise is a shared live first-port connection to each actor as well as the line. The language does not extract a port from an arbitrary Boolean read, discover the wiring, enforce that the contacts survive every use, or schedule the 17 commands by itself. The outgoing-arm theorem above assumes tails fixed at $j$ for continuing right actions. This static population uses mixed orientations and promises no such automatic persistence.

## Source and premise ledger

* The recovered Dec 21 OCR, SHA-256 `e02450436be628889c76b7e10701879ec8439fb4ee8c80e970812fea1487901c`, lines 27611 onwards, has low-confidence symbols. The [screen transcriptions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f472b401/new/observer-composition/operational/peer/dec/Codex-verbatim-load-bearing-excerpts.md) G01212 and G01210 distinguish invisible inputs from equal-boundary constructions. G01208 defines continuation agreement. G01224 resolves the exact TwoBits columns and Force judgments. The intersection and action results above are deductions here.
* [F14–F22](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) distinguish construction, extension and mechanical behavior (14), factorization on the population (15), unanimity on a **nonempty** fibre (16) and finite derivability with jointly available operations (17). F18 provides each turn. F19 preserves the product across a crossing with an admitted interaction. It imposes no retained junction. F20 begins with enacted interactions including the empty trace. F21 compares actual allowed future tests. F22 takes their quotient. In 24 and here the quotient is computed for declared interfaces. Adding legitimate tests can refine it, while permitting more updates can expose new bad cuts.
* [Observer 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1df77244/new/observer-composition/REPORT-25.md) distinguishes a sufficient record from a compilable update on the actual joint domain. [Blueprint 10](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4b6e05be/new/blueprint-tree) supplies a separate bounded tree codec. Its `tests/origin.rs` requires the actual successful column for the unlabelled-column bridge. Its `native/ProfileIsNotPort.obl` supplies an independent negative type control. These are different input promises from a single exposed outer line.

The [32-word ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a9e1aef/new/observer-composition/REPORT-16.md) specializes as follows.

| Words | Role and boundary |
|---|---|
| 1–7 `model port line case word bit read` | Declare physical names, distinct line ends and aligned cases. Phase words and constant bits are separate resources. No name is created by observing a difference. |
| 8–11 `compare other change branch` | Endpoint membership and profile pairing have different domains. XOR loses the product. AND recovers the shared-end query. Branching on a read needs access to the candidates. |
| 12–16 `turn braid produce witness compose` | The live program uses turns. Crossing, gated production and a geometric bracket witness supply no past operand. Composition enforces common end and rejects collapse. |
| 17–20 `compile enact covers force` | Total quotient compilation and specified word action have supplied domains. Partial line permissions use `reuse`. Coverage quantifies all fibres and Force asks about one. |
| 21–26 `switch perp cancel derive reuse reversible` | Fallback, hidden pairs, additive cancellation and Boolean derivation concern what can be read or built. Stability under commands and undo are further tests. The reversible recipient word coexists with partial line updates. |
| 27–32 `build encode decide perp_inf prove refute` | Synthesis cost, width, decision scope and limiting claims need their own models. Native judgments prove or refute on the supplied cases. Lean handles the general lemmas. |

**Autonomy remains independent.** Give the very same wiring and permissions two execution policies. One stops before the first command. The other issues the verified word. They agree on every equation, available continuation and conditional output above. Selecting an execution, compelling progress and ensuring continuing access require additional conditions. A successful read certifies a constituent **given an actual join**. The same incidence could have been prepared without performing that join.
