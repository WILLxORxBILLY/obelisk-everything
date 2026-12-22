# What the proofs require

**[What the records establish](EVIDENCE.md)** separates the historical question from the [new conditional proof](Alternatives.lean#L128). An observation with two possible answers gives four yes-or-no response rules. The two exchanges can be recovered from how the rules transform. The backend leaves the [universal basis](data/basis.json) unverified.

[The source index](AXIOMS.md) covers the numbered systems in [THEORY.md §2](../../obelisk-v6/THEORY.md#L31) and the four invariants in [Primitives.lean](../../obelisk-v6/core/Obelisk/Primitives.lean#L9). [The history](ORIGINS.md) explains the conflicting P1 and P2 labels. Use `python3 backend.py axioms` for the scoped response and `python3 backend.py sources` for [verbatim passages and revision links](data/axioms.json).

The [dependency table](../../obelisk-v6/THEORY.md#L2201) says C24 uses none of the listed axioms. The project does not establish a single irreducible basis for the entire library. Lean's own logical dependencies appear separately in the [proof inventory](data/summary.json).

## A separate experiment with a pairing

In this experiment the pairing is output reversal on the [four response rules](Alternatives.lean#L52).

$$
\text{is}\longleftrightarrow\text{isn't}
\qquad
\text{neither}\longleftrightarrow\text{both}.
$$

The project defines [two exchanges](../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L53). [Their composition](Matching.lean#L19) agrees with the [derived action](Alternatives.lean#L107). The two conditions below characterize a pairing in this experiment.

[Combinatorial data](data/polarity.json) · [Proof inventory](data/summary.json) · [All removals](data/removals.json) · [Lean checks](verification.log) · [Finite tests](tests.log)

## What follows from the pairing

Write $p$ for the partner map. On the given four-element type the two independent requirements for a perfect pairing are

$$
p(p(x))=x,\qquad p(x)\ne x.
$$

The identity map fails the second alone. A cycle through all the names fails the first alone. These equations allow any matching of the four names. Specifying the two displayed pairs fixes the intended one. On an arbitrary carrier these equations allow arbitrarily many pairs. The carrier is an explicit input. [Proof and deletion witnesses](Paired.lean#L17)

| Observable | Exact result |
|---|---|
| Exchange of either pair | Given a reference name, fix its pair and send every other name to its partner. This recovers the two existing exchanges. Conversely the other fixed name of that operation is the reference's partner. Iterating the simultaneous partner map alone does not select one pair. [Matching](Matching.lean#L24) |
| Crossing | Send $(x,y)$ to $(\operatorname{reflect}_x(y),x)$. This map is reversible, satisfies the braid relation, and agrees with the existing FourStates operation under its explicit labelling. [Braid](Matching.lean#L65) |
| Symmetries | The reversible relabellings respecting partners are exactly the eight existing signed words. Word multiplication agrees with composition. The central reversal is precisely $p$. [Classification](Paired.lean#L95) |
| Selecting one name out of a pair | A symmetric rule respecting the pairing cannot return a single name. On $(x,p(x))$, symmetry and respect for partners would force its answer to be its own partner. This rules out obtaining a preferred order by such a rule. [Obstruction](Matching.lean#L81) |

The classification uses a labelling of the words. In that action, $X$ exchanges entire pairs, $Z$ exchanges the members of the first pair, and $XZX$ exchanges the members of the other pair. The original two within-pair exchanges **commute**. Their separate action with a retained record is described next.

## The minimum record for the order of operations

Suppose every name occurs, and two operations project to the two prescribed exchanges. Require the two orders of application to produce different states for **every** starting state. Then every visible name has at least two states above it. To see this, start over the partner of the desired name. Both paths end at that name. The requirement makes the two endpoints distinct. This lower bound uses no reversibility assumption. [Lower bound](Lifts.lean#L23)

**Two records per name attain the bound.** One can store the visible name together with either itself or its partner. The second entry records one distinction, representable by a bit. No scalar sign or new primitive kind of label is needed. [Encoding](Paired.lean#L127)

For involutive operations on this minimal space, the following two conditions are necessary and sufficient.

- On the names fixed by the exchange of *is* and *isn't*, it toggles the record at precisely one of *both* and *neither*.
- On the names fixed by the exchange of *both* and *neither*, it toggles the record at precisely one of *is* and *isn't*.

The operation that moves a name between partners can toggle on both directions of that edge, or on neither. This choice cancels when comparing paths. The two conditions are independent. Keeping all records unchanged is a commuting countermodel. Of the 64 pairs of involutive lifts on the labelled minimal space, 16 distinguish the paths everywhere, 32 only on one pair, and 16 nowhere. [General proof](Lifts.lean#L40) · [Exhaustive control](test_backend.py)

For the repository's [port convention](../../obelisk-v6/core/Obelisk/Distinctions.lean#L10), the toggle locations are *neither* for $X$ and *is* for $Z$. For example, start at *is* with the original record. Applying $Z$ then $X$ leaves *isn't* with the record reversed. Applying $X$ then $Z$ leaves *isn't* with the record unchanged. The two orders agree after forgetting the record. The four-move loop reverses the record. Under the rational port interpretation that reversal becomes the minus sign. [Exact action, multiplication, and port comparison](Lifts.lean#L104)

The two appearances of eight have different meanings. There are eight relabellings of the matching, and separately there are eight states in the smallest realization retaining the order everywhere. The latter minimum is conditional on the readout requirement.

## What the other branches add

| Result requested | Additional input or exact limitation |
|---|---|
| Recover the choice table from observed cells | On the full finite bounded label set, let $C(x,y)$ report a cell. Then $x\preceq y$ iff $\neg C(x,x)\lor C(x,y)$. The unique missing diagonal is the first label. The column receiving every occupied diagonal's row is the last. Seven independent tests characterize these tables. An infinite carrier needs a final column as well. [Inverse and countermodels](Recover.lean#L176) |
| Relate that table to the locked predicates | The map from labels into the ordered coordinates is injective and contained in the closed interval with both endpoints present. The proof recovers its comparisons from the cells alone, independently of their spacing. A strict exterior cell exists exactly when there are at least three distinct labels. [Common](Common.lean#L16) |
| Express the table by a binary choice | Selectivity, symmetry and associativity are independent and equivalent to the front end's triple-winner law. The cyclic tournament has the two-step collision and fails to supply a global order. Treat the ordered label model as a separate construction. [Selector](Selector.lean#L98) · [Exact equivalence](Flags.lean#L15) |
| Swap, two setpoint tests, cell criterion and boundary intersection | Given a partial order, a valid interval and a height guard inside it, these five conclusions together require exactly that the complement undo itself and preserve the interval. Even identity passes. These tests alone cannot force subtraction. [Boundary](Boundary.lean#L284) |
| Force the rational linear meridian chart | Within the specified linear class, the two outputs at $(0,1)$ and $(1,0)$ must be $(k,0)$ and $(0,k)$ with the same positive $k$. No one input-output observation suffices. This fixes two scalar coordinates only. [Chart](Chart.lean#L43) |
| Translate to matrices and physical conclusions | Positivity, comparison with a reference, a coordinate chart, scalar extension, and composition are distinct choices in [System P](../../obelisk-v6/THEORY.md#L37). The length equation appears in [Reads](../../obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L96). A free metric predicate needs an additional bridge. For the specified response family one positive reading suffices for the orientation conclusion. [External](External.lean#L37) |

The input to the cell inverse must include the entire bounded label list, including the isolated first label. If sites outside the allowed cutoff are included, the same comparison table can give different cell decisions as the cutoff changes. [Witness](Interface.lean#L68)

[Words](Words.lean#L36) and [Interface](Interface.lean#L21) also check the separate free integer module construction. In that construction alone, a distinction surviving one application and disappearing on the next is equivalent to faithful action of the eight words. The purely combinatorial classification above needs no such construction.

## Whole-library accounting

The scope is the checked v6 checkout at `ceac0e4a57cbd69af78431688a9c2bbad9e34909`, plus the separate archive listed by that checkout. The inventory includes helper results. Parallel drafts, unguarded workspaces, research prose and numerical simulations are outside the live denominator. Only this standalone package was written.

| Evidence | Result |
|---|---|
| Compiled live declarations | All 10,934 guarded theorems and 5,675 definitions matched by name. All theorem axiom sets agreed with the guards. |
| Standard Lean axioms | The union is `propext`, `Classical.choice`, `Quot.sound`. No extra kernel axioms. 700 proofs use none of the three. |
| Common project input | 579 theorem entries reference no other guarded declaration through either their statements or proofs. For example, [curvature_preserving](../../obelisk-v6/core/ObeliskV6/Bridges/CrossedJunction.lean#L123) is a computation on natural numbers. It has no binders or kernel axioms. |
| Explicit top-level premises | 4,828 theorems have at least one of 10,499 non-instance proposition binders. Structures and typeclass requirements are kept separately. |
| External inputs | 82 distinct live results carry 34 distinct external labels in the project's registry. The 77 cited, four conjecture and five certificate counts overlap. See [external inputs](data/external.json). |
| Older results | 6,751 additional archive entries were read from their guard records. No compiled-body scan or new archive build was performed. |
| Theory crosswalk | [102 corollary groups](data/theory.json) cite 730 distinct guarded names by exact spelling, including 722 theorems. Other inline strings are preserved separately. These are prose references. |

The general theory presents P1–P6 as one route. Its [dependency summary](../../obelisk-v6/THEORY.md#L2184) already singles out C24 as independent of that route. In the checked declaration graph 439 results reach at least one of the 14 locked primitive definitions, 17 reach the two port exchanges, 13 reach the signed word product, and two reach the particular named exchanges on the four labels. Counts can overlap. Separate definitions can express the same mathematics. A path measures the implementation's use of a symbol and cannot establish its logical necessity.

### Which assumptions really came out?

[Extract.lean](Extract.lean) reads the compiled environment. It contracts intervening local helpers down to the next guarded names. It follows statement and body references separately, with constructor types included for inductive declarations. It reports the explicit outer telescope, the top-level proof lambdas it can match, and Lean's `collectAxioms`. The reader uses Lean's module loader. The proof files themselves contain no axioms added by this audit.

[Drop.lean](Drop.lean) checks whether the matching bound variable is absent from both the remaining type and the proof body, including subsequent binder domains. It shifts bound indices, constructs the stronger theorem, and submits the declaration to Lean's kernel synchronously. This is a replay of the candidates in a temporary environment. The original proofs are unchanged.

- Of 89 apparent candidates in 73 proofs, **88 premises were removed in 72 kernel-checked statements**. For example, `IntrinsicBoundaryMemory.split_additivity` retains $m<n$ and loses $1\le m$. A proof about a cross-ratio drops both nonzero assumptions under Lean's total field operations. The domain interpretation of division still matters.
- One candidate remains because the statement itself depends on the proof object, `hf` in `Obelisk.Substrate.restrictKer_coe`.
- The 331 premises with no corresponding exposed proof lambda are marked unknown. Proof search, eliminating redundant typeclasses and replacing bundled definitions could yield further reductions. No remaining premise is certified necessary just because the scanner kept it.
- Two statements with a strict subset of the recorded Lean axioms in an alternative proof have separately checked substitutions in [External.lean](External.lean). This is why the printed list alone cannot answer a minimality question.

[Every live record](data/live.jsonl) · [Archive guards](data/archive.jsonl) · [Interface and replay instructions](USAGE.md)
