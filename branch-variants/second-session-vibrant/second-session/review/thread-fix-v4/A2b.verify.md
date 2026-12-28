# A2b (section 3.3): check of the corrections

Agent-written, 2026-12-23. I did not write the corrected part. I tried to refute it.

## Verdict

The three high faults are corrected, and the sources say what the new text says. I opened every file cited for a changed sentence. Two medium faults remain, both in sentences the fixer left alone, and five low ones. One item of the reports has no entry in the list of changes.

My script: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/vA2b_math.py` (23 lines, all pass, `python3 -I`). My quote check: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/vA2b_quotes.py` (111 ids, none missing; 17 quotes, each word for word inside the record right after it).

## Faults that remain, worst first

**1. Medium. A condition is still dropped: "Beyond one cell the least record that is sensitive to order has four values for each profile".** False as written. On two cells a record with two values for each profile exists where order matters: the signed words (my check V10). The source adds a demand: every turn must lift to the record. `witness-scalar/Reduction.md` line 3: "a minimum among finite reversible records whose order matters somewhere and whose multiplication survives specified relabelings"; lines 44 to 51 state it. G1 fault 4 gave the wording.
New: "Beyond one cell, the least finite record that is sensitive to order, and that every turn can still relabel, has four values for each profile:"

**2. Medium. "So order matters already here, and it costs nothing."** The fixer added to row 6: "Read at a probe, a turn is one sum and one product." The two sentences now clash. The source of "nothing" is the dictionary's lowering, which prices the turn at zero (`DICTIONARY.md` line 197, record T-dict-19). This is the dropped condition of G5 fault 8.
New: "So order matters already here. The dictionary's lowering prices a turn at zero [T-dict-19]. Row 6 gives the reading of a turn when the actor is live."

**3. Low. Rival table, positivity: "as one comparison that fires".** The register says "At least one distinction exists" (record L03-the-start-052). That is static; the part itself says bare inequality has no event.
New: "as one pair that differs: row 1".

**4. Low. "The mark of 3.7, did any turn fire, is another bit [ST-B018-030]."** True, but the model is gone. The file (`port-holonomy-3e80/Proof.md` lines 9 to 20) changes the contract: any memory in place of a fixed group value.
New: "With any memory in place of a group value, the exact record is the end profile and another bit, the mark of 3.7: did any turn fire [ST-B018-030]."

**5. Low. Row 2: the second "Then" misleads.** It reads as if the grant alone gave four profiles. The file says "If this happens".
New: "In that case exactly four profiles occur and every rule is a sum [ST-B082-028]."

**6. Low. Survival: "not constant" is missing.** A constant result meets the sentence as written. The file says "Every nonconstant surviving binary distinction" (Fork-S13 file, line 277).
New: "Survival. A yes-or-no result that is not constant, built from two readings that share a part,"

**7. Low. Quote marks for terms** in the last line. The rule asks for italics: "I use *profile* and *sign* to keep them apart."

These changes add about 35 words. The part stands at 2,363 of 2,365, so the writer must allow that or cut elsewhere.

## Not handled in the list of changes

- G5 fault 24, the item for 3.3, "With one more use": "A permission record reaches the same S-then-D step [ST-B039-024]." No entry. The record holds in its own model (`context-1220/README.md` line 54: a path of three sites, labels modulo four). Add it or reject it with a reason.
- "Only the one-cell table that marks all three meets D (**my check**)" has no number and is not in `thread_math_check.py`. The mathematics holds (my check V4). The writer must add it there.
- "Under that symmetry alone an ordered contact has five policies" and "Written proof, parts kernel-checked by its account" still have no id. Both are true to their files (`primitive-lift/README.md` lines 15 to 23; `clock-standing-3e80/Proof.md` line 89).

## What I confirmed

- **Binary x sign paragraph.** `clock-standing-3e80/Proof.md` lines 41 to 59 and 85 to 89 carry every condition and the limit on closed histories. My check V5: dimension 2 on one cell, 5 on two.
- **The line of 12 December.** Both cited files say it. In the rival row, "which sign table [T-fnd-02]" is a reading; I let it stand.
- **Row 3.** Both sources carry their condition. My checks V1 to V3: 6 and 720 maps keep every comparison; under either condition only rest and the turn remain.
- **Row 2, which table, the basis turns, the grade, D R L, row 6.** Each new statement is in its file at the cited line (my checks V4, V6, V7, V8).
- **Rules.** No "ladder" or "chain". No row derived from another. No sorting by who wrote a text. All 15 new records are exact.
- **Rejections.** Those for length are fair. None hides a condition, except the one in fault 1.

## Not checked

I read the unchanged bullets "From comparison alone", "With the four put on a line", "With one more use" and "A lossless step" against their records only. I did not open the files of the rival rows that did not change. Nobody rebuilt a proof.
