# What "no adopted laws" forces: Curie's principle (Dec 29)

Agent-written, 2026-12-29 (UTC). Billy: "force everything with math and logic there are no adopted laws", then "yes keep going. aggressively and rigorously. do a breakthrough". Check: `../tools/curie_check.py` (log beside it).

**In short.**
- **"Supplies nothing" can be made exact without smuggling anything in.** A rule supplies nothing when it is a deterministic function of the record that commutes with every isomorphism of records. It may read everything the record holds: history, third items, derivations. It may not use a name, a supplied order or a seed. On a finite record these rules are exactly the ones that first-order logic can write with no names. That is a classical fact of finite model theory, proved in section 1.
- **Theorem (Curie's principle).** Under any rule that supplies nothing, every symmetry of a record carries over to the next record. Symmetry never shrinks.
- **Converse.** Every choice that respects the symmetries of a finite record can be written on it with nothing supplied. So with no adopted laws, the frame forces exactly the consequences of symmetry, and everything else is Free.
- **The register's two determinism requirements are exactly what breaks symmetry.** D7's "fixed, specified tie-break" and F13's canonical linearization ("The trace uses textual (program) order") are both supplied total orders. In a symmetric start, any history of single acts needs one of them.
- **Check.** Over all 202 starts up to 6 items, five very different rules that supply nothing never break a start symmetry. A supplied lexicographic order breaks one in 188 of the 194 symmetric starts.

## 1. Making "supplies nothing" exact
- **A record** is a finite structure: the present items; their comparison relation (F2, F8); the derivation relation, saying which act made which item (F13); and whatever else the record keeps. "Supplied" means not in the record: a name for a particular item, an order on items or acts, a seed.
- **A rule** is deterministic (D7) and says what is done next, for example which acts are performed. It **supplies nothing** when it commutes with isomorphisms. If a relabelling h carries record S to record T, it carries the rule's choice on S to its choice on T.
- **Fact (finite model theory).** On a finite structure A, a relation is definable by a first-order formula with no parameters exactly when every automorphism of A preserves it.
  - *Proof.* One direction: automorphisms preserve the truth of every formula without parameters. Other direction: list the elements of A as a_1, ..., a_n. For a tuple b̄ whose entries are a_π(1), ..., a_π(k), let φ(x̄) say: "there are distinct y_1, ..., y_n that exhaust the universe, satisfy exactly the atomic facts that a_1, ..., a_n satisfy in A, and have x_l = y_π(l)". An assignment of the y's that satisfies the atomic facts is an automorphism, so φ defines exactly the orbit of b̄. A relation that every automorphism preserves is a finite union of orbits, so it is definable. ∎
- **So the definition smuggles in nothing.** On each finite record, the rules that supply nothing are exactly the rules that logic can write with no names (with formulas that may depend on the record). Unlike version 94's reading N, this does not build in P1 or P2: a rule may read history (not P1) and third items (not P2). It is closer to the collection's own notions: the Blueprint's "A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation"; the Settlement's "anonymous deterministic singleton" (l.111); and the "intrinsic" test in `3-studies/exchange-and-witnesses/SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/Report.md` l.15 ("every bijection commuting with A and B preserves P").

## 2. The theorem
**Theorem (Curie's principle for the frame).** Let a rule supply nothing, and let the next record be built from the rule's choice by the act semantics: `produce` adds u + v; a turn rewrites its target; and so on. Then every automorphism g of a record S extends to an automorphism g′ of the next record S′, and g ↦ g′ is injective. So the start's symmetries act on every later record. Symmetry never shrinks along any execution of any rule that supplies nothing.

*Proof.*
1. Because the rule commutes with isomorphisms and g(S) = S, the rule's choice on S is carried to itself by g.
2. The act semantics is equivariant. A new item made by act α is sent to the new item made by g(α). An in-place update of item x is sent to the update of g(x). The comparison of new items is fixed by bilinearity (F8), so it is preserved.
3. So g extends to an automorphism g′ of S′ that agrees with g on the old items. That makes g ↦ g′ injective.
4. Induction on the steps. ∎

**Consequences.**
1. **Forced weights.** For every rule that supplies nothing and every step, meanings that a symmetry of the start exchanges have the same number of items. Equal weight is forced exactly as far as the start's symmetries reach, and no further.
2. **Single acts.** A step that performs exactly one act is possible only if every symmetry of the record fixes that act. This is the Settlement's theorem (l.111) as a special case.
3. **No symmetry breaking without supply.** If a symmetry of the record swaps two acts, no rule that supplies nothing ever performs one without the other, and no later record treats their products differently.
4. **What breaks symmetry.** A supplied total order, on items (D7's tie-break) or on acts (F13's textual order), leaves the record with no symmetry at all, since a total order has none. Every deterministic history of single acts, from a start whose symmetries fix no act, must use such a supplied order (by consequence 2).
5. **What is forced, and what is Free.** Over the fibre of rules that supply nothing:
   - "every record keeps the start's symmetries" is ForcedTrue;
   - "equal weight within symmetry classes" is ForcedTrue;
   - "something happens" is Free: doing nothing and repeat rounds are both symmetric;
   - "full equal weight" is Free in general;
   - every outcome that breaks a start symmetry is ForcedFalse.
   By the converse in section 1, every symmetric alternative can be written with nothing supplied. So nothing beyond symmetry is forced.

## 3. Check
All 202 starts up to 6 items, up to isomorphism; 194 have a nontrivial symmetry (`curie_check.py`):

| Rule | Supplies | Starts where a record loses a start symmetry |
|---|---|---|
| repeat rounds (every positive pair adds u + v), 4 rounds | nothing | 0 |
| once per positive pair of item classes, 6 rounds | nothing | 0 |
| all in-place turns at once, 6 rounds | nothing | 0 |
| shared partner (positive pairs whose ends share a positive partner), 4 rounds | nothing | 0 |
| nothing | nothing | 0 |
| lexicographic order by creation, each pair once, one act per step, 12 steps | an order | 188 of 194 |

The first five rows hold by the theorem; the check tests the code. The last row shows how much a supplied order breaks.

## 4. What the collection already had, and what is new
- **Already in the collection:**
  - the Settlement's theorem on single anonymous choices (l.111);
  - the Blueprint's rule that a choice respecting relabelling must be fixed by every symmetry;
  - the "intrinsic" test, invariance under every bijection that commutes with the structure, called necessary for definitions without parameters;
  - the Otherness-Actuality study's definitions without parameters using only B, with the frozen-or-full split of invariant sets (`3-studies/otherness/Otherness-Actuality/`);
  - the fusion-turn study, which cites Curie's 1894 question for choosing between two mirror-image actions (`3-studies/exchange-and-witnesses/fusion-turn/SYMMETRY.md` l.5).
- **New here:**
  - the converse (section 1), which makes "supplies nothing" exactly "commutes with symmetry", with no added premise;
  - Curie's principle for every execution of every such rule, by induction, whatever the act form, the step size, or whether history is read;
  - the forced-weights consequence;
  - the identification of D7's tie-break and F13's textual order as the register's own symmetry breakers.

## 5. What this answers
- **The question Billy set:** what does the frame force with no adopted laws? Exactly its symmetries, carried forward for ever. Nothing more.
- **Why each attempt today to force more failed.** Each one used something that breaks symmetry or narrows the rules: an order, a block or rounds read as forced, a restriction to profiles or to the pair.
- **What it leaves open.** Whether anything happens at all, and every choice that symmetry allows, are Free. That is the intrinsic-origin question. Curie's principle shows it cannot be closed by anything that supplies nothing beyond symmetry.

## Limits
- Records are finite. Rules are deterministic; a seed is supplied structure.
- The converse gives a formula for each record, not one formula for all records. A rule given by one formula for all records is in particular symmetric on each, so the theorem covers it.
- If a record itself keeps a total order (for example a textual order), it has no symmetry, and the theorem says nothing there.
- The check covers starts up to 6 items and a few steps of five rules.
