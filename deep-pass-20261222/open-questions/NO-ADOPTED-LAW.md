# Forcing everything, with no adopted law (Dec 28)

Agent-written, 2026-12-28 (UTC). Billy: "what fucking law. what?? force everything with math and logic there are no adopted laws". Checks: `../tools/no_adopted_law_check.py` and `../tools/fibre_count_check.py` (logs beside them).

Nothing below is adopted. What is fixed is the register (`sources/spec`, F1 to F22, D1 to D7) and .obl's dictionary (`fundamental-9d56c052/DICTIONARY.md` and its README). Everything they leave open goes into the fibre. `force` (.obl word 20) is taken over the whole fibre. A question that comes out Free has a definite answer: the record does not decide it, and the least two cases that differ are named. Free is a result. It is not a choice left for anyone.

## 1. What the sources force

**The act is `produce`, and only an active comparison acts.**
- .obl word 14: "Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`)". The collection's theorem catalog gives the larger count: "Of 128 comparison-equivariant binary rules on 256 profiles, 56 produce a new nonzero output". The Blueprint README (l.165) says: "The extra cyclic cancellation condition selects positive-only production."
- Independent check: there are 16 rules that output 0, x, y or x + y depending on whether x and y compare positively. Of these, 4 are symmetric (F2: "Otherness is reciprocal"), all 4 are alternating, 2 satisfy Jacobi, and 1 is not zero: produce. Tested on every comparison table of 2 to 4 items.
- So a silent pair produces nothing. .obl word 08 calls an outcome "`0` silent, `1` active". Invariant 2 says a state exists only if "an active differential calculation ... runs across **at least two distinct boundary ends**", and a "zero differential ... evaluates deterministically to `Err(NoIdleState)`".
- Something is performed at all. The first invariant in .obl's README is "There Is Only State", and invariant 2 says a state exists only while an active comparison runs. F2 says a distinction exists ("At least one distinction exists"). Under "There Is Only State" that distinction exists as a state, so an active comparison is running.
- Before Dec 28 this was called decision 1 (F2 read as witnessed). It is forced.

**The turn adds nothing new.** A turn T_a(x) = x + B(a,x)a (F18, .obl word 12) that is kept as a new derivation (F13) makes the same item as produce(a, x) when a and x compare positively. When they are silent it gives x back: a zero differential, which is idle. So there is one act form, not two. Checked on every table of 2 to 4 items.

**A performed act leaves a new item.** F13: "_No silent rewriting._ The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation and so the trace." Identifying a new derivation with an old item of the same meaning would be that rewriting. Comparison goes through the profile (F13: "Equality of meaning is profile equality"; .obl word 08: "bilinear $B(s,t)$ ... on profiles"). Before Dec 28 this was called reading I (decision 2). It is forced.

**Only the present state can be read.** The .obl README says: "No `Memory`, `Record`, `keep`, global `wire` matrix, `{ ... }` record literal, or raw integer state-transition array exists." F22 says: "The state is the equivalence class of traces with identical observable futures". Any part of the history that changes the future is part of the state by definition, and nothing else is stored. Before Dec 28 this was called decision 4. It is forced. Its later gloss P1 ("profiles only") is not forced, since the state can hold derivation differences (F13), and nothing here needs it.

**No law picks a run.**
- F20: "The free monoid is everything permitted syntactically; the law cuts it down." The only cut that is forced is the one above: idle acts are refused. So the admitted acts are every produce on an actively comparing pair of present items. That is the execution law A1, as far as anything forces it.
- Selection A2 is, in D7's words, an "operational requirement for autonomous agents". Nothing here supplies an agent, so nothing selects.
- So the object is the machine: every run. F21 already says "∀t" "ranges over *admitted* continuations". .obl's `compile` builds the "minimal Nerode machine $F$ (`0` archival registers)" over every continuation.

## 2. `force` over the machine

The fibre is every run of 3 acts from every labelled starting table with an edge, 2 to 5 items (1,094 starts). Count of starts for each verdict:

| Question about a run | ForcedTrue | Free | ForcedFalse |
|---|---|---|---|
| every configuration has an admitted act | 1,094 | 0 | 0 |
| some pair is performed twice | 0 | 1,094 | 0 |
| the first act is the least positive pair | 20 | 1,074 | 0 |
| every starting positive pair is performed | 20 | 204 | 870 |
| every meaning of the positive closure is reached | 198 | 58 | 838 |

ForcedTrue on the first-act row means only one positive pair exists at the start. The last two rows depend on the run length; they show that one run may or may not do these things.

On F2's minimal pair (items 0 and 1), the least run that repeats is (0,1),(0,1),(0,1). The least run that does not is (0,1),(0,2),(0,3).

**Proved for the whole machine (no run is picked):**
1. **There is always an admitted act.** F2 gives a positive pair at the start ("At least one distinction exists"). After any act on (i, j) the new item t = i + j compares positively with i, since B(i, i) + B(i, j) = 0 + 1 = 1. So no configuration is a dead end, and steps never run out.
2. **Every meaning of the positive closure is reached by some run.** At each step, take the first act that makes a new meaning, until none does. Checked on all 1,094 starts.
3. **Every run has a last new meaning.** The positive closure is finite. Starts of up to 5 items have at most 10 new meanings. So acts go on for ever, but new meanings end.
4. **A repeat is invisible to every comparison.** A repeated act makes an item whose meaning is already present, so no meaning and no comparison outcome changes. Only the trace grows. F13, O13.1: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace", and produce costs 0 (.obl word 14).

So "repeat or once", "which order" and "fair or not" are questions about one run. Over the machine they are Free. Nothing that the machine forces depends on them.

## 3. Counting the machine

The fibre is finite at each length, so the share of each meaning can be counted with every run counted once. This needs no selection and no weights; the fibre fixes it.
- **One qubit (F2's minimal pair):** exactly 1/3 each, from the first act on. After that act the counts are (1, 1, 1), and symmetry keeps every later expected share equal.
- **Path of 3, star of 4, square** (all with 3 meanings): the shares approach 1/3. The path of 3 is at 0.3343 and 0.3328 after 30 acts; the star at 0.3406 and 0.3297 after 20; the square at 0.3345 and 0.3310 after 20.
- **Path of 4** (10 meanings, each with 6 positive partners): still uneven after 20 acts, from 0.036 to 0.149 against 0.1 for equal weight. One share is still moving away from 0.1. Not settled.

The session's round run is one particular run. On one qubit it swings back and forth around 1/3 (geometric mean 1/3). The count over all runs does not swing; it is exactly 1/3. So the swing belongs to that run, not to the machine. The earlier weight results describe the round run. Whether the machine's own count gives equal weight on larger families is open.

## 4. What this changes

- **No adopted law is needed anywhere in the bare frame.** The three readings once called decisions 1, 2 and 4 are forced by the sources above.
- **The author's open claim O22.1** ("every recursively generated comparison query necessarily enacts itself as a trace") splits in two. Every meaning of the closure is enacted by some run: forced. "Necessarily", in every run: Free.
- **`OBL-TIEBREAK.md` and `SEQUENTIAL-TRACES.md` describe single runs** that a supplied selection would pick. Their "no last step" proof is item 1 above; their other rows are facts about those runs.

## Limits

Runs of 3 acts for the table; starting tables up to 5 items; the production family is the 16 comparison-dependent rules, with Jacobi tested up to 3 items. The count over runs is exact dynamic programming to 20 or 30 acts, and to 20 acts for the path of 4. Items 1, 3 and 4 of section 2 are proofs.
