# Worked example: does the comparison graph force its next turn?

Agent-written, 2026-12-23. Both template forms filled with one run from the record. Sources: `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` (request Dec 20, 23:59 UTC; answer Dec 21, 00:11 UTC, sections V to X); the program `obl-forced-29580/Direction.obl`; its recorded output `obl-direction-29580/Direction.json`. I did not run the collection's evaluator. I reproduced the numbers with `checks/algorithm_check.py` (checks 8 to 11).

## Internal form

- Order, exact: "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. Do not smuggle claims or definitions in here that are not sourced to actual provenance and do not use language that is not .obl approved (if using an adjacent word, say so)." (`main.md` line 2552, Dec 20, 23:59 UTC)

**0. Grounding.** Words: `case`, `read`, `other`, `change`, `covers`, `force`, `derive`, `prove`, `refute`, `turn`, `compare`, `line`, `compose`. Register: F8, F12, F15, F16, F18. Named result: `Obelisk.recovery_iff_constant_on_fibres`.

**1. Formulation.**

| Field | Content |
|---|---|
| X | two cases: `bc` (B acts on C), `cb` (C acts on B), on the chain A – B – C – D |
| S | AB, AC, AD, BC, BD, CD before the turn: 1, 0, 0, 1, 0, 1 in both cases |
| Constant 1 | not needed |
| T | AC after the turn |
| 𝒜 | the F18 turn on the graph: when i acts on j, `G'_jk = G_jk ⊕ G_ik` for k ≠ i, j |
| C | repair in bits; all three measures |
| Witness order | least pair |

**2. Premise stripped.** "Either positive direction is permitted" is kept. The claim "the graph alone forces the successor" is the one under test.

**3. Test.** `covers([AB,AC,AD,BC,BD,CD], AC)` gives Collision(0, 1): same record, AC = 1 in `bc`, 0 in `cb`.

**4. Force.** At BC = 1: AC is Both (least true 0, least false 1). `other(AC, BD)` is Is. `change(AC, BD)` is Isn't.

**5. Certificate.** `derive` returns least twin (0, 1). Recorded: `"collision":[0,1]`, `"supplement_labels":2`.

**6. Repair and test again.** Add `direction = [0,1]`. `covers([six, direction], AC)` is Determined. The recorded `derive` formula is correct but uses 20 `change` nodes; `other(bit(1), direction)` gives AC with none.

**7. Report.**
1. Forced: AC ⊕ BD = 1 and AC · BD = 0, "**Exactly one of the two new comparisons must become positive.**"; and the fused profile of a positive turn is the same in either direction.
2. Supplied: which side changes. Witness: cases `bc` and `cb`.
3. Minimum repair: one bit (frozen supplement 1, re-encoding 1, one probe). "The lower bound concerns information. **It does not establish the need for an external authority, a random generator or a separately stored bit.**"
4. Next: "**Does the distinction determining where that forced result participates next already exist somewhere in the complete operative expression?**"

**8. Outcome.** Refute (the claim that the present graph forces its successor), with a witness; and prove (the forced parity).

**9. Scope.** Four ports, one chain, one turn, the F18 graph rule. The answer at 00:40 UTC generalised parts of it (Part 3, item 17 of `ALGORITHM.md`).

## `.obl` form, as recorded

```obl
model Direction { case [bc,cb] }
read r01 = [1,1]
read r02 = [0,0]
read r03 = [0,0]
read r12 = [1,1]
read r13 = [0,0]
read r23 = [1,1]
read direction = [0,1]
read ac = [1,0]
read bd = [0,1]
prove force(r12,1,ac,"free")
refute force(r12,1,ac)
refute covers([r01,r02,r03,r12,r13,r23],ac)
refute derive([r01,r02,r03,r12,r13,r23],ac)
prove covers([r01,r02,r03,r12,r13,r23,direction],ac)
prove derive([r01,r02,r03,r12,r13,r23,direction],ac)
prove force(direction,0,ac,1)
prove force(direction,1,ac,0)
prove force(direction,0,bd,0)
prove force(direction,1,bd,1)
prove force(r12,1,other(ac,bd),1)
prove force(r12,1,change(ac,bd),0)
```

Here `r01` to `r23` are AB, AC, AD, BC, BD, CD (ports 0 to 3 are A to D).
