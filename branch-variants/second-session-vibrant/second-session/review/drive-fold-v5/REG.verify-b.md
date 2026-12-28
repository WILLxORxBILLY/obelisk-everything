# REG, check B: replacements 7 and 8 against the register

Agent-written, 2026-12-24. Checked: 29 rows of table 1, 37 of table 2, both opening sentences. I read the whole register first (preambles, README.md, ORDER.tsv, archive, status files, 737 lines of entries) and ran nothing from the collection. Scripts: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/regvb/`. Corrected rows: `REG.verify-b.json`.

## Faults, worst first (0 high, 3 medium, 18 low)

1. **Medium. Open where the entry says resolved.** Table 1, row D3, lists O3.1 to O3.4 as left open. `D3/text.md` line 19 reads "Amendment (author, resolves O3.1)" and ends "(O2.2/O3.3 resolved this way)". Table 2, row O3.3, gives no answer, though it cites the record with those words [DN-REG-19]. Same kind, low: row O2.2 of table 2; row D5 of table 1 (`D5/text.md` line 19, "Resolves O5.1").
2. **Medium. A cell says no where the thread speaks.** Table 2, row OF.3: "no, beyond the two tables". Replacement 2 of the same file makes step 3.3 say that the register reads the profiles as signed operators, as background, with DN-REG-70, the record that this row cites.
3. **Low. The word *probe*.** D3 uses it for the leaf. From the foundation on it names the argument: `_layers/01-foundation.preamble.md` line 5 [R1-register-048]. Replacement 9 gives the thread the later use. Row D3 of table 1 and rows O3.1 and O3.4 of table 2 keep the earlier one.
4. **Low. A condition lost.** Row F9: "The product is the pairing ...". `F9/text.md` line 6 gives a realization, "Available when ...". Row F18 drops "candidate" (line 22). Row F21 gives as verified that the classes are the states; line 12 verifies their number.
5. **Low. Cut short.** The fourth open bullet of F4 (line 23) is in neither table. Two of the three open points of F21 (lines 19, 20) are not in table 2. Row F7 has "4, 16, 64" with no "and so on". Row D1 gives five phrases for six items.
6. **Low. Table 2 leaves out what the register says of the item:** OF.1 (F5 line 17: resolved inside one frame only), O6.1 (D6 line 27), O4.3 (D4 line 11), O7.1 (F17 line 21: which derivation is still to be said).
7. **Low. Cells of uses.** F7 and F8 are named in step 3.17 (part B6 line 67), F18 in section 5 (part C2b line 9). Rows O1.3 and O1.6 say no; replacements 9 and 19 make steps 3.3 and 3.10 speak of the matter. On these two I am not sure.
8. **Low. Opening sentence of table 2.** "each numbered item": one row has no number. "a later entry": two answers stand in the same entry. R1 is an assumption in the register, not an open item.

## A dependency, not a fault

Six cells of uses hold only with patch 21 of `manual-patches.json` (the session's addition on F12 for part A1), which is not among the 21 replacements: "section 1" in rows D7, F12, F14 and F21 of table 1; "yes: section 1" in row O7.2 and "the first: section 1" in the last row of table 2. Without it section 1 cites none of these. Applied in memory, it cites T-reg-19 (D7), T-reg-20 (F14), R1-register-038 (F21) and seven records of F12: the cells are right if it goes in as it stands.

## What holds

- All 29 entries, in the order of ORDER.tsv, right titles, every number right.
- All 36 numbered items stand in table 2 once, with the right number and entry; every later answer that a row reports is in the entry named.
- All 156 ids print or stand in the evidence file; its 143 records are exact. Neither table holds a quote. The seven "not cited before this pass" are right.

## Notes

- The opening sentence of table 1 is right. It could add that 14 of the 29 status files name earlier evidence outside the register, mostly theorems [R1-register-018].
- Three corrected cells rest on replacements 2, 9 and 19. Uses were mapped by ids and entry names over all 16 part files; a use in other words can escape.

## Verdict

Faithful to the register. No high fault. With the corrections the tables can go in.
