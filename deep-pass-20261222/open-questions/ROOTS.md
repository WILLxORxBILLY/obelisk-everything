# How the witness and continuation chain is rooted in the register and .obl (Dec 24)

Agent-written, 2026-12-24. Billy asked how any of this is rooted in .obl logic and definitions and the theory itself. Checks: `../tools/roots_check.py` (349 random comparison tables, 2 to 7 items), plus the earlier `step_check.py`, `witness_check.py`, `witness_item_check.py`, and the other session's `continuation.py` (rerun here). Quotes Q306 to Q315 are new, all exact.

## The chain, level by level

**0. The language.** "There is one kind of expression: a query." (Q306). One constructor, `other`, which is XOR, and "Self-cancelling: `other(p,p)` is the constant-0 query. Nothing is other than itself." (Q307). One rule for what must survive, D4: R ⊢ q. One paid operation, D5's `change` (AND).

**1. Items and comparison (F1 to F3).** "Items have no required internal representation; they may be specified entirely by their relationships." (Q299). D is self-silent and symmetric, with "At least one distinction exists" (Q275). Each item a gives a query, its profile, D(a, −).

**2. The space (F4 to F8).** Profiles combine by `other`: "The generated profiles form a binary vector space" (Q308). Comparison is carried to them: "Extend D bilinearly through both arguments:" (Q309), which is the .obl word `compare`: "Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles." (Q311).
- Derived and checked: pairing any generated profile v with the profile of item b gives v's own outcome at b. So B is alternating and non-degenerate on V: only the zero profile is silent to everything.
- So the binary alternating space every check used is F7 and F8, not a model brought in from outside. Only its size was chosen. N = 4 is the smallest, the four charges of F5 from one positive pair; N = 16 is a larger case.

**3. The step (F18; .obl `turn` and `produce`).** `turn`: "Endogenous transvection $T_a(x) = x \oplus B(a,x)a$" (Q312). `produce`: "Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$" (Q313). Derived from levels 1 and 2 and checked:
- B(T_a x, x) = B(a, x): the turned target is other to its former self by exactly the comparison.
- A probe p sees the change by B(a, x)·B(p, a).
- `produce` is the turned target when the comparison is positive, and zero when it is silent. So a positive encounter produces something, and a silent one produces nothing.
- What it produces is other to both its inputs.
- The turn undoes itself (self-silence), so the current state cannot show whether a turn fired.

**4. Record and trace (D4, F15, F20 to F22).** F15 calls a separating pair a witness (Q290). "A trace is an ordered collection of enacted interactions" (Q300), combined by concatenation, which never cancels (Q301). .obl has no stored record: "No `Memory`, `Record`, `keep`, global `wire` matrix" (Q315). So in .obl the kept witness can only be the trace.

*Correction to version 38:* I wrote that the record step is "supplied". F20 already gives it: the trace is the record of enacted interactions, and it does not cancel. What F20 does not give is that an interaction is enacted.

**5. The two decisions (Billy, Dec 24).**
- F2 read as witnessed: at least one comparison with outcome 1 was performed.
- Reading I (adopted in the other session, `beal-pickup-20261223/NEW-RESULTS.md` section 11, branch `claude/charming-lamport-jwhw0a`): a performed trace is a new item. It rests on D1 (Q306), F21 ("The trace now defines a query.", Q289) and F13's "The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation and so the trace." (Q310).

**6. Continuation.** A performed positive encounter of x and y leaves a trace whose profile is `produce(x, y)` = x + y. Under reading I that trace is a new item. It has the same comparison row as the old item x + y, so swapping the two is a symmetry of the comparison table. With the symmetry premise, a comparison the old item took part in must also happen for the new one. The new item is other to both x and y, so such comparisons exist and are positive. They need the trace first, so they come after it. Hence no last step. Rerun here: at N = 16, 120 trace items, and 1,920 new comparisons forced, touching all of them.

## The one link not stated in the register

**The symmetry premise** (what is performed treats items with the same comparison row alike). My reading of its root: F13 makes the profile the meaning. If the law of what happens (A1) sees only meanings, two items with one meaning must be treated alike, and that is the symmetry premise. So items are derivations (reading I), and the law sees meanings (F13). This is my reading, not a register statement.

## Correction to version 39

The fact stands: a kept witness shows every probe exactly what its actor shows. But the conclusion I drew, that witnessing alone forces no more steps and continuation must come from A1, holds only under reading E. Under reading I, which Billy adopted, that same equality of rows is what makes the swap a symmetry and forces the next step. I withdraw "continuation must come from A1".

## Naming clash

The .obl word `witness` (word 15) is a different thing: "Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$" (Q314), a test of attachment to a shared port. The witness here is F15's separating pair, made by an enacted `produce`. Better to call it a "witnessed comparison".

## Limits

- Exhaustive checks at N = 4 and 16; the level-2 derivation on 349 random tables of up to 7 items.
- The .obl claim that `produce` is "Jacobi-unique" was not rerun here.
