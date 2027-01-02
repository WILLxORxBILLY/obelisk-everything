# The cone's speed limit and the law's: one space, two parameters, reconciled

Agent-written 2026-11-08 on Billy's order: "You tell me. Reconcile it logically and without violation." The tension was raised by report O, finding 7 (`research-reports/O-euler-lagrange.md`) and carried into `DYNAMICS-PRINCIPLES-SYNTHESIS-20261108.md` §5. This note resolves it from the rulings on record, proposes the text and the theorems the owning session would add, and names the one gap the resolution exposes. Tags as in THE-SPACE: [S] stipulated with Billy's words, [M] proved or a standard theorem, [D] declared, [I] interpretation.

## 1. The two limits, stated exactly

**Reach** (THE-SPACE §1, [S] under "Yes, take it"). If g is downstream of f, then D_g − D_f ≥ (1/c)·|lean_g − lean_f|. Its parameter is depth D = 1 − y, how much else rests on a fact. It is a condition on pairs of facts related by the derivation order. It says nothing about time.

**Finite speed** (PROOF-DYNAMICS P6, [S] from "consistent with relativity in timespace" and P4). In one moment, a fact's probability moves at most to a neighbouring cell. Its parameter is the moment s, with ds = (k₀ + k₁·activation) dt (P5, from "moments ... do not necessarily represent moments across time"). It is a condition on one fact's position at two moments. It says nothing about the derivation order.

So the first bounds how far apart two facts can be in lean given how far apart they are in the order, and the second bounds how far one fact can move in the space given how many moments pass. Same space, different relations, different parameters.

## 2. Why one clock is excluded by the rulings

Identifying the two parameters means depth is the law's time: a fact's trajectory over moments would be its worldline in (D, lean), and the cone would bound its motion. Three rulings forbid this.

1. **Moments are not calendar time and are not depth.** Billy, 2026-11-08: "i'm already certain that "moments" in the model do not necessarily represent moments across time." The law's clock is activation (P5). Depth is a count of what rests on a fact (pass 3, "Yes precisely"). A count of dependents is not an evolution parameter.
2. **Facts rise.** The ratchet (PROOF-DYNAMICS §7) raises facts toward A as more comes to rest on them, and the record shows it: the institutional facts of the BLM series gain constitutive mass over the years (pipeline figure 02_octant_masses_by_fact). Under one clock that is motion into a fact's own past (O finding 7), a contradiction. Under two it is a node's height changing as the tree grows beneath it, which is ordinary.
3. **Derivation is not an event sequence.** Survey S4: Kelsen denies that law descends from the apex as a sequence of content consequences in time; the order is one of authorisation and presupposition, not of happening. Pass 3 defined y by presupposition. So the order's parameter cannot be the clock of happening without reviving the reading the survey struck.

Hence [M, from the rulings]: the two limits are two constraints on two relations, and the model has two parameters, not one. This is not a defect. Physics has the same pair whenever a structure is studied together with its evolution: a static causal order on a configuration, and a flow parameter under which configurations change (renormalisation-group time, Ricci flow, Morse flow). The relativity Billy affirmed is the first: depth time-like, lean space-like, Reach the light cone of derivation. The law is the second.

## 3. The reconciliation, as three statements

**Statement 1 [I, proposed as text for THE-SPACE §1].** The space carries a derivation order whose cone is Reach, with depth as its time-like direction. A moment is a step of the collective's activity. The order is a structure on the facts at a moment; the law says how the facts' positions and the order itself change from one moment to the next. The Lorentz maps fixing A are symmetries of the order's geometry and of standing (THE-SPACE Theorem 4.4b); they are not symmetries of the law, which lives in A's frame because depth has a meaning (material to constitutive) that no boost preserves. The model has a preferred frame by construction, and the law is written in it.

**Statement 2 [M, the compatibility the two limits must satisfy; two theorems to add].**
- *Theorem C1 (no escape).* If every cell of the lattice lies in A's cone and a move goes only to a neighbouring cell, then a fact of A's system never leaves the cone under the law. Already PROOF-DYNAMICS §4, restated as the first compatibility condition.
- *Theorem C2 (order preservation).* Reach must hold at every moment. If g rests on f at moment s, and at moment s + 1 the two have moved independently by one cell each, their lean difference can grow by two cells while their depth difference is unchanged, and Reach can fail. So the law and the order are compatible only if one of two further rules holds: (a) *binding*: facts downstream of f move with f, so the lean difference is preserved; or (b) *release*: when a move would break Reach for the pair, g no longer rests on f, and the order is updated. Proof that one of (a) or (b) is needed: construct f, g at the same depth difference with |lean_g − lean_f| = c·(D_g − D_f) exactly, move them one cell apart, and Reach fails. ∎ This is a gap in the law as written. Neither rule is yet in PROOF-DYNAMICS.

**Statement 3 [I, the choice between (a) and (b), and the reason].** (b) is the right rule and (a) is not, for a reason already in the model: THE-SPACE Lemma 2 says position cannot carry whether g follows from f, and pass 2 found that standing is a relation supplied with the facts, not a coordinate. The derivation order is content, and content can change as the collective moves; a fact that drifts past the reach of what it rested on has stopped resting on it. Under (b) the order is itself dynamical: it is rebuilt from the positions at each moment, and depth, which is a count of what rests on a fact, is recomputed from the rebuilt order. That is exactly what the ratchet needs (a fact rises because more comes to rest on it) and what Deacon's coupling needs (the constitutive layer is what the dynamics has deposited, `IDEA-deacon-dynamics.md`, report Q). Under (a) the order would be frozen and nothing could rise.

## 4. Where the two parameters touch

With rule (b), depth is not a second clock running beside the moments. It is a record of them. A fact's depth below A counts what has come to rest on it, and what comes to rest on it is deposited by activity over moments (the ratchet; Q's constitutive units integrate activation). So depth is accumulated moments spent downstream, and the moment is its increment. Reach then says: lean can be built up at no more than c per unit of deposited depth. The law says: lean can change by no more than one cell per moment. On a derivation move, one cell down and at most c sideways, the two limits are the same inequality read twice: once as a fact about the order that results, once as a fact about the move that produced it. On an evolution move, sideways at fixed depth, only the law applies, because no derivation happened; the fact changed which part of the loop it is about without anything new coming to rest on it. On a ratchet move, up in depth, only the order changed, because something came to rest on the fact; the fact did not move.

This gives the lattice three kinds of step, and it says which limit governs each:

| Step | What changed | Which limit | Time-like or space-like in (D, lean) |
|---|---|---|---|
| derivation | a new fact comes to rest below; the order grows downward | both, and they agree | time-like (down, inside the cone) |
| evolution | the fact's share of the loop changes | the law only | space-like (sideways on a level) |
| ratchet | more comes to rest on the fact; the order grows beneath it | the order only | the fact's depth decreases; not a motion |

[I] "Without violation" is met because no step is forbidden by a limit that does not govern it, and every step is bounded by the limit that does. [M] If the lattice cell is the Minkowski unit cell (one unit of depth by c units of lean), the derivation steps are exactly the time-like lattice steps and Reach for any downstream pair follows by summing them; the proof is the triangle inequality on the Minkowski cone, which is convex.

## 5. What this asks the owning session to change

1. THE-SPACE §1: add Statement 1 after Reach. One paragraph.
2. PROOF-DYNAMICS: add Theorems C1 and C2, adopt rule (b), and define the order as recomputed at each moment from positions and the supplied pairings (which facts address which, pass 2). Define the three step kinds and say which limit governs each.
3. PROOF-DYNAMICS §7 (the ratchet): restate as growth of the order beneath a fact, so depth decreases without motion; this removes O's "motion into its own past".
4. State plainly that the Lorentz symmetry belongs to the geometry and standing, and that the law is written in A's frame. No Lorentz invariance is claimed for the law.
5. Keep c as a declared unit (survey S3); the lattice spacing is c by construction, so the two limits share one unit.

## 6. What this does not settle

Whether the derivation order should be rebuilt from positions alone or from positions plus supplied content pairings is pass 2's open item, not this note's. Whether depth is literally integrated activation (§4) is the teleodynamic coupling of report Q, which is proposed and untested. Nothing here changes the geometry, the count law, the levels, the standards, or standing; it changes only the wording of two documents and adds two theorems and one rule to the law.
