# A-obl-005: foundations transcript and two session dossiers

Ids below drop the prefix `A-obl-005-`.

## What the pack is

- A foundations transcript, archive date Dec 18. It is older than the Dec 20 `.obl` work.
- One figure atlas from the "Expression = AI Session = Agent" dossier, Dec 21.
- Most of the session `c_0b90a1b2e4db364e` "checked-forgetting" dossier, Dec 10 to 21.
- The main chapters on 31 words are not in this pack. They are in A-obl-003. I read parts of that pack to cover the task (001-019).

## What changed from Dec 20

- The request: each expression is a session with an LLM (001).
- One context window per expression, forever, read by no other agent (002, 007, 011).
- `model` is removed, so 32 words become 31 (003, 005). I compared the lists. The 31 are the Dec 20 list minus `model`.
- An expression occurrence, an AI session and an agent are one unit (006).
- Dec 20 said otherwise. An expression was a query, and in the live design also a participant. Those uses were to be kept typed (015). Binding an expression did not allocate a live participant (018).
- Decisions use only outputs on finite cases, because contexts cannot be inspected (008).
- Also rejected: v8's storage words (019), the v4 state design (012), sleeping agents and "check r first" (013, 014).
- None of this runs yet. The code is at the 32-word baseline (009). The session table is only planned (010).

## The algorithm in the transcript

- Two terms other than one another, with a symmetric comparison and silent self-comparison (020). On two answers this forces XOR (021).
- Comparisons must be reusable to build more. That is an assumption (022).
- A target is free to build exactly when it cancels wherever all free questions cancel (023).
- A paid crossing removes one cancellation. It cannot create missing input (024, 025).
- Inputs are reduced to possibility, otherness and composition (026), for a finite fragment only (027).
- An audit then says representation, composition and local evolution were already derived (033). The motion law is fixed (034), but nothing forces it to happen (035, 038).
- Memory is the history difference that survives into possible futures (037).
- Corrections: the first pass missed two different squaring laws (031). Bare otherness does not yet force the cone's assumptions (030).
- v8 compiled finite engines, not the full language (039). Lean does not check the Rust output itself (040).

The later statement on language is the Dec 21 chapter set. It builds on these charges but replaces v8.

## The second `.obl`

- The `c_0b90` dossier defines `.obl` as checked forgetting: compute the smallest state you must keep, or show a counterexample (041, 042).
- It uses `state` and `checkpoint`. The 31-word line rejects storage words. I saw no 31 or 32 word list in it.
- Claimed Lean results include safe local merging under sealed wiring (043) and a replay example (044).
- Its compiler does not exist yet (050).

## Contradictions and problems

1. **The Approval example does not match its own spec.** The `.obl` spec has an effect that records the target on `approve` (045). The Lean model has no effects (046). The dossier's semantics record effects. So under the spec, the two states differ after one `approve`. The claim that they tie at depth 1 and split only at depth 2 (044) holds for the Lean model, not the spec. This is my reading; I ran nothing.
2. The LaTeX file says C1, M1, C2 and C3 are all machine-checked (047). The Lean source shown has no C3, and the ledger anchors C3 elsewhere (048).
3. The written proof of T-14 (cycle-chord rigidity) contains "Wait:" and "CONTRADICTION!!" mid-argument. It looks repairable to me, but it is not clean.
4. `0x00A5` is called folded/chiral in one place and listed as achiral in another. The receipt shows it is not swap invariant.
5. The kite factor is given as 1.007686 and 1.013703. The receipt shows about 1.0137 for both cases.

## Not read, or not settled

- I read all of my own pack, all 3477 lines.
- From A-obl-003 I read lines 5550-6483 and a few Dec 20 lines only.
- I did not open the dossiers' PDF, HTML, figures, code or logs beyond the text shown. No proof or test was rerun, so "153 theorems" and "5/5 pass" are claims.
- The second dossier's local file links were never opened (051).
- I could not settle which `.obl` is meant to win. Both are dated Dec 21.
