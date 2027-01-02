# How much must be held?

Date: Dec 29, 2026. Status: draft, before audit. Nothing in the repository was changed.

## The question
The law question ended with one yes-or-no missing ("every other pair may act" or "none") and one gap ("what each goal needs at least is not proved"). Both came from worlds where everything made is kept. What changes if only a few things are held?

## The set-up
- **Hold two.** x and y are held. One acts; the other gives way to the result. This is F19's crossing on one pair, `(a, x) -> (T_a(x), a)`, up to the order of the two places. F19: "Executing the rewrite requires an admitted interaction."
- **This is a formulation, not the bare register.** Step 83 of the chain: in the bare register a firing adds an item and its target stays. F13: the difference between derivations "becomes operational only once A includes interactions that consume, disclose or alter permissions". So letting go of a thing is an added assumption.
- **Mix.** (a, b) = how many x's and how many y's a thing is made of. The meaning is the mix by twos (odd or even).

## Results
**1. In a hand of two the missing yes-or-no is gone.** [Lean: `Two.no_missing_bit`; `hand.obl`]
The present is always two others, never with their sum. A nameless law that reads which meanings are present, and permits an act at x, y, permits both acts at every later moment. With everything kept, the same premises leave it free.

**2. It never runs dry, whoever acts.** [Lean: `Two.never_again`, `Two.bigger`]
Every act makes a mix that was never made before in that history. No beat, count or record is needed.

**3. The two held things tell the whole history.** [Lean: `Two.held_tells`, `Two.makes_tells`]
Who acted at every moment can be read back from the two mixes. By meanings alone it cannot: there are only three pairs of meanings.

**4. One number is kept: exactly 1.** [Lean: `Two.always_one`]
For the mixes (a, b) and (c, d) of the two, a·d − c·b = 1 after every history. "Other" is this 1 seen by twos (`Two.always_other`).

**5. Every mix without a common factor is made next by exactly one history.** [Lean: `Two.each_once`]

**6. Who acts is a tie only at the start.** [Lean: `Tie.tie_only_at_start`, `Tie.no_who`]
By meanings no nameless law can say who acts. By size (number of parts) the two differ at every moment but the first. "The bigger acts" gives the Fibonacci sizes 1, 2, 3, 5, 8, ... (`Tie.swing_sizes`); "the smaller acts" lets one start thing act for ever.

**7. No hand of any finite size leaves nothing out.** [Lean: `Tie.every_finite_hand_misses`, `Tie.every_finite_hand_misses_at_once`, `Finite.exactly`]
For each number k there is a thing the law allows that is never in a hand of k, whatever steers it, with any memory for the steering, with x and y free to pick up again, dropping and making again allowed, and with many acts at once. For the full tree of height h used in the proof, exactly h + 2 is needed. Smallest case for a hand of two, by brute force over all allowed things up to size 6: `[[x,y],[x,[y,x]]]`, five parts, needs three. [`hands.py`]

## Taken together
| | hold two | hold k | keep everything |
|---|---|---|---|
| always something new | yes, whoever acts | yes | only with a law and a picker that go on |
| nothing left out | no | no | possible |
| is a yes-or-no missing in the law? | no | not checked | yes |

So "nothing left out" needs an unbounded number of things held. That closes a part of the gap. What the *picker* must read at least is still open.

## What is not new
The mathematics is known. Results 3 to 5 are the Stern-Brocot tree: the two matrices freely generate the 2x2 matrices of nonnegative whole numbers with determinant 1 (Nathanson calls it a folk theorem). Result 7 is a pebbling bound for full binary trees (Paterson and Hewitt 1970; Cook). The framework already had: two others stay other after every trace, and the present with the trace gives back the start (`KeepOrReplace.lean`: `never_stops`, `start_recovered`). New here, as far as I checked: that the mixes need no trace, results 1 and 6 for Obelisk's law, and result 7 for Obelisk's things.

## Files
`Two.lean`, `Finite.lean`, `Tie.lean` (Lean 4.15.0 core, no `sorry`, standard axioms; build order Bit, Start, State, Missing, Two, Finite, Tie), `look.py`, `hands.py`, `hand.obl` (4 judgments; one planted false one rejected).
