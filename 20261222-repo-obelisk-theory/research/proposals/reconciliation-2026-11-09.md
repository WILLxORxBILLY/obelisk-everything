# Reconciliation of the claim ledgers, 2026-11-09

Read-only inventory of the working tree at `260eebb`. Nothing in this file was applied. No other file was edited. `claims_register.py build` was not run. Every count below was taken from the files in this checkout.

## Canonical span list

A span is one claim with one status and one authority, keyed by `(path, line range, sub-item)`. Where a register row's stored line still contains its sentence, that line is the key. Where the stored line is a different sentence and the sentence is found elsewhere in a file the row already cites, the key is the line that now holds the sentence, and the mark is incomplete-in-ledger because the register still points at the old line. Signature rows and ontology rows are included so they are not silently missing. Their files say the items are PROPOSED, so they are deferred. A basis of R on those rows is not treated as a ruling of the row.

Marks. **represented**: the register has a row, the locus text is that sentence, and the row has one status together with one approval key. **unresolved**: the locus is coherent, and the row is explicitly unapproved with no approval key, or the proof status and the adoption status are not one status, or the row reopens a claim. **deferred**: the item is explicitly not a ruled claim (PROPOSED file, ADDED basis, a conditional theorem whose condition is not selected, pending text, or a binding that says the item is not a theory claim). **incomplete-in-ledger**: the claim has a home, and the register has no row for it, or the stored locator has no line range, or the stored line does not state the sentence, or the path does not resolve.

Observed ledger sizes. `theory/CLAIMS.jsonl` has 285 rows: carrier 201, conjecture 39, hypothesis 17, claim-map 20, editorial 7, approval-text 1. Statuses: approved 199, unapproved 64, retired 22. `theory/proofs/claim-map.json` has 33 claims: proved 27, encoding_limit 3, conditional 1, hypothesis_not_asserted 1, candidate_not_selected 1. `theory/APPROVALS.jsonl` has 130 rows and 130 distinct keys. `theory/formalization/ONTOLOGY.json` has status PROPOSED, 42 node types, 54 edge types, and 34 invariants. `theory/formalization/SIGNATURE.md` has 74 table rows and 4 further items that appear only in prose (Σ-F26, Σ-F27, Σ-F28, Σ-P14), 78 identifiers in all. The figure 74 matches the table and leaves those four out. `theory/formalization/RULES.md` has 61 numbered rows: A1–A13, D1–D16, T1–T32. Conjecture files C-001–C-039 are 39 files. Numbered sub-claims with their own parenthetical status tag occur only in C-035–C-039: 3, 4, 5, 6, and 6 items, 24 in all. No earlier conjecture file has that form.

`SIGNATURE.md` opens with “Status: every item in this file is PROPOSED.” `ONTOLOGY.json` has `"status": "PROPOSED"` and says every node, edge, and invariant is PROPOSED. Those rows are deferred. `RULES.md` says the encoding was approved in five items on 2026-10-11 and not ratified, and also that the encoding stays PROPOSED until Will approves it. A numbered row is a span at its table line. When that line is the carrier of a register row, the two are the same span and the table names the register id. T27–T32 stay conditional on a drawing rule the file says is not selected; the register carries them as conditional statements.

Register rows as spans: 285. represented 203, unresolved 11, incomplete-in-ledger 71, deferred 0. The 71 incomplete rows are 39 conjecture rows (the stored line is the title, or the approved sentence is not in the file), 17 hypothesis rows (the path is not on disk), 14 carrier rows whose cited line no longer states the sentence, and the full-cone claim-map row, whose entry stored no line range.
Claim-map claims with no register row: 13. Conjecture sub-claims: 24. RULES rows that are not already a matching carrier of a register row: 0. Extra RULES prose spans with no matching register row: 0. Signature items: 78, all deferred. Ontology items: 130, all deferred. Carrier lines that cite a W-id and match no register sentence: 43.

### Register rows

The sub-item is the register id. A note is present when the stored line is stale, the path does not resolve, or the row has no single authority.

| sub-item | path | lines | status | authority | mark | note |
|---|---|---|---|---|---|---|
| CL-001 | theory/CURRENT-POSITION.md | 13 | approved | S41 | represented | — |
| CL-002 | theory/CURRENT-POSITION.md | 15 | approved | S41 | represented | stale theory/THEORY.md:28-28 |
| CL-003 | theory/CURRENT-POSITION.md | 17 | approved | S41 | represented | stale theory/THEORY.md:36-41, theory/THEORY.md:1-1, theory/THEORY.md:41-41 |
| CL-004 | theory/CURRENT-POSITION.md | 19 | approved | S44 | represented | stale theory/CURRENT-POSITION.md:150-150, theory/THEORY.md:30-30 |
| CL-005 | theory/CURRENT-POSITION.md | 23 | approved | W-018 | represented | stale theory/THEORY.md:49-49 |
| CL-006 | theory/CURRENT-POSITION.md | 25 | retired | S47 | incomplete-in-ledger | cited line does not state this sentence |
| CL-007 | theory/CURRENT-POSITION.md | 27 | approved | S49 | incomplete-in-ledger | cited line does not state this sentence |
| CL-008 | theory/CURRENT-POSITION.md | 29 | retired | S40 | represented | stale theory/THEORY.md:55-55 |
| CL-009 | theory/CURRENT-POSITION.md | 31 | retired | S47 | incomplete-in-ledger | cited line does not state this sentence |
| CL-010 | theory/CURRENT-POSITION.md | 33 | approved | S46 | represented | stale theory/CURRENT-POSITION.md:140-140, theory/THEORY.md:86-86 |
| CL-011 | theory/CURRENT-POSITION.md | 35 | retired | W-008 | incomplete-in-ledger | cited line does not state this sentence |
| CL-012 | theory/CURRENT-POSITION.md | 37 | approved | S48 | represented | stale theory/THEORY.md:47-47, theory/THEORY.md:59-61 |
| CL-013 | theory/CURRENT-POSITION.md | 39 | approved | S40 | represented | stale theory/THEORY.md:67-71 |
| CL-014 | theory/CURRENT-POSITION.md | 45 | approved | S40 | represented | — |
| CL-015 | theory/CURRENT-POSITION.md | 47 | approved | S40 | represented | stale theory/THEORY.md:369-369 |
| CL-016 | theory/CURRENT-POSITION.md | 49 | approved | S49 | represented | stale theory/THEORY.md:75-84, theory/THEORY.md:100-104 |
| CL-017 | theory/CURRENT-POSITION.md | 51 | approved | S49 | represented | stale theory/THEORY.md:75-84 |
| CL-018 | theory/CURRENT-POSITION.md | 53 | approved | S40 | represented | stale theory/THEORY.md:73-73, theory/THEORY.md:82-82 |
| CL-019 | theory/CURRENT-POSITION.md | 55 | approved | S40 | represented | stale theory/THEORY.md:73-73, theory/THEORY.md:82-82 |
| CL-020 | theory/CURRENT-POSITION.md | 57 | approved | S40 | represented | stale theory/THEORY.md:73-73, theory/THEORY.md:82-82 |
| CL-021 | theory/CURRENT-POSITION.md | 59 | approved | S49 | represented | stale theory/THEORY.md:73-73, theory/THEORY.md:82-82 |
| CL-022 | theory/CURRENT-POSITION.md | 61 | approved | W-017 | represented | stale theory/THEORY.md:110-110 |
| CL-023 | theory/CURRENT-POSITION.md | 63 | approved | S40 | represented | — |
| CL-024 | theory/CURRENT-POSITION.md | 65 | approved | S40 | represented | stale theory/THEORY.md:140-140, theory/THEORY.md:284-284 |
| CL-025 | theory/CURRENT-POSITION.md | 67 | approved | S49 | represented | stale theory/THEORY.md:26-26, theory/THEORY.md:92-98 |
| CL-026 | theory/CURRENT-POSITION.md | 69 | retired | S50 | represented | stale theory/THEORY.md:116-125, theory/THEORY.md:127-138 |
| CL-027 | theory/CURRENT-POSITION.md | 71 | approved | S40 | represented | stale theory/THEORY.md:142-142, theory/THEORY.md:383-389 |
| CL-028 | theory/CURRENT-POSITION.md | 73 | approved | S50 | represented | stale theory/THEORY.md:383-389 |
| CL-029 | theory/CURRENT-POSITION.md | 77 | approved | INTERIOR | represented | — |
| CL-030 | theory/CURRENT-POSITION.md | 79 | approved | INTERIOR | represented | stale theory/THEORY.md:258-282 |
| CL-031 | theory/CURRENT-POSITION.md | 83 | approved | INTERIOR | represented | stale theory/THEORY.md:258-282 |
| CL-032 | theory/CURRENT-POSITION.md | 85 | retired | INTERIOR | incomplete-in-ledger | cited line does not state this sentence |
| CL-033 | theory/CURRENT-POSITION.md | 89 | approved | INTERIOR | represented | stale theory/THEORY.md:258-282 |
| CL-034 | theory/CURRENT-POSITION.md | 91 | approved | INTERIOR | represented | stale theory/THEORY.md:288-303 |
| CL-035 | theory/CURRENT-POSITION.md | 100 | approved | INTERIOR | represented | stale theory/THEORY.md:305-325, theory/THEORY.md:389-389 |
| CL-036 | theory/CURRENT-POSITION.md | 102 | retired | INTERIOR | represented | stale theory/THEORY.md:61-61, theory/THEORY.md:296-296, theory/THEORY.md:329-329, theory/THEORY.md:398-398… |
| CL-037 | theory/CURRENT-POSITION.md | 104 | approved | INTERIOR | represented | stale theory/THEORY.md:331-331 |
| CL-038 | theory/CURRENT-POSITION.md | 108 | approved | W-019 | represented | — |
| CL-039 | theory/CURRENT-POSITION.md | 110 | approved | S41 | represented | stale theory/THEORY.md:146-146, theory/THEORY.md:166-166 |
| CL-040 | theory/CURRENT-POSITION.md | 112 | approved | S41 | represented | stale theory/THEORY.md:146-146, theory/THEORY.md:166-166 |
| CL-041 | theory/CURRENT-POSITION.md | 114 | approved | S41 | represented | stale theory/THEORY.md:148-148, theory/THEORY.md:162-162 |
| CL-042 | theory/CURRENT-POSITION.md | 116 | approved | S41 | represented | stale theory/THEORY.md:166-166, theory/THEORY.md:409-409 |
| CL-043 | theory/CURRENT-POSITION.md | 118 | approved | S44 | represented | stale theory/CURRENT-POSITION.md:146-146, theory/THEORY.md:150-160 |
| CL-044 | theory/CURRENT-POSITION.md | 120 | approved | S44 | represented | stale theory/CURRENT-POSITION.md:154-154, theory/THEORY.md:148-148, theory/THEORY.md:164-164 |
| CL-045 | theory/CURRENT-POSITION.md | 122 | approved | S48 | represented | stale theory/CURRENT-POSITION.md:247-247, theory/THEORY.md:148-148, theory/THEORY.md:164-164 |
| CL-046 | theory/CURRENT-POSITION.md | 126 | approved | S42 | represented | stale theory/THEORY.md:186-190, theory/THEORY.md:335-335 |
| CL-047 | theory/CURRENT-POSITION.md | 128 | approved | S42 | represented | stale theory/THEORY.md:192-198 |
| CL-048 | theory/CURRENT-POSITION.md | 130 | approved | S45 | represented | stale theory/THEORY.md:192-198 |
| CL-049 | theory/CURRENT-POSITION.md | 132 | approved | S45 | represented | stale theory/THEORY.md:192-198 |
| CL-050 | theory/CURRENT-POSITION.md | 134 | approved | S42 | represented | — |
| CL-051 | theory/CURRENT-POSITION.md | 138 | approved | S42 | represented | stale theory/THEORY.md:55-55, theory/THEORY.md:57-57 |
| CL-052 | theory/CURRENT-POSITION.md | 142 | approved | S44 | represented | stale theory/THEORY.md:210-217 |
| CL-053 | theory/CURRENT-POSITION.md | 144 | approved | S44 | represented | stale theory/THEORY.md:208-217, theory/THEORY.md:242-252 |
| CL-054 | theory/CURRENT-POSITION.md | 148 | approved | S44 | represented | stale theory/THEORY.md:170-176 |
| CL-055 | theory/CURRENT-POSITION.md | 152 | approved | S44 | represented | stale theory/CURRENT-POSITION.md:245-245, theory/THEORY.md:200-200 |
| CL-056 | theory/CURRENT-POSITION.md | 156 | approved | S44 | represented | stale theory/THEORY.md:200-200 |
| CL-057 | theory/CURRENT-POSITION.md | 162 | approved | S42 | represented | stale theory/THEORY.md:219-238 |
| CL-058 | theory/CURRENT-POSITION.md | 164 | approved | S42 | represented | stale theory/THEORY.md:219-238 |
| CL-059 | theory/CURRENT-POSITION.md | 171 | approved | S42 | represented | stale theory/THEORY.md:219-238 |
| CL-060 | theory/CURRENT-POSITION.md | 173 | approved | S42 | represented | stale theory/THEORY.md:208-217, theory/THEORY.md:242-252 |
| CL-061 | theory/CURRENT-POSITION.md | 179 | approved | S42 | represented | stale theory/THEORY.md:242-252 |
| CL-062 | theory/CURRENT-POSITION.md | 183 | approved | S42 | represented | stale theory/THEORY.md:43-43 |
| CL-063 | theory/CURRENT-POSITION.md | 185 | approved | S42 | represented | stale theory/THEORY.md:43-43, theory/THEORY.md:202-202 |
| CL-064 | theory/CURRENT-POSITION.md | 187 | approved | S42 | represented | stale theory/THEORY.md:254-254 |
| CL-065 | theory/CURRENT-POSITION.md | 193 | approved | S30 | represented | stale theory/THEORY.md:142-142, theory/THEORY.md:337-344, theory/THEORY.md:348-348 |
| CL-066 | theory/CURRENT-POSITION.md | 195 | approved | S30 | represented | stale theory/THEORY.md:346-346 |
| CL-067 | theory/CURRENT-POSITION.md | 197 | approved | S30 | represented | stale theory/THEORY.md:350-350 |
| CL-068 | theory/CURRENT-POSITION.md | 199 | approved | S30 | represented | stale theory/THEORY.md:350-350 |
| CL-069 | theory/CURRENT-POSITION.md | 205 | approved | S31 | represented | stale theory/THEORY.md:375-381 |
| CL-070 | theory/CURRENT-POSITION.md | 207 | approved | S31 | represented | stale theory/THEORY.md:375-381 |
| CL-071 | theory/CURRENT-POSITION.md | 209 | approved | S51 | represented | — |
| CL-072 | theory/CURRENT-POSITION.md | 211 | approved | S31 | represented | — |
| CL-073 | theory/CURRENT-POSITION.md | 213 | approved | S31 | represented | — |
| CL-074 | theory/CURRENT-POSITION.md | 217 | approved | S52 | represented | stale theory/THEORY.md:206-206 |
| CL-075 | theory/CURRENT-POSITION.md | 227 | retired | S32 | represented | stale theory/THEORY.md:407-407 |
| CL-076 | theory/CURRENT-POSITION.md | 229 | approved | S32 | represented | stale theory/THEORY.md:407-407 |
| CL-077 | theory/CURRENT-POSITION.md | 231 | approved | S32 | represented | stale theory/THEORY.md:51-51, theory/THEORY.md:409-409 |
| CL-078 | theory/CURRENT-POSITION.md | 233 | approved | S32 | represented | — |
| CL-079 | theory/CURRENT-POSITION.md | 239 | approved | S35 | represented | stale theory/THEORY.md:367-367 |
| CL-080 | theory/CURRENT-POSITION.md | 241 | approved | S35 | represented | stale theory/THEORY.md:371-371 |
| CL-081 | theory/CURRENT-POSITION.md | 243 | approved | S35 | represented | — |
| CL-082 | theory/CURRENT-POSITION.md | 255 | approved | S41 | represented | — |
| CL-083 | theory/CURRENT-POSITION.md | 259 | approved | S41 | represented | stale theory/THEORY.md:399-399 |
| CL-084 | theory/CURRENT-POSITION.md | 263 | approved | S41 | represented | — |
| CL-085 | theory/CURRENT-POSITION.md | 267 | approved | S39 | represented | stale theory/THEORY.md:401-403 |
| CL-086 | theory/CURRENT-POSITION.md | 269 | retired | S39 | represented | stale theory/THEORY.md:393-401 |
| CL-087 | theory/CURRENT-POSITION.md | 281 | approved | S45 | incomplete-in-ledger | ledger points at theory/CURRENT-POSITION.md:273-273; sentence is at theory/CURRENT-POSITION.md:281 |
| CL-088 | theory/CURRENT-POSITION.md | 273 | retired | S50 | incomplete-in-ledger | cited line does not state this sentence |
| CL-089 | theory/CURRENT-POSITION.md | 285 | approved | S39 | incomplete-in-ledger | ledger points at theory/CURRENT-POSITION.md:277-277; sentence is at theory/CURRENT-POSITION.md:285 |
| CL-090 | theory/CURRENT-POSITION.md | 287 | approved | S39 | incomplete-in-ledger | ledger points at theory/CURRENT-POSITION.md:279-279; sentence is at theory/CURRENT-POSITION.md:287 |
| CL-091 | theory/CURRENT-POSITION.md | 289 | approved | S39 | incomplete-in-ledger | ledger points at theory/CURRENT-POSITION.md:281-281; sentence is at theory/CURRENT-POSITION.md:289 |
| CL-092 | theory/formalization/RULES.md | 17 | approved | S52 | represented | — |
| CL-093 | theory/formalization/RULES.md | 18 | approved | S52 | represented | — |
| CL-094 | theory/formalization/RULES.md | 19 | approved | S52 | represented | — |
| CL-095 | theory/formalization/RULES.md | 20 | approved | S52 | represented | — |
| CL-096 | theory/formalization/RULES.md | 21 | approved | S52 | represented | — |
| CL-097 | theory/formalization/RULES.md | 22 | approved | S52 | represented | — |
| CL-098 | theory/formalization/RULES.md | 23 | approved | S52 | represented | — |
| CL-099 | theory/formalization/RULES.md | 24 | approved | S52 | represented | — |
| CL-100 | theory/formalization/RULES.md | 25 | approved | S52 | represented | — |
| CL-101 | theory/formalization/RULES.md | 26 | retired | S52 | represented | — |
| CL-102 | theory/formalization/RULES.md | 27 | approved | S52 | represented | — |
| CL-103 | theory/formalization/RULES.md | 28 | approved | S52 | represented | — |
| CL-104 | theory/formalization/RULES.md | 29 | approved | S52 | represented | — |
| CL-105 | theory/formalization/RULES.md | 32 | approved | S52 | represented | — |
| CL-106 | theory/formalization/RULES.md | 33 | approved | S52 | represented | — |
| CL-107 | theory/formalization/RULES.md | 34 | approved | S52 | represented | — |
| CL-108 | theory/formalization/RULES.md | 35 | approved | S52 | represented | — |
| CL-109 | theory/formalization/RULES.md | 36 | approved | S52 | represented | — |
| CL-110 | theory/formalization/RULES.md | 37 | approved | S52 | represented | — |
| CL-111 | theory/formalization/RULES.md | 43 | approved | S52 | represented | — |
| CL-112 | theory/formalization/RULES.md | 44 | approved | S52 | represented | — |
| CL-113 | theory/formalization/RULES.md | 45 | approved | S52 | represented | — |
| CL-114 | theory/formalization/RULES.md | 46 | approved | S52 | represented | — |
| CL-115 | theory/formalization/RULES.md | 47 | approved | S52 | represented | — |
| CL-116 | theory/formalization/RULES.md | 48 | approved | S52 | represented | — |
| CL-117 | theory/formalization/RULES.md | 49 | approved | S52 | represented | — |
| CL-118 | theory/formalization/RULES.md | 50 | approved | S52 | represented | — |
| CL-119 | theory/formalization/RULES.md | 51 | retired | S52 | represented | — |
| CL-120 | theory/formalization/RULES.md | 52 | retired | S52 | represented | — |
| CL-121 | theory/formalization/RULES.md | 59 | approved | S52 | represented | — |
| CL-122 | theory/formalization/RULES.md | 72 | approved | S52 | represented | — |
| CL-123 | theory/formalization/RULES.md | 73 | approved | S52 | represented | — |
| CL-124 | theory/formalization/RULES.md | 74 | approved | S52 | represented | — |
| CL-125 | theory/formalization/RULES.md | 75 | approved | S52 | represented | — |
| CL-126 | theory/formalization/RULES.md | 76 | approved | S52 | represented | — |
| CL-127 | theory/formalization/RULES.md | 77 | approved | S52 | represented | — |
| CL-128 | theory/formalization/RULES.md | 83 | approved | S52 | represented | — |
| CL-129 | theory/formalization/RULES.md | 84 | approved | S52 | represented | — |
| CL-130 | theory/formalization/RULES.md | 85 | approved | S52 | represented | — |
| CL-131 | theory/formalization/RULES.md | 86 | approved | S52 | represented | — |
| CL-132 | theory/formalization/RULES.md | 87 | approved | S52 | represented | — |
| CL-133 | theory/formalization/RULES.md | 88 | approved | S52 | represented | — |
| CL-134 | theory/formalization/RULES.md | 89 | approved | S52 | represented | — |
| CL-135 | theory/formalization/RULES.md | 90 | approved | S52 | represented | — |
| CL-136 | theory/formalization/RULES.md | 91 | approved | S52 | represented | — |
| CL-137 | theory/formalization/RULES.md | 92 | approved | S52 | represented | — |
| CL-138 | theory/formalization/RULES.md | 93 | approved | S52 | represented | — |
| CL-139 | theory/formalization/RULES.md | 94 | approved | S52 | represented | — |
| CL-140 | theory/formalization/RULES.md | 95 | approved | S52 | represented | — |
| CL-141 | theory/formalization/RULES.md | 96 | approved | S52 | represented | — |
| CL-142 | theory/formalization/RULES.md | 97 | approved | S52 | represented | — |
| CL-143 | theory/formalization/RULES.md | 98 | approved | S52 | represented | — |
| CL-144 | theory/formalization/RULES.md | 99 | approved | S52 | represented | — |
| CL-145 | theory/formalization/RULES.md | 104 | approved | INTERIOR | represented | — |
| CL-146 | theory/formalization/RULES.md | 105 | approved | INTERIOR | represented | — |
| CL-147 | theory/formalization/RULES.md | 106 | approved | INTERIOR | represented | — |
| CL-148 | theory/formalization/RULES.md | 107 | approved | INTERIOR | represented | — |
| CL-149 | theory/formalization/RULES.md | 108 | approved | INTERIOR | represented | — |
| CL-150 | theory/formalization/RULES.md | 114 | approved | INTERIOR | represented | — |
| CL-151 | theory/formalization/RULES.md | 115 | approved | INTERIOR | represented | — |
| CL-152 | theory/formalization/RULES.md | 116 | approved | INTERIOR | represented | — |
| CL-153 | theory/formalization/RULES.md | 117 | approved | INTERIOR | represented | — |
| CL-154 | theory/formalization/RULES.md | 118 | approved | INTERIOR | represented | — |
| CL-155 | theory/formalization/RULES.md | 119 | approved | INTERIOR | represented | — |
| CL-156 | theory/formalization/RULES.md | 121 | approved | W-009 | represented | — |
| CL-157 | theory/formalization/RULES.md | 127 | approved | INTERIOR | represented | — |
| CL-158 | theory/formalization/RULES.md | 128 | approved | INTERIOR | represented | — |
| CL-159 | theory/formalization/RULES.md | 129 | approved | INTERIOR | represented | — |
| CL-160 | theory/formalization/RULES.md | 130 | approved | INTERIOR | represented | — |
| CL-161 | theory/formalization/RULES.md | 131 | approved | INTERIOR | represented | — |
| CL-162 | theory/formalization/RULES.md | 132 | approved | INTERIOR | represented | — |
| CL-163 | theory/formalization/RULES.md | 133 | approved | INTERIOR | represented | — |
| CL-164 | theory/formalization/RULES.md | 134 | approved | INTERIOR | represented | — |
| CL-165 | theory/formalization/RULES.md | 135 | approved | INTERIOR | represented | — |
| CL-166 | theory/formalization/RULES.md | 139 | approved | INTERIOR | represented | — |
| CL-167 | theory/formalization/RULES.md | 150 | approved | INTERIOR | represented | — |
| CL-168 | theory/formalization/RULES.md | 143 | approved | INTERIOR | represented | — |
| CL-169 | theory/formalization/RULES.md | 144 | approved | INTERIOR | represented | — |
| CL-170 | theory/formalization/RULES.md | 145 | approved | INTERIOR | represented | — |
| CL-171 | theory/formalization/RULES.md | 146 | approved | INTERIOR | represented | — |
| CL-172 | theory/formalization/RULES.md | 147 | approved | INTERIOR | represented | — |
| CL-173 | theory/formalization/RULES.md | 148 | approved | INTERIOR | represented | — |
| CL-174 | theory/formalization/RULES.md | 154 | approved | INTERIOR | represented | — |
| CL-175 | theory/formalization/RULES.md | 155 | approved | INTERIOR | represented | — |
| CL-176 | theory/formalization/RULES.md | 156 | retired | INTERIOR | represented | — |
| CL-177 | theory/formalization/RULES.md | 157 | approved | INTERIOR | represented | — |
| CL-178 | theory/formalization/RULES.md | 158 | approved | INTERIOR | represented | — |
| CL-179 | theory/formalization/RULES.md | 159 | approved | INTERIOR | represented | — |
| CL-180 | theory/formalization/RULES.md | 163 | approved | W-004 | represented | — |
| CL-181 | theory/formalization/RULES.md | 167 | retired | none | unresolved | — |
| CL-182 | theory/THEORY.md | 369 | approved | S39 | incomplete-in-ledger | cited line does not state this sentence |
| CL-183 | theory/THEORY.md | 32 | approved | W-005 | represented | — |
| CL-184 | theory/THEORY.md | 59 | retired | W-007 | incomplete-in-ledger | cited line does not state this sentence |
| CL-185 | theory/THEORY.md | 198 | approved | W-003 | represented | — |
| CL-186 | theory/THEORY.md | 284 | approved | W-002 | represented | — |
| CL-187 | theory/THEORY.md | 337 | approved | W-011 | represented | — |
| CL-188 | theory/THEORY.md | 356 | approved | W-010 | represented | — |
| CL-189 | theory/THEORY.md | 379 | approved | W-006 | represented | — |
| CL-190 | theory/CURRENT-POSITION.md | 31 | retired | S47 | represented | stale theory/THEORY.md:53-53, theory/THEORY.md:59-61 |
| CL-191 | theory/CURRENT-POSITION.md | 227 | approved | S32 | represented | stale theory/THEORY.md:407-407 |
| CL-192 | theory/CURRENT-POSITION.md | 29 | approved | S54 | represented | stale theory/THEORY.md:55-55 |
| CL-193 | theory/CURRENT-POSITION.md | 31 | approved | S54 | represented | stale theory/THEORY.md:53-53, theory/THEORY.md:59-61 |
| CL-194 | theory/CURRENT-POSITION.md | 35 | approved | S54 | incomplete-in-ledger | cited line does not state this sentence |
| CL-195 | theory/CURRENT-POSITION.md | 69 | approved | S54 | represented | stale theory/THEORY.md:116-125, theory/THEORY.md:127-138 |
| CL-196 | theory/CURRENT-POSITION.md | 85 | retired | INTERIOR | represented | stale theory/THEORY.md:258-282 |
| CL-197 | theory/CURRENT-POSITION.md | 269 | approved | S54 | represented | stale theory/THEORY.md:393-401 |
| CL-198 | theory/CURRENT-POSITION.md | 283 | approved | S54 | incomplete-in-ledger | ledger points at theory/CURRENT-POSITION.md:275-275; sentence is at theory/CURRENT-POSITION.md:283 |
| CL-199 | theory/CURRENT-POSITION.md | 85 | approved | INTERIOR | represented | stale theory/THEORY.md:258-282 |
| CL-200 | theory/CURRENT-POSITION.md | 271 | retired | W-014 | represented | — |
| CL-201 | theory/CURRENT-POSITION.md | 271 | retired | W-014 | represented | — |
| CL-202 | theory/CURRENT-POSITION.md | 271 | retired | W-014 | represented | — |
| CL-203 | theory/CURRENT-POSITION.md | 271 | approved | W-014 | represented | — |
| CL-204 | theory/CURRENT-POSITION.md | 102 | retired | INTERIOR | represented | stale theory/THEORY.md:61-61, theory/THEORY.md:296-296, theory/THEORY.md:329-329, theory/THEORY.md:398-398… |
| CL-205 | theory/formalization/RULES.md | 156 | approved | W-015 | represented | — |
| CL-206 | theory/CURRENT-POSITION.md | 102 | approved | INTERIOR | represented | stale theory/THEORY.md:61-61, theory/THEORY.md:296-296, theory/THEORY.md:329-329, theory/THEORY.md:398-398… |
| CL-207 | theory/CURRENT-POSITION.md | 102 | approved | W-015 | represented | stale theory/THEORY.md:61-61, theory/THEORY.md:296-296, theory/THEORY.md:329-329, theory/THEORY.md:398-398 |
| CL-208 | theory/CURRENT-POSITION.md | 102 | approved | INTERIOR | represented | stale theory/THEORY.md:61-61, theory/THEORY.md:296-296, theory/THEORY.md:329-329, theory/THEORY.md:398-398… |
| CL-209 | theory/formalization/RULES.md | 167 | unapproved | none | unresolved | — |
| aperture | theory/proofs/claim-map.json | 765–803 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| arrangement | theory/proofs/claim-map.json | 1022–1086 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| boundary | theory/proofs/claim-map.json | 165–220 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| circle-segment | theory/proofs/claim-map.json | 638–686 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| cylinder-candidate | theory/formalization/RULES.md | 35 | approved; map candidate_not_selected | S52 | represented | — |
| diminishing-returns | theory/proofs/claim-map.json | 1087–1161 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| exterior-links | theory/formalization/RULES.md | 139 | approved; map conditional | INTERIOR | represented | — |
| finite-sandwich | theory/proofs/claim-map.json | 1197–1228 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| full-cone-versus-bounded-solid | theory/proofs/claim-map.json | 499–545 | approved; map proved | W-001 | incomplete-in-ledger | ledger stored no line range; lines here are the claim object |
| h1 | theory/CURRENT-POSITION.md | 73 | approved; map hypothesis_not_asserted | S50 | represented | — |
| interior-core | theory/formalization/RULES.md | 127 | approved; map proved | INTERIOR | represented | — |
| lipschitz | theory/proofs/claim-map.json | 687–731 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| model-nonvacuity | theory/formalization/RULES.md | 96 | approved; map proved | S52 | represented | — |
| normalization | theory/formalization/RULES.md | 27 | approved; map proved | S52 | represented | — |
| reference-geometry | theory/formalization/RULES.md | 17 | approved; map proved | S52 | represented | — |
| rel-departure | theory/proofs/claim-map.json | 732–764 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| rel-departure-recovery | theory/proofs/claim-map.json | 1162–1196 | unapproved; map proved | none | unresolved | ledger stored no line range; lines here are the claim object; proof status and adoption are different |
| state-law-domain | theory/formalization/RULES.md | 72 | approved; map encoding_limit | S52 | represented | — |
| state-law-reading | theory/formalization/RULES.md | 83 | approved; map proved | S52 | represented | — |
| state-space-expressions | theory/formalization/RULES.md | 21 | approved; map encoding_limit | S52 | represented | — |
| C-001 | theory/conjectures/C-001-h1-formal-never-zero-form.md | 1 | approved | W-013 | incomplete-in-ledger | cited line does not state this sentence; record status open; register status approved |
| C-002 | theory/conjectures/C-002-agent-s-reference-may-be-repeating.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-002-agent-s-reference-may-be-repeating.md:1-1; sentence is at theory/conjectures/C-002-agent-s-refere… |
| C-003 | theory/conjectures/C-003-distance-between-configurations.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-003-distance-between-configurations.md:1-1; sentence is at theory/conjectures/C-003-distance-between-… |
| C-004 | theory/conjectures/C-004-candidate-drawing-rules-state-space.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-004-candidate-drawing-rules-state-space.md:1-1; sentence is at theory/conjectures/C-004-candidate-dra… |
| C-005 | theory/conjectures/C-005-sufficient-condition-h1.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-005-sufficient-condition-h1.md:1-1; sentence is at theory/conjectures/C-005-sufficient-condition-h1.m… |
| C-006 | theory/conjectures/C-006-stigmergy-stated-formally.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-006-stigmergy-stated-formally.md:1-1; sentence is at theory/conjectures/C-006-stigmergy-stated-formal… |
| C-007 | theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md:1-1; sentence is at theory/conjectures/C-007-di… |
| C-008 | theory/conjectures/C-008-theorems-rulings-already-imply.md | 1 | approved | W-012 | incomplete-in-ledger | cited line does not state this sentence; record status open; register status approved |
| C-009 | theory/conjectures/C-009-reference-that-drifts.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-009-reference-that-drifts.md:1-1; sentence is at theory/conjectures/C-009-reference-that-drifts.md:16… |
| C-010 | theory/conjectures/C-010-stigmergy.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-010-stigmergy.md:1-1; sentence is at theory/conjectures/C-010-stigmergy.md:16; record status open; re… |
| C-011 | theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md:1-1; sentence is at theory/conjectures/C-011-int… |
| C-012 | theory/conjectures/C-012-conscious-receptor-tenet-condition-scope.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-012-conscious-receptor-tenet-condition-scope.md:1-1; sentence is at theory/conjectures/C-012-consciou… |
| C-013 | theory/conjectures/C-013-interior-ontology-what-interior-its-residual.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-013-interior-ontology-what-interior-its-residual.md:1-1; sentence is at theory/conjectures/C-013-inte… |
| C-014 | theory/conjectures/C-014-reconciled-conjecture-conjecture-q1-q10.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-014-reconciled-conjecture-conjecture-q1-q10.md:1-1; sentence is at theory/conjectures/C-014-reconcile… |
| C-015 | theory/conjectures/C-015-model-m22-m30-scaffold-metric-application.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-015-model-m22-m30-scaffold-metric-application.md:1-1; sentence is at theory/conjectures/C-015-model-m… |
| C-016 | theory/conjectures/C-016-six-lanes-2026-09-24-founder.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-016-six-lanes-2026-09-24-founder.md:1-1; sentence is at theory/conjectures/C-016-six-lanes-2026-09-24… |
| C-017 | theory/conjectures/C-017-reconciliation-open-items-2026-10-13.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-017-reconciliation-open-items-2026-10-13.md:1-1; sentence is at theory/conjectures/C-017-reconciliati… |
| C-018 | theory/conjectures/C-018-october-12-research-brief-deep-pass.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-018-october-12-research-brief-deep-pass.md:1-1; sentence is at theory/conjectures/C-018-october-12-re… |
| C-019 | theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md:1-1; sentence is at theory/conjectures/C-019-first-… |
| C-020 | theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md:1-1; sentence is at theory/conjectures/C-020-second… |
| C-021 | theory/conjectures/C-021-kant-session-remaining-correspondence-questions.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-021-kant-session-remaining-correspondence-questions.md:1-1; sentence is at theory/conjectures/C-021-k… |
| C-022 | theory/conjectures/C-022-kant-session-m143548-does-seth-belong.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-022-kant-session-m143548-does-seth-belong.md:1-1; sentence is at theory/conjectures/C-022-kant-sessio… |
| C-023 | theory/conjectures/C-023-kant-session-m145366-scope-probabilistic-reasoning.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-023-kant-session-m145366-scope-probabilistic-reasoning.md:1-1; sentence is at theory/conjectures/C-02… |
| C-024 | theory/conjectures/C-024-kant-session-m145383-hoffman-markovian-spaces.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-024-kant-session-m145383-hoffman-markovian-spaces.md:1-1; sentence is at theory/conjectures/C-024-kan… |
| C-025 | theory/conjectures/C-025-canon-objects-as-theory-author-method.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-025-canon-objects-as-theory-author-method.md:1-1; sentence is at theory/conjectures/C-025-canon-objec… |
| C-026 | theory/conjectures/C-026-obeliscal-semantics-second-pass-names-continuous.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-026-obeliscal-semantics-second-pass-names-continuous.md:1-1; sentence is at theory/conjectures/C-026-… |
| C-027 | theory/conjectures/C-027-obeliscal-semantics-three-layer-theory-meaning.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-027-obeliscal-semantics-three-layer-theory-meaning.md:1-1; sentence is at theory/conjectures/C-027-ob… |
| C-028 | theory/conjectures/C-028-scaffolding-shape-conceptual-seal.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-028-scaffolding-shape-conceptual-seal.md:1-1; sentence is at theory/conjectures/C-028-scaffolding-sha… |
| C-029 | theory/conjectures/C-029-potential-uses-jev-other-computational-models.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-029-potential-uses-jev-other-computational-models.md:1-1; sentence is at theory/conjectures/C-029-pot… |
| C-030 | theory/conjectures/C-030-surface-generation-placement-what-point-cone.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-030-surface-generation-placement-what-point-cone.md:1-1; sentence is at theory/conjectures/C-030-surf… |
| C-031 | theory/conjectures/C-031-relational-geometry-obelisk.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-031-relational-geometry-obelisk.md:1-1; sentence is at theory/conjectures/C-031-relational-geometry-o… |
| C-032 | theory/conjectures/C-032-114-ledger-carried-theory-topics.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-032-114-ledger-carried-theory-topics.md:1-1; sentence is at theory/conjectures/C-032-114-ledger-carri… |
| C-033 | theory/conjectures/C-033-institutional-voice-attribution-authority.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-033-institutional-voice-attribution-authority.md:1-1; sentence is at theory/conjectures/C-033-institu… |
| C-034 | theory/conjectures/C-034-retrieval-frontmatter-ex-ante-ontology.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-034-retrieval-frontmatter-ex-ante-ontology.md:1-1; sentence is at theory/conjectures/C-034-retrieval-… |
| C-035 | theory/conjectures/C-035-markov-on-state-not-on-configuration.md | 16 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-035-markov-on-state-not-on-configuration.md:1-1; sentence is at theory/conjectures/C-035-markov-on-st… |
| C-036 | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 28 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-036-quiescence-is-maintained-configuration.md:1-1; sentence is at theory/conjectures/C-036-quiescence… |
| C-037 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 18 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md:1-1; sentence is at theory/conjectures/C-037-cells-… |
| C-038 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 20 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-038-envelope-as-field-of-nested-loops.md:1-1; sentence is at theory/conjectures/C-038-envelope-as-fie… |
| C-039 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 22 | unapproved | none | incomplete-in-ledger | ledger points at theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md:1-1; sentence is at theory/conjectures/C-039-second… |
| H-001 | ../experiments/register/hypotheses/H-001-approach-slows-proportion-near-surface… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-002 | ../experiments/register/hypotheses/H-002-no-free-shrink.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-003 | ../experiments/register/hypotheses/H-003-stigmergy-makes-shrinking-persist.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-004 | ../experiments/register/hypotheses/H-004-cycling-reference-makes-l3-swing.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-005 | ../experiments/register/hypotheses/H-005-enclosing-agents-change-more-slowly.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-006 | ../experiments/register/hypotheses/H-006-conclusion-as-unit-semantic-attributio… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-007 | ../experiments/register/hypotheses/H-007-l3-research-closing-synthesis.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-008 | ../experiments/register/hypotheses/H-008-determining-local-axiom.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-009 | ../experiments/register/hypotheses/H-009-obelisk-l3-optimal-dynamics-feedback-e… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-010 | ../experiments/register/hypotheses/H-010-obelisk-last-mile.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-011 | ../experiments/register/hypotheses/H-011-persuasion-meaning-biosystems-agency-p… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-012 | ../experiments/register/hypotheses/H-012-biosystems-corollary-hydration-that-be… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-013 | ../experiments/register/hypotheses/H-013-obelisk-conceptual-factors-whitespace-… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-014 | ../experiments/register/hypotheses/H-014-system-level-social-simulation-circula… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-015 | ../experiments/register/hypotheses/H-015-114-ledger-carried-research-topics.md | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status proposed; register status unapproved |
| H-016 | ../experiments/register/hypotheses/H-016-high-activation-with-non-falling-gap-u… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status refuted; register status unapproved |
| H-017 | ../experiments/register/hypotheses/H-017-blocking-damage-gives-high-activation-… | — | unapproved | none | incomplete-in-ledger | cited line does not state this sentence; path does not resolve; record status insufficient-evidence; register status unapproved |

### Stale stored loci

228 stored loci do not contain the row's sentence. A row can still be represented when its governing line matches and a second locus does not. `THEORY.md` line numbers inherited from the comparison map are the bulk of the secondary mismatches. Governing mismatches are the ones that move the mark to incomplete-in-ledger.

| register id | kind of pointer | path | lines |
|---|---|---|---|
| CL-002 | location | theory/THEORY.md | 28–28 |
| CL-003 | location | theory/THEORY.md | 36–41 |
| CL-003 | location | theory/THEORY.md | 1–1 |
| CL-003 | location | theory/THEORY.md | 41–41 |
| CL-004 | carrier | theory/CURRENT-POSITION.md | 150–150 |
| CL-004 | location | theory/THEORY.md | 30–30 |
| CL-005 | location | theory/THEORY.md | 49–49 |
| CL-006 | approval | theory/CURRENT-POSITION.md | 25–25 |
| CL-006 | carrier | theory/CURRENT-POSITION.md | 25–25 |
| CL-006 | location | theory/THEORY.md | 49–49 |
| CL-007 | approval | theory/CURRENT-POSITION.md | 27–27 |
| CL-007 | carrier | theory/CURRENT-POSITION.md | 27–27 |
| CL-007 | location | theory/THEORY.md | 49–49 |
| CL-008 | location | theory/THEORY.md | 55–55 |
| CL-009 | approval | theory/CURRENT-POSITION.md | 31–31 |
| CL-009 | carrier | theory/CURRENT-POSITION.md | 31–31 |
| CL-009 | location | theory/THEORY.md | 53–53 |
| CL-009 | location | theory/THEORY.md | 59–61 |
| CL-010 | carrier | theory/CURRENT-POSITION.md | 140–140 |
| CL-010 | location | theory/THEORY.md | 86–86 |
| CL-011 | approval | theory/CURRENT-POSITION.md | 35–35 |
| CL-011 | carrier | theory/CURRENT-POSITION.md | 35–35 |
| CL-011 | location | theory/THEORY.md | 59–59 |
| CL-012 | location | theory/THEORY.md | 47–47 |
| CL-012 | location | theory/THEORY.md | 59–61 |
| CL-013 | location | theory/THEORY.md | 67–71 |
| CL-015 | location | theory/THEORY.md | 369–369 |
| CL-016 | location | theory/THEORY.md | 75–84 |
| CL-016 | location | theory/THEORY.md | 100–104 |
| CL-017 | location | theory/THEORY.md | 75–84 |
| CL-018 | location | theory/THEORY.md | 73–73 |
| CL-018 | location | theory/THEORY.md | 82–82 |
| CL-019 | location | theory/THEORY.md | 73–73 |
| CL-019 | location | theory/THEORY.md | 82–82 |
| CL-020 | location | theory/THEORY.md | 73–73 |
| CL-020 | location | theory/THEORY.md | 82–82 |
| CL-021 | location | theory/THEORY.md | 73–73 |
| CL-021 | location | theory/THEORY.md | 82–82 |
| CL-022 | location | theory/THEORY.md | 110–110 |
| CL-024 | location | theory/THEORY.md | 140–140 |
| CL-024 | location | theory/THEORY.md | 284–284 |
| CL-025 | location | theory/THEORY.md | 26–26 |
| CL-025 | location | theory/THEORY.md | 92–98 |
| CL-026 | location | theory/THEORY.md | 116–125 |
| CL-026 | location | theory/THEORY.md | 127–138 |
| CL-027 | location | theory/THEORY.md | 142–142 |
| CL-027 | location | theory/THEORY.md | 383–389 |
| CL-028 | location | theory/THEORY.md | 383–389 |
| CL-030 | location | theory/THEORY.md | 258–282 |
| CL-031 | location | theory/THEORY.md | 258–282 |
| CL-032 | approval | theory/CURRENT-POSITION.md | 85–85 |
| CL-032 | carrier | theory/CURRENT-POSITION.md | 85–87 |
| CL-032 | location | theory/THEORY.md | 258–282 |
| CL-033 | location | theory/THEORY.md | 258–282 |
| CL-034 | location | theory/THEORY.md | 288–303 |
| CL-035 | location | theory/THEORY.md | 305–325 |
| CL-035 | location | theory/THEORY.md | 389–389 |
| CL-036 | location | theory/THEORY.md | 61–61 |
| CL-036 | location | theory/THEORY.md | 296–296 |
| CL-036 | location | theory/THEORY.md | 329–329 |
| CL-036 | location | theory/THEORY.md | 398–398 |
| CL-036 | location | theory/THEORY.md | 405–405 |
| CL-037 | location | theory/THEORY.md | 331–331 |
| CL-039 | location | theory/THEORY.md | 146–146 |
| CL-039 | location | theory/THEORY.md | 166–166 |
| CL-040 | location | theory/THEORY.md | 146–146 |
| CL-040 | location | theory/THEORY.md | 166–166 |
| CL-041 | location | theory/THEORY.md | 148–148 |
| CL-041 | location | theory/THEORY.md | 162–162 |
| CL-042 | location | theory/THEORY.md | 166–166 |
| CL-042 | location | theory/THEORY.md | 409–409 |
| CL-043 | carrier | theory/CURRENT-POSITION.md | 146–146 |
| CL-043 | location | theory/THEORY.md | 150–160 |
| CL-044 | carrier | theory/CURRENT-POSITION.md | 154–154 |
| CL-044 | location | theory/THEORY.md | 148–148 |
| CL-044 | location | theory/THEORY.md | 164–164 |
| CL-045 | carrier | theory/CURRENT-POSITION.md | 247–247 |
| CL-045 | location | theory/THEORY.md | 148–148 |
| CL-045 | location | theory/THEORY.md | 164–164 |
| CL-046 | location | theory/THEORY.md | 186–190 |
| CL-046 | location | theory/THEORY.md | 335–335 |
| CL-047 | location | theory/THEORY.md | 192–198 |
| CL-048 | location | theory/THEORY.md | 192–198 |
| CL-049 | location | theory/THEORY.md | 192–198 |
| CL-051 | location | theory/THEORY.md | 55–55 |
| CL-051 | location | theory/THEORY.md | 57–57 |
| CL-052 | location | theory/THEORY.md | 210–217 |
| CL-053 | location | theory/THEORY.md | 208–217 |
| CL-053 | location | theory/THEORY.md | 242–252 |
| CL-054 | location | theory/THEORY.md | 170–176 |
| CL-055 | carrier | theory/CURRENT-POSITION.md | 245–245 |
| CL-055 | location | theory/THEORY.md | 200–200 |
| CL-056 | location | theory/THEORY.md | 200–200 |
| CL-057 | location | theory/THEORY.md | 219–238 |
| CL-058 | location | theory/THEORY.md | 219–238 |
| CL-059 | location | theory/THEORY.md | 219–238 |
| CL-060 | location | theory/THEORY.md | 208–217 |
| CL-060 | location | theory/THEORY.md | 242–252 |
| CL-061 | location | theory/THEORY.md | 242–252 |
| CL-062 | location | theory/THEORY.md | 43–43 |
| CL-063 | location | theory/THEORY.md | 43–43 |
| CL-063 | location | theory/THEORY.md | 202–202 |
| CL-064 | location | theory/THEORY.md | 254–254 |
| CL-065 | location | theory/THEORY.md | 142–142 |
| CL-065 | location | theory/THEORY.md | 337–344 |
| CL-065 | location | theory/THEORY.md | 348–348 |
| CL-066 | location | theory/THEORY.md | 346–346 |
| CL-067 | location | theory/THEORY.md | 350–350 |
| CL-068 | location | theory/THEORY.md | 350–350 |
| CL-069 | location | theory/THEORY.md | 375–381 |
| CL-070 | location | theory/THEORY.md | 375–381 |
| CL-074 | location | theory/THEORY.md | 206–206 |
| CL-075 | location | theory/THEORY.md | 407–407 |
| CL-076 | location | theory/THEORY.md | 407–407 |
| CL-077 | location | theory/THEORY.md | 51–51 |
| CL-077 | location | theory/THEORY.md | 409–409 |
| CL-079 | location | theory/THEORY.md | 367–367 |
| CL-080 | location | theory/THEORY.md | 371–371 |
| CL-083 | location | theory/THEORY.md | 399–399 |
| CL-085 | location | theory/THEORY.md | 401–403 |
| CL-086 | location | theory/THEORY.md | 393–401 |
| CL-087 | approval | theory/CURRENT-POSITION.md | 273–273 |
| CL-087 | carrier | theory/CURRENT-POSITION.md | 273–273 |
| CL-087 | location | theory/THEORY.md | 116–125 |
| CL-088 | approval | theory/CURRENT-POSITION.md | 273–273 |
| CL-088 | carrier | theory/CURRENT-POSITION.md | 273–273 |
| CL-088 | location | theory/THEORY.md | 116–125 |
| CL-089 | approval | theory/CURRENT-POSITION.md | 277–277 |
| CL-089 | carrier | theory/CURRENT-POSITION.md | 277–277 |
| CL-090 | approval | theory/CURRENT-POSITION.md | 279–279 |
| CL-090 | carrier | theory/CURRENT-POSITION.md | 279–279 |
| CL-090 | location | theory/THEORY.md | 409–409 |
| CL-091 | approval | theory/CURRENT-POSITION.md | 281–281 |
| CL-091 | carrier | theory/CURRENT-POSITION.md | 281–281 |
| CL-182 | location | theory/THEORY.md | 369–369 |
| CL-184 | approval | theory/THEORY.md | 59–59 |
| CL-184 | carrier | theory/THEORY.md | 59–59 |
| CL-190 | location | theory/THEORY.md | 53–53 |
| CL-190 | location | theory/THEORY.md | 59–61 |
| CL-191 | location | theory/THEORY.md | 407–407 |
| CL-192 | location | theory/THEORY.md | 55–55 |
| CL-193 | location | theory/THEORY.md | 53–53 |
| CL-193 | location | theory/THEORY.md | 59–61 |
| CL-194 | approval | theory/CURRENT-POSITION.md | 35–35 |
| CL-194 | carrier | theory/CURRENT-POSITION.md | 35–35 |
| CL-194 | location | theory/THEORY.md | 59–59 |
| CL-195 | location | theory/THEORY.md | 116–125 |
| CL-195 | location | theory/THEORY.md | 127–138 |
| CL-196 | location | theory/THEORY.md | 258–282 |
| CL-197 | location | theory/THEORY.md | 393–401 |
| CL-198 | approval | theory/CURRENT-POSITION.md | 275–275 |
| CL-198 | carrier | theory/CURRENT-POSITION.md | 275–275 |
| CL-199 | location | theory/THEORY.md | 258–282 |
| CL-204 | location | theory/THEORY.md | 61–61 |
| CL-204 | location | theory/THEORY.md | 296–296 |
| CL-204 | location | theory/THEORY.md | 329–329 |
| CL-204 | location | theory/THEORY.md | 398–398 |
| CL-204 | location | theory/THEORY.md | 405–405 |
| CL-206 | location | theory/THEORY.md | 61–61 |
| CL-206 | location | theory/THEORY.md | 296–296 |
| CL-206 | location | theory/THEORY.md | 329–329 |
| CL-206 | location | theory/THEORY.md | 398–398 |
| CL-206 | location | theory/THEORY.md | 405–405 |
| CL-207 | location | theory/THEORY.md | 61–61 |
| CL-207 | location | theory/THEORY.md | 296–296 |
| CL-207 | location | theory/THEORY.md | 329–329 |
| CL-207 | location | theory/THEORY.md | 398–398 |
| CL-208 | location | theory/THEORY.md | 61–61 |
| CL-208 | location | theory/THEORY.md | 296–296 |
| CL-208 | location | theory/THEORY.md | 329–329 |
| CL-208 | location | theory/THEORY.md | 398–398 |
| CL-208 | location | theory/THEORY.md | 405–405 |
| C-001 | approval | theory/conjectures/C-001-h1-formal-never-zero-form.md | 1–1 |
| C-002 | source | theory/conjectures/C-002-agent-s-reference-may-be-repeating.md | 1–1 |
| C-003 | source | theory/conjectures/C-003-distance-between-configurations.md | 1–1 |
| C-004 | source | theory/conjectures/C-004-candidate-drawing-rules-state-space.md | 1–1 |
| C-005 | source | theory/conjectures/C-005-sufficient-condition-h1.md | 1–1 |
| C-006 | source | theory/conjectures/C-006-stigmergy-stated-formally.md | 1–1 |
| C-007 | source | theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md | 1–1 |
| C-008 | approval | theory/conjectures/C-008-theorems-rulings-already-imply.md | 1–1 |
| C-009 | source | theory/conjectures/C-009-reference-that-drifts.md | 1–1 |
| C-010 | source | theory/conjectures/C-010-stigmergy.md | 1–1 |
| C-011 | source | theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md | 1–1 |
| C-012 | source | theory/conjectures/C-012-conscious-receptor-tenet-condition-scope.md | 1–1 |
| C-013 | source | theory/conjectures/C-013-interior-ontology-what-interior-its-residual.md | 1–1 |
| C-014 | source | theory/conjectures/C-014-reconciled-conjecture-conjecture-q1-q10.md | 1–1 |
| C-015 | source | theory/conjectures/C-015-model-m22-m30-scaffold-metric-application.md | 1–1 |
| C-016 | source | theory/conjectures/C-016-six-lanes-2026-09-24-founder.md | 1–1 |
| C-017 | source | theory/conjectures/C-017-reconciliation-open-items-2026-10-13.md | 1–1 |
| C-018 | source | theory/conjectures/C-018-october-12-research-brief-deep-pass.md | 1–1 |
| C-019 | source | theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md | 1–1 |
| C-020 | source | theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md | 1–1 |
| C-021 | source | theory/conjectures/C-021-kant-session-remaining-correspondence-questions.md | 1–1 |
| C-022 | source | theory/conjectures/C-022-kant-session-m143548-does-seth-belong.md | 1–1 |
| C-023 | source | theory/conjectures/C-023-kant-session-m145366-scope-probabilistic-reasoning.md | 1–1 |
| C-024 | source | theory/conjectures/C-024-kant-session-m145383-hoffman-markovian-spaces.md | 1–1 |
| C-025 | source | theory/conjectures/C-025-canon-objects-as-theory-author-method.md | 1–1 |
| C-026 | source | theory/conjectures/C-026-obeliscal-semantics-second-pass-names-continuous.md | 1–1 |
| C-027 | source | theory/conjectures/C-027-obeliscal-semantics-three-layer-theory-meaning.md | 1–1 |
| C-028 | source | theory/conjectures/C-028-scaffolding-shape-conceptual-seal.md | 1–1 |
| C-029 | source | theory/conjectures/C-029-potential-uses-jev-other-computational-models.md | 1–1 |
| C-030 | source | theory/conjectures/C-030-surface-generation-placement-what-point-cone.md | 1–1 |
| C-031 | source | theory/conjectures/C-031-relational-geometry-obelisk.md | 1–1 |
| C-032 | source | theory/conjectures/C-032-114-ledger-carried-theory-topics.md | 1–1 |
| C-033 | source | theory/conjectures/C-033-institutional-voice-attribution-authority.md | 1–1 |
| C-034 | source | theory/conjectures/C-034-retrieval-frontmatter-ex-ante-ontology.md | 1–1 |
| C-035 | source | theory/conjectures/C-035-markov-on-state-not-on-configuration.md | 1–1 |
| C-036 | source | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 1–1 |
| C-037 | source | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 1–1 |
| C-038 | source | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 1–1 |
| C-039 | source | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 1–1 |
| H-001 | source | ../experiments/register/hypotheses/H-001-approach-slows-proportion-near-surface.md | 1–1 |
| H-002 | source | ../experiments/register/hypotheses/H-002-no-free-shrink.md | 1–1 |
| H-003 | source | ../experiments/register/hypotheses/H-003-stigmergy-makes-shrinking-persist.md | 1–1 |
| H-004 | source | ../experiments/register/hypotheses/H-004-cycling-reference-makes-l3-swing.md | 1–1 |
| H-005 | source | ../experiments/register/hypotheses/H-005-enclosing-agents-change-more-slowly.md | 1–1 |
| H-006 | source | ../experiments/register/hypotheses/H-006-conclusion-as-unit-semantic-attribution.md | 1–1 |
| H-007 | source | ../experiments/register/hypotheses/H-007-l3-research-closing-synthesis.md | 1–1 |
| H-008 | source | ../experiments/register/hypotheses/H-008-determining-local-axiom.md | 1–1 |
| H-009 | source | ../experiments/register/hypotheses/H-009-obelisk-l3-optimal-dynamics-feedback-explanatory.md | 1–1 |
| H-010 | source | ../experiments/register/hypotheses/H-010-obelisk-last-mile.md | 1–1 |
| H-011 | source | ../experiments/register/hypotheses/H-011-persuasion-meaning-biosystems-agency-physics-persuasion.md | 1–1 |
| H-012 | source | ../experiments/register/hypotheses/H-012-biosystems-corollary-hydration-that-became-readback.md | 1–1 |
| H-013 | source | ../experiments/register/hypotheses/H-013-obelisk-conceptual-factors-whitespace-cycles.md | 1–1 |
| H-014 | source | ../experiments/register/hypotheses/H-014-system-level-social-simulation-circulation-scaffold.md | 1–1 |
| H-015 | source | ../experiments/register/hypotheses/H-015-114-ledger-carried-research-topics.md | 1–1 |
| H-016 | source | ../experiments/register/hypotheses/H-016-high-activation-with-non-falling-gap-under-damage.md | 1–1 |
| H-017 | source | ../experiments/register/hypotheses/H-017-blocking-damage-gives-high-activation-with-zero-change.md | 1–1 |

### Claim-map claims with no register row

Twenty of the 33 map claims have a `kind: claim-map` row. Thirteen do not. Nine of those thirteen have a binding with `status: unapproved` and an empty `bound_to`, which is the shape the register uses for a proof-only row, and the committed register has no such row. Three (e7a, e7c, e7d) are linked from C-008 and the binding gives a reason instead of a row. `header-status` is recorded as not a theory claim.

| sub-item | path | lines | status | authority | mark | note |
|---|---|---|---|---|---|---|
| e7a-gap-distance | theory/proofs/claim-map.json | 888–926 | proved | none | incomplete-in-ledger | no row of its own; C-008 |
| e7c-room-hemisphere-slices | theory/proofs/claim-map.json | 927–965 | proved | none | incomplete-in-ledger | no row of its own; C-008 |
| e7d-cone-dual-slope | theory/proofs/claim-map.json | 966–1015 | proved | none | incomplete-in-ledger | no row of its own; C-008 |
| header-status | theory/proofs/claim-map.json | 1016–1021 | encoding_limit | none | deferred | bindings: not a theory claim |
| cells | theory/proofs/claim-map.json | 1229–1391 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| cell-rules | theory/proofs/claim-map.json | 1392–1757 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| week-facts | theory/proofs/claim-map.json | 1758–2003 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| never-raises-instances | theory/proofs/claim-map.json | 2004–2244 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| heredity | theory/proofs/claim-map.json | 2245–2439 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| cell-admissibility | theory/proofs/claim-map.json | 2440–2806 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| wedges | theory/proofs/claim-map.json | 2807–3117 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| attraction | theory/proofs/claim-map.json | 3118–3462 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |
| reach-in-sweep | theory/proofs/claim-map.json | 3463–3516 | proved | none | incomplete-in-ledger | bindings give status unapproved and an empty bound_to; no register row |

### Conjecture sub-claims

C-035 through C-039 are the only conjecture files whose Statement section numbers sub-claims and gives each a parenthetical status tag. Each is its own span. The register has one row for the file, so none of these 24 items has a row of its own. File-level status is open on all five.

| sub-item | path | lines | status tag | authority | mark |
|---|---|---|---|---|---|
| C-035.1 | theory/conjectures/C-035-markov-on-state-not-on-configuration.md | 18 | Conditional result from the literature, not proved here. | none | incomplete-in-ledger |
| C-035.2 | theory/conjectures/C-035-markov-on-state-not-on-configuration.md | 19 | Conjecture. | none | incomplete-in-ledger |
| C-035.3 | theory/conjectures/C-035-markov-on-state-not-on-configuration.md | 20–23 | Conjecture. | none | incomplete-in-ledger |
| C-036.1 | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 28 | Definition, from the carriers. | none | incomplete-in-ledger |
| C-036.2 | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 29 | Conjecture. | none | incomplete-in-ledger |
| C-036.3 | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 30 | Conjecture, "loops all the way down". | none | incomplete-in-ledger |
| C-036.4 | theory/conjectures/C-036-quiescence-is-maintained-configuration.md | 31–34 | Consequence under §5. | none | incomplete-in-ledger |
| C-037.1 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 18 | Definition, application form. | none | incomplete-in-ledger |
| C-037.2 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 19 | Conditional result. | none | incomplete-in-ledger |
| C-037.3 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 20 | Conjecture. | none | incomplete-in-ledger |
| C-037.4 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 21 | Conjecture. | none | incomplete-in-ledger |
| C-037.5 | theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md | 22–25 | Conjecture, geometric signature. | none | incomplete-in-ledger |
| C-038.1 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 20 | Definition, application form. | none | incomplete-in-ledger |
| C-038.2 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 21 | Conjecture, nested loops. | none | incomplete-in-ledger |
| C-038.3 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 22 | Consequence for readings. | none | incomplete-in-ledger |
| C-038.4 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 23 | Conjecture, regime shift. | none | incomplete-in-ledger |
| C-038.5 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 24 | Application choice of field equation. | none | incomplete-in-ledger |
| C-038.6 | theory/conjectures/C-038-envelope-as-field-of-nested-loops.md | 25–28 | Conjecture, Will's, held open with a negative first test. | none | incomplete-in-ledger |
| C-039.1 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 22 | Definition, application form. | none | incomplete-in-ledger |
| C-039.2 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 23 | Conditional result. | none | incomplete-in-ledger |
| C-039.3 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 24 | Definitions. | none | incomplete-in-ledger |
| C-039.4 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 25 | Conditional result, Reynolds-type. | none | incomplete-in-ledger |
| C-039.5 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 26 | Why Gaussian. | none | incomplete-in-ledger |
| C-039.6 | theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md | 27–30 | Conjecture. | none | incomplete-in-ledger |

### RULES rows

A numbered row whose line is a matching carrier of a register row is the same span as that row, not a second claim. The others are spans of their own. A6 is reopened in the text (“Idk yet”, W-029). A10 is withdrawn (W-017, W-024, W-025). T27–T32 are conditional on a drawing rule the same file says is not selected.

| sub-item | path | lines | mark | note |
|---|---|---|---|---|
| A1 | theory/formalization/RULES.md | 17 | same locus as a register row | same span as CL-092, reference-geometry |
| A2 | theory/formalization/RULES.md | 18 | same locus as a register row | same span as CL-093 |
| A3 | theory/formalization/RULES.md | 19 | same locus as a register row | same span as CL-094 |
| A4 | theory/formalization/RULES.md | 20 | same locus as a register row | same span as CL-095 |
| A5 | theory/formalization/RULES.md | 21 | same locus as a register row | same span as CL-096, state-space-expressions |
| A6 | theory/formalization/RULES.md | 22 | same locus as a register row | same span as CL-097; the same line also says this containment is reopened (W-029, "Idk yet"); W-029 governs no row |
| A7 | theory/formalization/RULES.md | 23 | same locus as a register row | same span as CL-098 |
| A8 | theory/formalization/RULES.md | 24 | same locus as a register row | same span as CL-099 |
| A9 | theory/formalization/RULES.md | 25 | same locus as a register row | same span as CL-100 |
| A10 | theory/formalization/RULES.md | 26 | same locus as a register row | same span as CL-101; the row is retired; the line marks the axiom withdrawn |
| A11 | theory/formalization/RULES.md | 27 | same locus as a register row | same span as CL-102, normalization |
| A12 | theory/formalization/RULES.md | 28 | same locus as a register row | same span as CL-103 |
| A13 | theory/formalization/RULES.md | 29 | same locus as a register row | same span as CL-104 |
| D1 | theory/formalization/RULES.md | 43 | same locus as a register row | same span as CL-111 |
| D2 | theory/formalization/RULES.md | 44 | same locus as a register row | same span as CL-112 |
| D3 | theory/formalization/RULES.md | 45 | same locus as a register row | same span as CL-113 |
| D4 | theory/formalization/RULES.md | 46 | same locus as a register row | same span as CL-114 |
| D5 | theory/formalization/RULES.md | 47 | same locus as a register row | same span as CL-115 |
| D6 | theory/formalization/RULES.md | 48 | same locus as a register row | same span as CL-116 |
| D7 | theory/formalization/RULES.md | 49 | same locus as a register row | same span as CL-117 |
| D8 | theory/formalization/RULES.md | 50 | same locus as a register row | same span as CL-118 |
| D9 | theory/formalization/RULES.md | 51 | same locus as a register row | same span as CL-119 |
| D10 | theory/formalization/RULES.md | 52 | same locus as a register row | same span as CL-120 |
| T1 | theory/formalization/RULES.md | 83 | same locus as a register row | same span as CL-128, state-law-reading |
| T2 | theory/formalization/RULES.md | 84 | same locus as a register row | same span as CL-129 |
| T3 | theory/formalization/RULES.md | 85 | same locus as a register row | same span as CL-130 |
| T4 | theory/formalization/RULES.md | 86 | same locus as a register row | same span as CL-131 |
| T5 | theory/formalization/RULES.md | 87 | same locus as a register row | same span as CL-132 |
| T6 | theory/formalization/RULES.md | 88 | same locus as a register row | same span as CL-133 |
| T7 | theory/formalization/RULES.md | 89 | same locus as a register row | same span as CL-134 |
| T8 | theory/formalization/RULES.md | 90 | same locus as a register row | same span as CL-135 |
| T9 | theory/formalization/RULES.md | 91 | same locus as a register row | same span as CL-136 |
| T10 | theory/formalization/RULES.md | 92 | same locus as a register row | same span as CL-137 |
| T11 | theory/formalization/RULES.md | 93 | same locus as a register row | same span as CL-138 |
| T12 | theory/formalization/RULES.md | 94 | same locus as a register row | same span as CL-139 |
| T13 | theory/formalization/RULES.md | 95 | same locus as a register row | same span as CL-140 |
| T14 | theory/formalization/RULES.md | 96 | same locus as a register row | same span as CL-141, model-nonvacuity |
| T15 | theory/formalization/RULES.md | 97 | same locus as a register row | same span as CL-142 |
| T16 | theory/formalization/RULES.md | 98 | same locus as a register row | same span as CL-143 |
| T17 | theory/formalization/RULES.md | 99 | same locus as a register row | same span as CL-144 |
| D11 | theory/formalization/RULES.md | 114 | same locus as a register row | same span as CL-150 |
| D12 | theory/formalization/RULES.md | 115 | same locus as a register row | same span as CL-151 |
| D13 | theory/formalization/RULES.md | 116 | same locus as a register row | same span as CL-152 |
| D14 | theory/formalization/RULES.md | 117 | same locus as a register row | same span as CL-153 |
| D15 | theory/formalization/RULES.md | 118 | same locus as a register row | same span as CL-154 |
| D16 | theory/formalization/RULES.md | 119 | same locus as a register row | same span as CL-155 |
| T18 | theory/formalization/RULES.md | 127 | same locus as a register row | same span as CL-157, interior-core |
| T19 | theory/formalization/RULES.md | 128 | same locus as a register row | same span as CL-158 |
| T20 | theory/formalization/RULES.md | 129 | same locus as a register row | same span as CL-159 |
| T21 | theory/formalization/RULES.md | 130 | same locus as a register row | same span as CL-160 |
| T22 | theory/formalization/RULES.md | 131 | same locus as a register row | same span as CL-161 |
| T23 | theory/formalization/RULES.md | 132 | same locus as a register row | same span as CL-162 |
| T24 | theory/formalization/RULES.md | 133 | same locus as a register row | same span as CL-163 |
| T25 | theory/formalization/RULES.md | 134 | same locus as a register row | same span as CL-164 |
| T26 | theory/formalization/RULES.md | 135 | same locus as a register row | same span as CL-165 |
| T27 | theory/formalization/RULES.md | 143 | same locus as a register row | same span as CL-168 |
| T28 | theory/formalization/RULES.md | 144 | same locus as a register row | same span as CL-169 |
| T29 | theory/formalization/RULES.md | 145 | same locus as a register row | same span as CL-170 |
| T30 | theory/formalization/RULES.md | 146 | same locus as a register row | same span as CL-171 |
| T31 | theory/formalization/RULES.md | 147 | same locus as a register row | same span as CL-172 |
| T32 | theory/formalization/RULES.md | 148 | same locus as a register row | same span as CL-173 |

Prose in the same file that is not an A/D/T row:

| sub-item | lines | mark | note |
|---|---|---|---|
| State-Law | 58–68 | same locus as a register row | same span as CL-121 |
| not-axioms | 31–37 | same locus as a register row | same span as CL-105, CL-106, CL-107, CL-108, CL-109, CL-110, cylinder-candidate |
| E4-iota-not-a-reading | 154 | same locus as a register row | same span as CL-174 |
| E4-iota-not-compatibility | 155 | same locus as a register row | same span as CL-175 |
| E4-circle-segment | 156 | same locus as a register row | same span as CL-176, CL-205 |
| E4-45-degree | 157 | same locus as a register row | same span as CL-177 |
| E4-content-identity | 158 | same locus as a register row | same span as CL-178 |
| E5-locus | 161–163 | same locus as a register row | same span as CL-180 |
| E6-pending | 165–167 | same locus as a register row | same span as CL-181, CL-209 |

### Signature items

All 78 are deferred. The file says every item is PROPOSED, and only Will's words change a status. The basis column is recorded so an R basis is visible. It is not an authority for this row.

| sub-item | path | lines | where | basis | mark |
|---|---|---|---|---|---|
| Σ-0.1 | theory/formalization/SIGNATURE.md | 19 | table | ADDED. Needed to state the theory in Lean, and volume needs measure theory. | deferred |
| Σ-0.2 | theory/formalization/SIGNATURE.md | 20 | table | R: "Known zero and missing evidence are not interchangeable" (§3); "absence has no number" (S28 ite… | deferred |
| Σ-0.3 | theory/formalization/SIGNATURE.md | 21 | table | R: S28 item 5; S32; §7. | deferred |
| Σ-S1 | theory/formalization/SIGNATURE.md | 27 | table | R: a linear order of moments, nothing more (G04, Will 2026-10-11: "independent of 'time' itself. it… | deferred |
| Σ-S2 | theory/formalization/SIGNATURE.md | 28 | table | R | deferred |
| Σ-S3 | theory/formalization/SIGNATURE.md | 29 | table | R | deferred |
| Σ-S4 | theory/formalization/SIGNATURE.md | 30 | table | **ADDED:** Euclidean 3-space as the carrier. | deferred |
| Σ-S5 | theory/formalization/SIGNATURE.md | 31 | table | **ADDED:** measurability, so that volume is defined. | deferred |
| Σ-S6 | theory/formalization/SIGNATURE.md | 32 | table | R. Exactly three: "not … additional axes" (§2). | deferred |
| Σ-S7 | theory/formalization/SIGNATURE.md | 33 | table | R | deferred |
| Σ-S8 | theory/formalization/SIGNATURE.md | 34 | table | R for the term, superseded | deferred |
| Σ-S8a | theory/formalization/SIGNATURE.md | 35 | table | R; no universal dynamics or agent detector is selected; referent open. (Answered 2026-10-29, TC-026… | deferred |
| Σ-S9 | theory/formalization/SIGNATURE.md | 36 | table | R (cell); expression superseded | deferred |
| Σ-S10 | theory/formalization/SIGNATURE.md | 37 | table | R for the meaning. **ADDED:** its internal form (§3 below). | deferred |
| Σ-S11 | theory/formalization/SIGNATURE.md | 38 | table | R | deferred |
| Σ-S12 | theory/formalization/SIGNATURE.md | 39 | table | R | deferred |
| Σ-S13 | theory/formalization/SIGNATURE.md | 40 | table | R | deferred |
| Σ-S14 | theory/formalization/SIGNATURE.md | 41 | table | R. **G01, G02:** completeness. | deferred |
| Σ-S15 | theory/formalization/SIGNATURE.md | 42 | table | R. No formula is selected. Candidate: Will's fixed cylinder (GAPS G11), not theory. | deferred |
| Σ-S16 | theory/formalization/SIGNATURE.md | 43 | table | R for "a separate object". **ADDED:** modelled as an abstract relation on state histories, with no … | deferred |
| Σ-S17 | theory/formalization/SIGNATURE.md | 44 | table | R for the role. **ADDED:** a parameter structure outside the core axioms. | deferred |
| Σ-S18 | theory/formalization/SIGNATURE.md | 45 | table | R for distinctness. **ADDED:** separate types as the way to enforce it. | deferred |
| Σ-C1 | theory/formalization/SIGNATURE.md | 53 | table | R | deferred |
| Σ-C2 | theory/formalization/SIGNATURE.md | 54 | table | R | deferred |
| Σ-C3 | theory/formalization/SIGNATURE.md | 55 | table | R | deferred |
| Σ-C4 | theory/formalization/SIGNATURE.md | 56 | table | R. Settled by G08: residual = state space minus the whole cone, so the base needs no separate treat… | deferred |
| Σ-C5 | theory/formalization/SIGNATURE.md | 57 | table | R | deferred |
| Σ-C6 | theory/formalization/SIGNATURE.md | 58 | table | R. Which pole sits at 0° is labelling only. | deferred |
| Σ-F28 | theory/formalization/SIGNATURE.md | 62 | prose | withdrawn | deferred |
| Σ-F26 | theory/formalization/SIGNATURE.md | 65 | prose | R; prose, not a table row | deferred |
| Σ-F27 | theory/formalization/SIGNATURE.md | 65 | prose | R; prose, not a table row | deferred |
| Σ-P14 | theory/formalization/SIGNATURE.md | 65 | prose | R; prose, not a table row | deferred |
| Σ-F1 | theory/formalization/SIGNATURE.md | 70 | table | R | deferred |
| Σ-F2 | theory/formalization/SIGNATURE.md | 71 | table | R | deferred |
| Σ-F3 | theory/formalization/SIGNATURE.md | 72 | table | R. Departure and direction are true scales; the poles sit at global 0°, output 90°, local 180°, inp… | deferred |
| Σ-F4 | theory/formalization/SIGNATURE.md | 73 | table | R | deferred |
| Σ-F5 | theory/formalization/SIGNATURE.md | 74 | table | R. L1 is typed so that it **cannot be asked** without an A. | deferred |
| Σ-F6 | theory/formalization/SIGNATURE.md | 75 | table | R for the clarified meaning. **ADDED:** exactly one specified state per space per moment; no partic… | deferred |
| Σ-F7 | theory/formalization/SIGNATURE.md | 76 | table | R | deferred |
| Σ-F8 | theory/formalization/SIGNATURE.md | 77 | table | R; superseded | deferred |
| Σ-F9 | theory/formalization/SIGNATURE.md | 78 | table | R | deferred |
| Σ-F10 | theory/formalization/SIGNATURE.md | 79 | table | R. The drawing rule is OPEN (§12); containment reopened. | deferred |
| Σ-F11 | theory/formalization/SIGNATURE.md | 80 | table | R | deferred |
| Σ-F12 | theory/formalization/SIGNATURE.md | 81 | table | R | deferred |
| Σ-F13 | theory/formalization/SIGNATURE.md | 82 | table | R | deferred |
| Σ-F14 | theory/formalization/SIGNATURE.md | 83 | table | R. The theory uses what the record shows; accuracy is the application's (G13, Will 2026-10-11). | deferred |
| Σ-F15 | theory/formalization/SIGNATURE.md | 84 | table | R | deferred |
| Σ-F16 | theory/formalization/SIGNATURE.md | 85 | table | R: a stretch of time. | deferred |
| Σ-F17 | theory/formalization/SIGNATURE.md | 86 | table | R | deferred |
| Σ-F18 | theory/formalization/SIGNATURE.md | 87 | table | R. Known values in [0, 1]; operative ⇒ (0, 1] (G03). Received per window and never computed by the … | deferred |
| Σ-F19 | theory/formalization/SIGNATURE.md | 88 | table | R. Read from exactly the two end records (G16, Will 2026-10-11). | deferred |
| Σ-F20 | theory/formalization/SIGNATURE.md | 89 | table | R | deferred |
| Σ-F21 | theory/formalization/SIGNATURE.md | 90 | table | R | deferred |
| Σ-F22 | theory/formalization/SIGNATURE.md | 91 | table | R. Defined in RULES. | deferred |
| Σ-P13 | theory/formalization/SIGNATURE.md | 92 | table | R | deferred |
| Σ-F23 | theory/formalization/SIGNATURE.md | 93 | table | R for distinctness. No laws are given. **ADDED:** their window indexing. | deferred |
| Σ-F24 | theory/formalization/SIGNATURE.md | 94 | table | R for the meaning. **ADDED:** as a pointwise field. No unit or aggregation rule is selected (S30). | deferred |
| Σ-F25 | theory/formalization/SIGNATURE.md | 95 | table | R that the object is separate. **ADDED:** form only. No law is selected. | deferred |
| Σ-P1 | theory/formalization/SIGNATURE.md | 103 | table | R | deferred |
| Σ-P2 | theory/formalization/SIGNATURE.md | 104 | table | R | deferred |
| Σ-P3 | theory/formalization/SIGNATURE.md | 105 | table | R: t′ excluded, t included. | deferred |
| Σ-P4 | theory/formalization/SIGNATURE.md | 106 | table | R | deferred |
| Σ-P5 | theory/formalization/SIGNATURE.md | 107 | table | R | deferred |
| Σ-P6 | theory/formalization/SIGNATURE.md | 108 | table | R | deferred |
| Σ-P7 | theory/formalization/SIGNATURE.md | 109 | table | R | deferred |
| Σ-P8 | theory/formalization/SIGNATURE.md | 110 | table | R | deferred |
| Σ-P9 | theory/formalization/SIGNATURE.md | 111 | table | R (both disjuncts). | deferred |
| Σ-P10 | theory/formalization/SIGNATURE.md | 112 | table | R for the meaning. **ADDED:** the definition form. | deferred |
| Σ-P11 | theory/formalization/SIGNATURE.md | 113 | table | R. Candidate cutoff: Will's cylinder (explanation, not theory). | deferred |
| Σ-P12 | theory/formalization/SIGNATURE.md | 114 | table | R: they stay open. Each is used only as a stated assumption. | deferred |
| Σ-F29 | theory/formalization/SIGNATURE.md | 129 | table | R | deferred |
| Σ-F30 | theory/formalization/SIGNATURE.md | 130 | table | R | deferred |
| Σ-P15 | theory/formalization/SIGNATURE.md | 131 | table | R | deferred |
| Σ-F31 | theory/formalization/SIGNATURE.md | 132 | table | R | deferred |
| Σ-F32 | theory/formalization/SIGNATURE.md | 133 | table | R | deferred |
| Σ-F33 | theory/formalization/SIGNATURE.md | 134 | table | R | deferred |
| Σ-F34 | theory/formalization/SIGNATURE.md | 135 | table | R as conditions; rules not selected | deferred |
| Σ-P16 | theory/formalization/SIGNATURE.md | 136 | table | **ADDED** (names only) | deferred |

### Ontology items

File status is PROPOSED. All 130 items are deferred. One invariant, I25, also carries an item status of withdrawn. That item status does not make the ontology row a ruled claim.

| sub-item | group | path | lines | basis | mark |
|---|---|---|---|---|---|
| Axiom | node | theory/formalization/ONTOLOGY.json | 9–22 | R | deferred |
| LocalSpace | node | theory/formalization/ONTOLOGY.json | 23–34 | R | deferred |
| ReferenceCone | node | theory/formalization/ONTOLOGY.json | 35–44 | R; dimensions O (M5), G10 | deferred |
| Apex | node | theory/formalization/ONTOLOGY.json | 45–55 | R | deferred |
| Base | node | theory/formalization/ONTOLOGY.json | 56–65 | R | deferred |
| ReferenceSurface | node | theory/formalization/ONTOLOGY.json | 66–77 | R; G08 whether Base also bounds the residual | deferred |
| Exterior | node | theory/formalization/ONTOLOGY.json | 78–88 | R | deferred |
| Axis | node | theory/formalization/ONTOLOGY.json | 89–106 | R | deferred |
| Pole | node | theory/formalization/ONTOLOGY.json | 107–127 | R | deferred |
| Content | node | theory/formalization/ONTOLOGY.json | 128–139 | R (term) | deferred |
| Expression | node | theory/formalization/ONTOLOGY.json | 140–152 | R (G07, Will 2026-10-11) | deferred |
| Cell | node | theory/formalization/ONTOLOGY.json | 153–168 | R | deferred |
| AggregateExpression | node | theory/formalization/ONTOLOGY.json | 169–179 | R (G08, Will 2026-10-11); drawing rule OPEN §12 | deferred |
| State | node | theory/formalization/ONTOLOGY.json | 180–191 | R; internal form ADDED | deferred |
| Record | node | theory/formalization/ONTOLOGY.json | 192–208 | R | deferred |
| Moment | node | theory/formalization/ONTOLOGY.json | 209–219 | R (G04, Will 2026-10-11) | deferred |
| Invocation | node | theory/formalization/ONTOLOGY.json | 220–229 | R (G06, Will 2026-10-11) | deferred |
| Window | node | theory/formalization/ONTOLOGY.json | 230–239 | R | deferred |
| Reading | node | theory/formalization/ONTOLOGY.json | 240–251 | R | deferred |
| NoNumberReport | node | theory/formalization/ONTOLOGY.json | 252–266 | R; completeness G01, G02 | deferred |
| ResidualSpace | node | theory/formalization/ONTOLOGY.json | 267–276 | R (G08, Will 2026-10-11) | deferred |
| ResidualVolume | node | theory/formalization/ONTOLOGY.json | 277–286 | R | deferred |
| L1 | node | theory/formalization/ONTOLOGY.json | 287–298 | R | deferred |
| L2 | node | theory/formalization/ONTOLOGY.json | 299–312 | R; received per window, known value in [0,1] or missing (G03, G14, Will 2026-10… | deferred |
| L3 | node | theory/formalization/ONTOLOGY.json | 313–324 | R; sign: shrinking residual volume ⇒ positive (G12, Will 2026-10-11) | deferred |
| V | node | theory/formalization/ONTOLOGY.json | 325–335 | R | deferred |
| Normalization | node | theory/formalization/ONTOLOGY.json | 336–354 | R: n(0)=0, strictly increasing, range [−1,1] (G11, Will 2026-10-11); no formula… | deferred |
| GoverningDynamics | node | theory/formalization/ONTOLOGY.json | 355–364 | R; form ADDED | deferred |
| Application | node | theory/formalization/ONTOLOGY.json | 365–378 | R (role); outside the core axioms | deferred |
| AvailableCapacity | node | theory/formalization/ONTOLOGY.json | 379–388 | R (distinct); no laws | deferred |
| SuppliedWork | node | theory/formalization/ONTOLOGY.json | 389–398 | R (distinct); no laws | deferred |
| RequiredWork | node | theory/formalization/ONTOLOGY.json | 399–408 | R (distinct); no laws | deferred |
| Density | node | theory/formalization/ONTOLOGY.json | 409–418 | R (meaning); form ADDED | deferred |
| Conjecture | node | theory/formalization/ONTOLOGY.json | 419–436 | R (OPEN) | deferred |
| Agent | node | theory/formalization/ONTOLOGY.json | 437–454 | R | deferred |
| Compatibility | node | theory/formalization/ONTOLOGY.json | 455–464 | R | deferred |
| DualInterior | node | theory/formalization/ONTOLOGY.json | 465–474 | R | deferred |
| InteriorResidual | node | theory/formalization/ONTOLOGY.json | 475–483 | R | deferred |
| IRV | node | theory/formalization/ONTOLOGY.json | 484–492 | R | deferred |
| Iota | node | theory/formalization/ONTOLOGY.json | 493–501 | R | deferred |
| Pairing | node | theory/formalization/ONTOLOGY.json | 502–510 | R | deferred |
| DrawingRuleCandidate | node | theory/formalization/ONTOLOGY.json | 511–525 | R as condition; not selected | deferred |
| defines | edge | theory/formalization/ONTOLOGY.json | 528–542 | R | deferred |
| hasReference | edge | theory/formalization/ONTOLOGY.json | 543–554 | R | deferred |
| apexOf | edge | theory/formalization/ONTOLOGY.json | 555–565 | R | deferred |
| denotes | edge | theory/formalization/ONTOLOGY.json | 566–578 | R | deferred |
| baseOf | edge | theory/formalization/ONTOLOGY.json | 579–589 | R | deferred |
| surfaceOf | edge | theory/formalization/ONTOLOGY.json | 590–600 | R | deferred |
| exteriorOf | edge | theory/formalization/ONTOLOGY.json | 601–611 | R | deferred |
| hasAxis | edge | theory/formalization/ONTOLOGY.json | 612–627 | R | deferred |
| hasPole | edge | theory/formalization/ONTOLOGY.json | 628–640 | R | deferred |
| heightAxisOf | edge | theory/formalization/ONTOLOGY.json | 641–654 | R | deferred |
| endAt | edge | theory/formalization/ONTOLOGY.json | 655–669 | R | deferred |
| operativity | edge | theory/formalization/ONTOLOGY.json | 670–684 | R | deferred |
| fills | edge | theory/formalization/ONTOLOGY.json | 685–697 | R | deferred |
| expresses | edge | theory/formalization/ONTOLOGY.json | 698–710 | R (G07, Will 2026-10-11) | deferred |
| locatedIn | edge | theory/formalization/ONTOLOGY.json | 711–724 | R (G07, Will 2026-10-11) | deferred |
| placedAt | edge | theory/formalization/ONTOLOGY.json | 725–740 | R | deferred |
| presentAt | edge | theory/formalization/ONTOLOGY.json | 741–752 | R; whether an activation-0 cell is present is open (D13) | deferred |
| configurationOf | edge | theory/formalization/ONTOLOGY.json | 753–767 | R; uniqueness ADDED | deferred |
| contains | edge | theory/formalization/ONTOLOGY.json | 768–779 | ADDED; G07, G21 | deferred |
| aggregateOf | edge | theory/formalization/ONTOLOGY.json | 780–792 | R; construction OPEN §12 | deferred |
| residualOf | edge | theory/formalization/ONTOLOGY.json | 793–804 | R | deferred |
| boundedBy | edge | theory/formalization/ONTOLOGY.json | 805–820 | R; G08 | deferred |
| volumeOf | edge | theory/formalization/ONTOLOGY.json | 821–831 | R | deferred |
| observes | edge | theory/formalization/ONTOLOGY.json | 832–843 | R; fidelity G13 | deferred |
| recordedAt | edge | theory/formalization/ONTOLOGY.json | 844–854 | R | deferred |
| fixes | edge | theory/formalization/ONTOLOGY.json | 855–866 | R (G06, Will 2026-10-11) | deferred |
| within | edge | theory/formalization/ONTOLOGY.json | 867–877 | R | deferred |
| endpoints | edge | theory/formalization/ONTOLOGY.json | 878–889 | R | deferred |
| verdictFor | edge | theory/formalization/ONTOLOGY.json | 890–905 | R | deferred |
| usesRecords | edge | theory/formalization/ONTOLOGY.json | 906–918 | R (G16, Will 2026-10-11: exactly the end records; records in between do not ent… | deferred |
| represents | edge | theory/formalization/ONTOLOGY.json | 919–931 | R | deferred |
| over | edge | theory/formalization/ONTOLOGY.json | 932–947 | R | deferred |
| normalizes | edge | theory/formalization/ONTOLOGY.json | 948–963 | R | deferred |
| drives | edge | theory/formalization/ONTOLOGY.json | 964–975 | R; form ADDED | deferred |
| productOf | edge | theory/formalization/ONTOLOGY.json | 976–990 | R | deferred |
| carries | edge | theory/formalization/ONTOLOGY.json | 991–1005 | R | deferred |
| declaresMeasurement | edge | theory/formalization/ONTOLOGY.json | 1006–1027 | R | deferred |
| distinctFrom | edge | theory/formalization/ONTOLOGY.json | 1028–1050 | R | deferred |
| densityOf | edge | theory/formalization/ONTOLOGY.json | 1051–1061 | R (meaning); form ADDED | deferred |
| mayDisaggregate | edge | theory/formalization/ONTOLOGY.json | 1062–1076 | R | deferred |
| clusterOf | edge | theory/formalization/ONTOLOGY.json | 1077–1091 | R | deferred |
| nestedIn | edge | theory/formalization/ONTOLOGY.json | 1092–1104 | R | deferred |
| recognizedBy | edge | theory/formalization/ONTOLOGY.json | 1105–1119 | R | deferred |
| atMoment | edge | theory/formalization/ONTOLOGY.json | 1120–1131 | R | deferred |
| compatibilityOf | edge | theory/formalization/ONTOLOGY.json | 1132–1144 | R | deferred |
| dualInteriorOf | edge | theory/formalization/ONTOLOGY.json | 1145–1156 | R | deferred |
| insideOf | edge | theory/formalization/ONTOLOGY.json | 1157–1168 | R | deferred |
| accountedBy | edge | theory/formalization/ONTOLOGY.json | 1169–1181 | R | deferred |
| opposes | edge | theory/formalization/ONTOLOGY.json | 1182–1194 | R | deferred |
| originOf | edge | theory/formalization/ONTOLOGY.json | 1195–1207 | R | deferred |
| interiorResidualOf | edge | theory/formalization/ONTOLOGY.json | 1208–1219 | R | deferred |
| volumeOfInterior | edge | theory/formalization/ONTOLOGY.json | 1220–1230 | R | deferred |
| shareOf | edge | theory/formalization/ONTOLOGY.json | 1231–1242 | R | deferred |
| conditionFor | edge | theory/formalization/ONTOLOGY.json | 1243–1254 | R (conditional) | deferred |
| I01 | invariant | theory/formalization/ONTOLOGY.json | 1257–1267 | R | deferred |
| I02 | invariant | theory/formalization/ONTOLOGY.json | 1268–1278 | R | deferred |
| I03 | invariant | theory/formalization/ONTOLOGY.json | 1279–1287 | R | deferred |
| I04 | invariant | theory/formalization/ONTOLOGY.json | 1288–1296 | R; numbers ADDED G18 | deferred |
| I05 | invariant | theory/formalization/ONTOLOGY.json | 1297–1309 | R | deferred |
| I06 | invariant | theory/formalization/ONTOLOGY.json | 1310–1318 | R (absence of a constraint) | deferred |
| I07 | invariant | theory/formalization/ONTOLOGY.json | 1319–1330 | R | deferred |
| I08 | invariant | theory/formalization/ONTOLOGY.json | 1331–1339 | R (G06, Will 2026-10-11) | deferred |
| I09 | invariant | theory/formalization/ONTOLOGY.json | 1340–1348 | R | deferred |
| I10 | invariant | theory/formalization/ONTOLOGY.json | 1349–1358 | R | deferred |
| I11 | invariant | theory/formalization/ONTOLOGY.json | 1359–1369 | R | deferred |
| I12 | invariant | theory/formalization/ONTOLOGY.json | 1370–1379 | R | deferred |
| I13 | invariant | theory/formalization/ONTOLOGY.json | 1380–1389 | R (bound provable given G03) | deferred |
| I14 | invariant | theory/formalization/ONTOLOGY.json | 1390–1398 | R | deferred |
| I15 | invariant | theory/formalization/ONTOLOGY.json | 1399–1408 | R | deferred |
| I16 | invariant | theory/formalization/ONTOLOGY.json | 1409–1418 | R | deferred |
| I17 | invariant | theory/formalization/ONTOLOGY.json | 1419–1427 | R | deferred |
| I18 | invariant | theory/formalization/ONTOLOGY.json | 1428–1436 | R | deferred |
| I19 | invariant | theory/formalization/ONTOLOGY.json | 1437–1445 | R meaning; ADDED form | deferred |
| I20 | invariant | theory/formalization/ONTOLOGY.json | 1446–1458 | R | deferred |
| I21 | invariant | theory/formalization/ONTOLOGY.json | 1459–1468 | R | deferred |
| I22 | invariant | theory/formalization/ONTOLOGY.json | 1469–1479 | R | deferred |
| I23 | invariant | theory/formalization/ONTOLOGY.json | 1480–1490 | R | deferred |
| I24 | invariant | theory/formalization/ONTOLOGY.json | 1491–1502 | R | deferred |
| I25 | invariant | theory/formalization/ONTOLOGY.json | 1503–1513 | R; item status withdrawn | deferred |
| I26 | invariant | theory/formalization/ONTOLOGY.json | 1514–1523 | R | deferred |
| I27 | invariant | theory/formalization/ONTOLOGY.json | 1524–1532 | R (proved) | deferred |
| I28 | invariant | theory/formalization/ONTOLOGY.json | 1533–1541 | R | deferred |
| I29 | invariant | theory/formalization/ONTOLOGY.json | 1542–1550 | R | deferred |
| I30 | invariant | theory/formalization/ONTOLOGY.json | 1551–1560 | R (proved) | deferred |
| I31 | invariant | theory/formalization/ONTOLOGY.json | 1561–1572 | R | deferred |
| I32 | invariant | theory/formalization/ONTOLOGY.json | 1573–1581 | R (proved); the formula f is not theory | deferred |
| I33 | invariant | theory/formalization/ONTOLOGY.json | 1582–1591 | R | deferred |
| I34 | invariant | theory/formalization/ONTOLOGY.json | 1592–1605 | R (absence of a constraint; A10 withdrawn) | deferred |

### Carrier lines that cite a W-id and match no register sentence

These lines name a W-id, and no register row's sentence is the text of the line. A line that names several W-ids does not have a single authority, so the mark is unresolved. A line that names one W-id and has no row is incomplete-in-ledger.

| path | lines | authority | mark | text |
|---|---|---|---|---|
| theory/CURRENT-POSITION.md | 5 | W-016,W-029,W-067 | unresolved | This edition incorporates the S53 prose, the later interior adoption, and the bounded state/reference/observation clari… |
| theory/CURRENT-POSITION.md | 25 | W-016,W-018 | unresolved | A cell is both what persists and what is placed; it is located at a point outside the cone with coordinates on the thre… |
| theory/CURRENT-POSITION.md | 27 | W-020 | incomplete-in-ledger | - cells may sit exactly on the surface, except at the apex, which is A itself and reserved for A. [S49] A cell is never… |
| theory/CURRENT-POSITION.md | 35 | W-054,W-050 | unresolved | - an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. Its… |
| theory/CURRENT-POSITION.md | 96 | W-017,W-025 | unresolved | - Fixed-ray encoding, inapplicable to cells (TC-020, W-017, W-025): For a finite state with fixed content rays, only ea… |
| theory/CURRENT-POSITION.md | 97 | W-017,W-024,W-025 | unresolved | - Fixed-ray encoding, inapplicable to cells (TC-020, W-017, W-024, W-025): A rise in interior residual requires some co… |
| theory/CURRENT-POSITION.md | 140 | W-038 | incomplete-in-ledger | A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "… |
| theory/CURRENT-POSITION.md | 273 | W-054,W-055,W-016,W-029 | unresolved | The cell rulings of 2026-10-22 (TC-020) settle the unit (the cell)… |
| theory/CURRENT-POSITION.md | 275 | W-050 | incomplete-in-ledger | The theory itself does not say how cells move. That cells move down the slope of the extra room around the cone is a hy… |
| theory/CURRENT-POSITION.md | 277 | W-021,W-028,W-040,W-031 | unresolved | The drawing rule stays unselected: the fan or conic rule is excluded because its gap is constant along rays from A ("We… |
| theory/CURRENT-POSITION.md | 279 | W-052 | incomplete-in-ledger | The thin standing drawing (the fin) stays among the drawings in play as listed but unbuilt; no shape is picked for it a… |
| theory/CURRENT-POSITION.md | 283 | W-029 | incomplete-in-ledger | The geometric state space surrounds the cone and the configuration's expressions, stays between base and apex levels, a… |
| theory/THEORY.md | 20 | W-054,W-055 | unresolved | This document describes the current theory. It distinguishes definitions, conditional mathematical results, application… |
| theory/THEORY.md | 47 | W-018,W-020,W-017,W-024,W-025,W-026 | unresolved | A **cell** is the fundamental unit placed in the geometry (Will, 2026-10-22: "it's "cells" and those are the fundamenta… |
| theory/THEORY.md | 49 | W-018,W-002,W-010 | unresolved | *Superseded 2026-10-22 (TC-020, W-018):* the earlier wording, "Content occupies the local space through its expressions… |
| theory/THEORY.md | 59 | W-008,W-054,W-050 | unresolved | An **agent** is what works on content such that, to some varying degree, that content is expressed. Its reference confi… |
| theory/THEORY.md | 61 | W-026 | incomplete-in-ledger | Whether an agent persists across moments is an empirical question. Each application also declares how it identifies the… |
| theory/THEORY.md | 106 | W-016,W-020 | unresolved | A cell has $d\geq0$ and $h<1$. Zero departure places it on the lateral surface, except at the reserved apex. Nothing ca… |
| theory/THEORY.md | 121 | W-029 | incomplete-in-ledger | - contain every cell of the state (reopened 2026-10-22: Will's answer to "must the envelope contain every cell?" was "I… |
| theory/THEORY.md | 148 | W-055 | incomplete-in-ledger | $L2$ is one system-level scalar per window. The theory receives that value, or receives missing evidence. It does not c… |
| theory/THEORY.md | 164 | W-054 | incomplete-in-ledger | Agents can be measurement units within an application. They are not a mandatory population from which the general theor… |
| theory/THEORY.md | 268 | W-021 | incomplete-in-ledger | These directions from $A$ must not be confused with the horizontal line along which departure is measured from the late… |
| theory/THEORY.md | 294 | W-017,W-025 | unresolved | *Superseded for cells, 2026-10-22 (TC-020, W-017, W-025):* "For a finite state with fixed content rays, only each conte… |
| theory/THEORY.md | 296 | W-017,W-024,W-025 | unresolved | *Superseded for cells, 2026-10-22 (TC-020, W-017, W-024, W-025):* "An increase in interior residual requires some conte… |
| theory/THEORY.md | 301 | W-026 | incomplete-in-ledger | Both are witnesses in Lean (`Obelisk/Cells.lean`). The Lean theorems for the fixed-ray encoding stand; they are inappli… |
| theory/THEORY.md | 313 | W-028 | incomplete-in-ledger | - The **hull rule** takes the convex hull of the cone and all cell points. On 2026-10-22 Will answered "no i don't beli… |
| theory/THEORY.md | 316 | W-021,W-040,W-031 | unresolved | A convex hull is the smallest convex set containing the supplied points and regions. No candidate is selected as the ge… |
| theory/THEORY.md | 344 | W-011 | incomplete-in-ledger | *Applied 2026-10-29 (TC-028, W-011):* Will's revised wording of 2026-10-15 ("2. approve revision") is applied: "energy"… |
| theory/THEORY.md | 367 | W-010,W-026,W-029 | unresolved | An application can study only part of this structure. Sampling cells from part of a system represents only that part. P… |
| theory/formalization/RULES.md | 3 | W-016,W-029 | unresolved | Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R**… |
| theory/formalization/RULES.md | 122 | W-024,W-026 | unresolved | **For cells (TC-020, W-024, W-026):** with azimuth free and identity by label ("same cell"), "moved in / moved out" is … |
| theory/formalization/RULES.md | 162 | W-020,W-004 | unresolved | **Locus note, 2026-10-22 (TC-020, W-020):** A's own level holds no occupant (a point level with A is not a cell of A's … |
| theory/formalization/SIGNATURE.md | 34 | W-018 | incomplete-in-ledger | / Σ-S8 / `Content` / What fills the space. **Superseded as a unit, 2026-10-22 (TC-020, W-018): "content goes too"; kept… |
| theory/formalization/SIGNATURE.md | 35 | W-054,W-008 | unresolved | / Σ-S8a / `Agent` / What works on content such that, to some varying degree, that content is expressed. Its reference c… |
| theory/formalization/SIGNATURE.md | 36 | W-018,W-020,W-017,W-024,W-025,W-026 | unresolved | / Σ-S9 / `Expression` / How content manifests relative to A at a moment: the fundamental unit the model maps, located a… |
| theory/formalization/SIGNATURE.md | 62 | W-017,W-024,W-025 | unresolved | (Σ-F28 `ray : Content → Height × Direction`: the content's height and direction relative to A. It is readable only thro… |
| theory/formalization/SIGNATURE.md | 63 | W-071,W-054 | unresolved | *TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `… |
| theory/formalization/SIGNATURE.md | 65 | W-008,W-054 | unresolved | (Σ-F26 `cluster : Agent → Set Content`, nonempty: the associated content an agent works on; this relation is not the ag… |
| theory/formalization/SIGNATURE.md | 66 | W-071,W-054 | unresolved | *TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `… |
| theory/formalization/SIGNATURE.md | 77 | W-018 | incomplete-in-ledger | / Σ-F8 / `expresses : Expression → Content`; `exprMoment : Expression → Moment` / The content an expression manifests, … |
| theory/formalization/SIGNATURE.md | 79 | W-029 | incomplete-in-ledger | / Σ-F10 / `stateSpace : State → Region` / The region the aggregate expression of a state encloses. It contains the cone… |
| theory/formalization/SIGNATURE.md | 87 | W-019,W-027,W-055 | unresolved | / Σ-F18 / `L2 : Window → Option (Set.Icc 0 1)` / L2 over a window: a known value, or no value. Activation is what L2 is… |
| theory/formalization/SIGNATURE.md | 135 | W-028,W-021,W-040,W-031 | unresolved | / Σ-F34 / `convexHull`, `shadowCl`, `reach` as drawing rules; `DomResp` / Candidate drawing rules and the dominance-res… |

## Dangling references

Checked on this machine, from `/Users/will/Developer/obelisk`:

`ls -ld oversight ~/.hermes/cleanup-receipts experiments/register/hypotheses ../experiments/register/hypotheses /Users/will/Developer/experiments/register/hypotheses /Users/will/oversight /Users/will/Developer/oversight` — each reported “No such file or directory”. `ls` of `/Users/will/.hermes` and of `/Users/will/Developer/obelisk/experiments` and `oversight` reported the same. `find /Users/will/Developer/obelisk -maxdepth 3 -type d` for `oversight`, `hypotheses`, and `cleanup-receipts` printed nothing. `find /Users/will -maxdepth 3 -type d -name oversight` and `find /Users/will/.hermes -maxdepth 2 -type d -name cleanup-receipts` printed nothing. Each extracted target below was then tested with a path existence check (the same fact `ls` reports), relative to the repo root, with `..` normalized and `~` expanded.

`See the source: \`path\`` occurrences found: 51. Targets that resolve: 0. Targets that do not resolve: 51. Occurrences of “See the source” with no backtick path: 15.

### See the source paths that do not resolve

| referencing file | line | target tested | raw backtick |
|---|---|---|---|
| theory/CLAIMS.jsonl | 243 | oversight/research/obelisk/CONJECTURE.md | oversight/research/obelisk/CONJECTURE.md |
| theory/CLAIMS.jsonl | 244 | oversight/research/obelisk/MODEL.md | oversight/research/obelisk/MODEL.md#M22-M30 |
| theory/CLAIMS.jsonl | 245 | oversight/research/obelisk/sources/six-lanes-20260924/ANCHORS.md, oversight/research/obelisk/sources/six-lanes-20260924… | oversight/research/obelisk/sources/six-lanes-20260924/{ANCHORS.md,DISPOSITION.md} |
| theory/CLAIMS.jsonl | 246 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-20261013T203747Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-20261013T203747Z.zip.tar.zst member |
| theory/CLAIMS.jsonl | 247 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/CLAIMS.jsonl | 248 | oversight/research/obelisk/research-20261012/deep-pass/ | oversight/research/obelisk/research-20261012/deep-pass/ (landed by this change from archive member |
| theory/CLAIMS.jsonl | 249 | oversight/research/obelisk/research-20261012/deep-pass-2/ | oversight/research/obelisk/research-20261012/deep-pass-2/ (landed by this change from archive member |
| theory/CLAIMS.jsonl | 250 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/CLAIMS.jsonl | 251 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 143548 (hermes:20261012_211927_0b43bc/m143548) |
| theory/CLAIMS.jsonl | 252 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145366 (hermes:20261012_211927_0b43bc/m145366) |
| theory/CLAIMS.jsonl | 253 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145383 (hermes:20261012_211927_0b43bc/m145383) |
| theory/CLAIMS.jsonl | 254 | oversight/ideate/2026-09-08-canon-objects-as-theory-of-the-author.md | oversight/ideate/2026-09-08-canon-objects-as-theory-of-the-author.md |
| theory/CLAIMS.jsonl | 255 | oversight/ideate/2026-09-18-obeliscal-semantics-names-and-continuity.md | oversight/ideate/2026-09-18-obeliscal-semantics-names-and-continuity.md |
| theory/CLAIMS.jsonl | 256 | oversight/ideate/2026-09-18-obeliscal-semantics.md | oversight/ideate/2026-09-18-obeliscal-semantics.md |
| theory/CLAIMS.jsonl | 257 | oversight/ideate/2026-09-23-scaffolding-shape.md | oversight/ideate/2026-09-23-scaffolding-shape.md |
| theory/CLAIMS.jsonl | 258 | oversight/ideate/2026-09-24-computational-models-and-the-3d-map.md | oversight/ideate/2026-09-24-computational-models-and-the-3d-map.md |
| theory/CLAIMS.jsonl | 259 | oversight/ideate/2026-09-30-surface-generation-and-placement.md | oversight/ideate/2026-09-30-surface-generation-and-placement.md |
| theory/CLAIMS.jsonl | 260 | oversight/ideate/2026-10-02-relational-geometry.md | oversight/ideate/2026-10-02-relational-geometry.md |
| theory/CLAIMS.jsonl | 261 | oversight/research/final-pass-20261015/ledger.json | oversight/research/final-pass-20261015/ledger.json (carried-theory-topics) |
| theory/CLAIMS.jsonl | 262 | oversight/research/institutional-layer/institutional-voice.md | oversight/research/institutional-layer/institutional-voice.md |
| theory/CLAIMS.jsonl | 263 | oversight/research/ex-ante-ontology/retrieval-frontmatter.md | oversight/research/ex-ante-ontology/retrieval-frontmatter.md |
| theory/CLAIMS.jsonl | 275 | oversight/ideate/2026-09-22-l3-research.md | oversight/ideate/2026-09-22-l3-research.md |
| theory/CLAIMS.jsonl | 276 | oversight/ideate/2026-09-23-determining-the-local-axiom.md | oversight/ideate/2026-09-23-determining-the-local-axiom.md |
| theory/CLAIMS.jsonl | 277 | oversight/ideate/2026-09-23-obelisk-l3-dynamics.md | oversight/ideate/2026-09-23-obelisk-l3-dynamics.md |
| theory/CLAIMS.jsonl | 278 | oversight/ideate/2026-09-23-obelisk-last-mile.md | oversight/ideate/2026-09-23-obelisk-last-mile.md |
| theory/CLAIMS.jsonl | 279 | oversight/ideate/2026-09-24-persuasion-meaning-biosystems-agency.md | oversight/ideate/2026-09-24-persuasion-meaning-biosystems-agency.md |
| theory/CLAIMS.jsonl | 280 | oversight/ideate/2026-10-01-biosystems-corollary-hydration.md | oversight/ideate/2026-10-01-biosystems-corollary-hydration.md |
| theory/CLAIMS.jsonl | 281 | oversight/ideate/2026-10-01-obelisk-conceptual-factors-and-cycles.md | oversight/ideate/2026-10-01-obelisk-conceptual-factors-and-cycles.md |
| theory/CLAIMS.jsonl | 282 | oversight/ideate/2026-10-03-system-social-simulation-renewal.md | oversight/ideate/2026-10-03-system-social-simulation-renewal.md |
| theory/CLAIMS.jsonl | 283 | oversight/research/final-pass-20261015/ledger.json | oversight/research/final-pass-20261015/ledger.json (carried-research-topics) |
| theory/conjectures/C-017-reconciliation-open-items-2026-10-13.md | 16 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-20261013T203747Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-20261013T203747Z.zip.tar.zst member |
| theory/conjectures/C-027-obeliscal-semantics-three-layer-theory-meaning.md | 16 | oversight/ideate/2026-09-18-obeliscal-semantics.md | oversight/ideate/2026-09-18-obeliscal-semantics.md |
| theory/conjectures/C-021-kant-session-remaining-correspondence-questions.md | 16 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/conjectures/C-030-surface-generation-placement-what-point-cone.md | 16 | oversight/ideate/2026-09-30-surface-generation-and-placement.md | oversight/ideate/2026-09-30-surface-generation-and-placement.md |
| theory/conjectures/C-016-six-lanes-2026-09-24-founder.md | 16 | oversight/research/obelisk/sources/six-lanes-20260924/ANCHORS.md, oversight/research/obelisk/sources/six-lanes-20260924… | oversight/research/obelisk/sources/six-lanes-20260924/{ANCHORS.md,DISPOSITION.md} |
| theory/conjectures/C-015-model-m22-m30-scaffold-metric-application.md | 16 | oversight/research/obelisk/MODEL.md | oversight/research/obelisk/MODEL.md#M22-M30 |
| theory/conjectures/C-034-retrieval-frontmatter-ex-ante-ontology.md | 16 | oversight/research/ex-ante-ontology/retrieval-frontmatter.md | oversight/research/ex-ante-ontology/retrieval-frontmatter.md |
| theory/conjectures/C-025-canon-objects-as-theory-author-method.md | 16 | oversight/ideate/2026-09-08-canon-objects-as-theory-of-the-author.md | oversight/ideate/2026-09-08-canon-objects-as-theory-of-the-author.md |
| theory/conjectures/C-029-potential-uses-jev-other-computational-models.md | 16 | oversight/ideate/2026-09-24-computational-models-and-the-3d-map.md | oversight/ideate/2026-09-24-computational-models-and-the-3d-map.md |
| theory/conjectures/C-023-kant-session-m145366-scope-probabilistic-reasoning.md | 16 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145366 (hermes:20261012_211927_0b43bc/m145366) |
| theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md | 16 | oversight/research/obelisk/research-20261012/deep-pass-2/ | oversight/research/obelisk/research-20261012/deep-pass-2/ (landed by this change from archive member |
| theory/conjectures/C-031-relational-geometry-obelisk.md | 16 | oversight/ideate/2026-10-02-relational-geometry.md | oversight/ideate/2026-10-02-relational-geometry.md |
| theory/conjectures/C-026-obeliscal-semantics-second-pass-names-continuous.md | 16 | oversight/ideate/2026-09-18-obeliscal-semantics-names-and-continuity.md | oversight/ideate/2026-09-18-obeliscal-semantics-names-and-continuity.md |
| theory/conjectures/C-024-kant-session-m145383-hoffman-markovian-spaces.md | 16 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145383 (hermes:20261012_211927_0b43bc/m145383) |
| theory/conjectures/C-028-scaffolding-shape-conceptual-seal.md | 16 | oversight/ideate/2026-09-23-scaffolding-shape.md | oversight/ideate/2026-09-23-scaffolding-shape.md |
| theory/conjectures/C-022-kant-session-m143548-does-seth-belong.md | 16 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 143548 (hermes:20261012_211927_0b43bc/m143548) |
| theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md | 16 | oversight/research/obelisk/research-20261012/deep-pass/ | oversight/research/obelisk/research-20261012/deep-pass/ (landed by this change from archive member |
| theory/conjectures/C-032-114-ledger-carried-theory-topics.md | 16 | oversight/research/final-pass-20261015/ledger.json | oversight/research/final-pass-20261015/ledger.json (carried-theory-topics) |
| theory/conjectures/C-033-institutional-voice-attribution-authority.md | 16 | oversight/research/institutional-layer/institutional-voice.md | oversight/research/institutional-layer/institutional-voice.md |
| theory/conjectures/C-018-october-12-research-brief-deep-pass.md | 16 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/conjectures/C-014-reconciled-conjecture-conjecture-q1-q10.md | 16 | oversight/research/obelisk/CONJECTURE.md | oversight/research/obelisk/CONJECTURE.md |

“See the source” with no path, so there is nothing to resolve. These are not counted as dangling paths.

| file | line |
|---|---|
| tools/context/.venv/lib/python3.9/site-packages/pydantic/type_adapter.py | 131 |
| theory/CLAIMS.jsonl | 231 |
| theory/CLAIMS.jsonl | 238 |
| theory/conjectures/C-012-conscious-receptor-tenet-condition-scope.md | 16 |
| theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md | 16 |
| theory/conjectures/C-010-stigmergy.md | 16 |
| theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md | 16 |
| theory/conjectures/C-005-sufficient-condition-h1.md | 16 |
| theory/conjectures/C-003-distance-between-configurations.md | 16 |
| theory/conjectures/C-006-stigmergy-stated-formally.md | 16 |
| theory/conjectures/C-004-candidate-drawing-rules-state-space.md | 16 |
| theory/conjectures/C-001-h1-formal-never-zero-form.md | 16 |
| theory/conjectures/C-009-reference-that-drifts.md | 16 |
| theory/conjectures/C-002-agent-s-reference-may-be-repeating.md | 16 |
| theory/conjectures/C-008-theorems-rulings-already-imply.md | 16 |

### `locations[].path`

Location entries: 262. Paths that resolve: 245. Paths that do not resolve: 17. Every `carriers[].path` and every approval-carrier path was checked as well; missing carrier paths: 0.

| register id | jsonl line | path |
|---|---|---|
| H-001 | 269 | ../experiments/register/hypotheses/H-001-approach-slows-proportion-near-surface.md |
| H-002 | 270 | ../experiments/register/hypotheses/H-002-no-free-shrink.md |
| H-003 | 271 | ../experiments/register/hypotheses/H-003-stigmergy-makes-shrinking-persist.md |
| H-004 | 272 | ../experiments/register/hypotheses/H-004-cycling-reference-makes-l3-swing.md |
| H-005 | 273 | ../experiments/register/hypotheses/H-005-enclosing-agents-change-more-slowly.md |
| H-006 | 274 | ../experiments/register/hypotheses/H-006-conclusion-as-unit-semantic-attribution.md |
| H-007 | 275 | ../experiments/register/hypotheses/H-007-l3-research-closing-synthesis.md |
| H-008 | 276 | ../experiments/register/hypotheses/H-008-determining-local-axiom.md |
| H-009 | 277 | ../experiments/register/hypotheses/H-009-obelisk-l3-optimal-dynamics-feedback-explanatory.md |
| H-010 | 278 | ../experiments/register/hypotheses/H-010-obelisk-last-mile.md |
| H-011 | 279 | ../experiments/register/hypotheses/H-011-persuasion-meaning-biosystems-agency-physics-persuasion.md |
| H-012 | 280 | ../experiments/register/hypotheses/H-012-biosystems-corollary-hydration-that-became-readback.md |
| H-013 | 281 | ../experiments/register/hypotheses/H-013-obelisk-conceptual-factors-whitespace-cycles.md |
| H-014 | 282 | ../experiments/register/hypotheses/H-014-system-level-social-simulation-circulation-scaffold.md |
| H-015 | 283 | ../experiments/register/hypotheses/H-015-114-ledger-carried-research-topics.md |
| H-016 | 284 | ../experiments/register/hypotheses/H-016-high-activation-with-non-falling-gap-under-damage.md |
| H-017 | 285 | ../experiments/register/hypotheses/H-017-blocking-damage-gives-high-activation-with-zero-change.md |

### Source-section paths in the conjecture files

These are the backtick paths on `Location:` lines in `theory/conjectures/`. They are not the “See the source:” phrase. They were checked because several files say “See the source.” on one line and name the path in the Source section. None of the ones that fail are treated as resolving.

Location backticks: 40. Resolving: 0. Not resolving: 40.

| file | line | path |
|---|---|---|
| theory/conjectures/C-001-h1-formal-never-zero-form.md | 20 | oversight/research/obelisk/CURRENT-POSITION.md |
| theory/conjectures/C-001-h1-formal-never-zero-form.md | 20 | oversight/research/obelisk/formalization/RULES.md |
| theory/conjectures/C-001-h1-formal-never-zero-form.md | 20 | program/proofs/claim-map.json |
| theory/conjectures/C-001-h1-formal-never-zero-form.md | 20 | h1 |
| theory/conjectures/C-002-agent-s-reference-may-be-repeating.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-003-distance-between-configurations.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-004-candidate-drawing-rules-state-space.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-005-sufficient-condition-h1.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-006-stigmergy-stated-formally.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-008-theorems-rulings-already-imply.md | 26 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-009-reference-that-drifts.md | 20 | oversight/research/obelisk/research-20261012/EXTENSIONS.md |
| theory/conjectures/C-010-stigmergy.md | 20 | oversight/research/obelisk/CURRENT-POSITION.md |
| theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md | 20 | oversight/research/obelisk/CURRENT-POSITION.md |
| theory/conjectures/C-012-conscious-receptor-tenet-condition-scope.md | 20 | oversight/research/obelisk/CURRENT-POSITION.md |
| theory/conjectures/C-013-interior-ontology-what-interior-its-residual.md | 20 | oversight/research/obelisk/research-20261012/WILL-REMARKS.md |
| theory/conjectures/C-013-interior-ontology-what-interior-its-residual.md | 20 | oversight/research/obelisk/CURRENT-POSITION.md |
| theory/conjectures/C-014-reconciled-conjecture-conjecture-q1-q10.md | 20 | oversight/research/obelisk/CONJECTURE.md |
| theory/conjectures/C-015-model-m22-m30-scaffold-metric-application.md | 20 | oversight/research/obelisk/MODEL.md |
| theory/conjectures/C-016-six-lanes-2026-09-24-founder.md | 20 | oversight/research/obelisk/sources/six-lanes-20260924/{ANCHORS.md,DISPOSITION.md} |
| theory/conjectures/C-017-reconciliation-open-items-2026-10-13.md | 20 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-20261013T203747Z.zip.tar.zst member |
| theory/conjectures/C-018-october-12-research-brief-deep-pass.md | 20 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md | 20 | oversight/research/obelisk/research-20261012/deep-pass/ (landed by this change from archive member |
| theory/conjectures/C-019-first-deep-pass-candidate-dossiers-attacks.md | 20 | ) |
| theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md | 20 | oversight/research/obelisk/research-20261012/deep-pass-2/ (landed by this change from archive member |
| theory/conjectures/C-020-second-deep-pass-candidate-results-attacks.md | 20 | ) |
| theory/conjectures/C-021-kant-session-remaining-correspondence-questions.md | 20 | ~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst member |
| theory/conjectures/C-022-kant-session-m143548-does-seth-belong.md | 20 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 143548 (hermes:20261012_211927_0b43bc/m143548) |
| theory/conjectures/C-023-kant-session-m145366-scope-probabilistic-reasoning.md | 20 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145366 (hermes:20261012_211927_0b43bc/m145366) |
| theory/conjectures/C-024-kant-session-m145383-hoffman-markovian-spaces.md | 20 | oversight/research/obelisk/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl, row 145383 (hermes:20261012_211927_0b43bc/m145383) |
| theory/conjectures/C-025-canon-objects-as-theory-author-method.md | 20 | oversight/ideate/2026-09-08-canon-objects-as-theory-of-the-author.md |
| theory/conjectures/C-026-obeliscal-semantics-second-pass-names-continuous.md | 20 | oversight/ideate/2026-09-18-obeliscal-semantics-names-and-continuity.md |
| theory/conjectures/C-027-obeliscal-semantics-three-layer-theory-meaning.md | 20 | oversight/ideate/2026-09-18-obeliscal-semantics.md |
| theory/conjectures/C-028-scaffolding-shape-conceptual-seal.md | 20 | oversight/ideate/2026-09-23-scaffolding-shape.md |
| theory/conjectures/C-029-potential-uses-jev-other-computational-models.md | 20 | oversight/ideate/2026-09-24-computational-models-and-the-3d-map.md |
| theory/conjectures/C-030-surface-generation-placement-what-point-cone.md | 20 | oversight/ideate/2026-09-30-surface-generation-and-placement.md |
| theory/conjectures/C-031-relational-geometry-obelisk.md | 20 | oversight/ideate/2026-10-02-relational-geometry.md |
| theory/conjectures/C-032-114-ledger-carried-theory-topics.md | 20 | oversight/research/final-pass-20261015/ledger.json (carried-theory-topics) |
| theory/conjectures/C-033-institutional-voice-attribution-authority.md | 20 | oversight/research/institutional-layer/institutional-voice.md |
| theory/conjectures/C-034-retrieval-frontmatter-ex-ante-ontology.md | 20 | oversight/research/ex-ante-ontology/retrieval-frontmatter.md |

A file named `CONJECTURE.md` exists at `origin/origin-2026-09/proof-bundle-and-session-seal/obelisk-session-seal-2026-09-23-v2/prior-seal/baseline/docs/research/obelisk-three-layer-reproof/CONJECTURE.md`. That is not the path `oversight/research/obelisk/CONJECTURE.md` cited by C-014. No `VISIBLE-TURNS.jsonl` exists anywhere in the checkout.

## Rulings absent from carriers

Carrier text, for this section, is the four files the register and the theory text actually carry rulings in: `theory/CURRENT-POSITION.md`, `theory/THEORY.md`, `theory/formalization/RULES.md`, and `theory/formalization/SIGNATURE.md`. A ruling is in the ledger when some register row has that key as `approval.key`. A mention inside another row is not a row of its own. A verbatim of 40 characters or more was also searched in the four files, so a sentence carried without its key still counts as text. Shorter replies (“No”, “The second”, “yes”) were not searched as bare strings.

Plain keys W-001 through W-084: 84, with no number missing. Of those, carried in both text and ledger: 12. Absent from the four text files, present as a governing key: 6. Present in the four text files, no governing row: 20. Absent from both: 46.

W-038 and W-050 are the known case of text without a register row. Both are in `theory/CURRENT-POSITION.md` (lines 140 and 275) and neither is a governing key.

### Absent from the four text files (governing row exists)

| key | approvals line | topic | governing rows | text files | also in theory, outside the four |
|---|---|---|---|---|---|
| W-001 | 35 | claims ruling, burst 1 item 1: full-cone-versus-bounded-solid | full-cone-versus-bounded-solid | — | — |
| W-003 | 37 | claims ruling, burst 1 item 3: CL-185 | CL-185 | — | — |
| W-005 | 39 | claims ruling, burst 2 item 1: CL-183 | CL-183 | — | — |
| W-007 | 41 | claims ruling, burst 2 item 3: CL-184 | CL-184 | — | theory/changes/TC-028-fifteen-october-wordings.md |
| W-012 | 46 | claims ruling, burst 3 item 3: C-008 | C-008 | — | theory/claims-bindings.json, theory/PROOFS.md, theory/proofs/CLAIM-MAP.md, theory/proofs/claim-map.json, theory/proofs/… |
| W-013 | 47 | claims ruling, burst 3 item 4: C-001 | C-001 | — | — |

### Absent from the ledger only (in the four text files, no governing row)

| key | approvals line | topic | governing rows | text files | also in theory, outside the four |
|---|---|---|---|---|---|
| W-016 | 51 | R1: nothing inside the cone | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md | theory/claims-bindings.json, theory/CONNECTED-RESEARCH.md, theory/changes/TC-029-clean-edition.md, theory/changes/TC-03… |
| W-020 | 55 | R5: a cell level with A is not an occupant | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/claims-bindings.json, theory/PROOFS.md, theory/RECONCILIATION-20261020.md, theory/changes/TC-029-clean-edition.m… |
| W-021 | 56 | R6: motion along a ray from A is measured change | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/changes/TC-021-register-rows-follow-cell-and-hull-rulings.md, theory/changes/README.md, theory/changes/TC-023-ex… |
| W-022 | 57 | R7: measure from A, triangulate the surface distance | cited, no row | CURRENT-POSITION.md, THEORY.md | theory/changes/TC-029-clean-edition.md, theory/formalization/ONTOLOGY.json |
| W-023 | 58 | R8: A is the reference point; surface distance is measured | cited, no row | CURRENT-POSITION.md, THEORY.md | theory/formalization/ONTOLOGY.json |
| W-024 | 59 | D1: azimuth can change | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/changes/TC-022-theory-place-symbol-and-register-notes.md, theory/changes/TC-030-oldest-proofs-into-the-cell-era.… |
| W-025 | 60 | D3: reading of R2 | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/changes/TC-022-theory-place-symbol-and-register-notes.md, theory/changes/TC-030-oldest-proofs-into-the-cell-era.… |
| W-026 | 61 | D7: a turned cell is the same cell | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/changes/README.md, theory/changes/TC-023-expression-outside-quotation-and-register-notes.md, theory/formalizatio… |
| W-027 | 62 | D10: L2 is a degree | cited, no row | CURRENT-POSITION.md, THEORY.md, SIGNATURE.md | theory/changes/TC-027-l2-stays-given-from-outside.md, theory/formalization/ONTOLOGY.json, theory/formalization/GAPS.md,… |
| W-028 | 63 | D16: the hull's bridge is not gap | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/PROOFS.md, theory/changes/TC-022-theory-place-symbol-and-register-notes.md, theory/changes/TC-025-the-four-drawi… |
| W-029 | 64 | D2: containment of every cell (A6) reopened | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/PROOFS.md, theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md… |
| W-031 | 66 | The drawing rule: tent stays the working default; a test on real motion is to decide | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/REFERENCES.md, theory/CONNECTED-RESEARCH.md, theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-ag… |
| W-038 | 73 | Whether the reading over two stretches in a row must equal the two stretch readings added… | — | CURRENT-POSITION.md | theory/changes/TC-029-clean-edition.md, theory/changes/README.md |
| W-040 | 75 | Which drawings of the extra room stay in play | cited, no row | CURRENT-POSITION.md, THEORY.md, RULES.md, SIGNATURE.md | theory/claims-bindings.json, theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-agent-moves-cells-toward-… |
| W-050 | 85 | Motion: the theory stays silent; 'cells move down the slope of the extra room' is the pro… | — | CURRENT-POSITION.md, THEORY.md | theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md, theory/changes/T… |
| W-052 | 87 | The drawing, parts 1 and 2 of question 1: the thin standing blade stays listed but unbuil… | — | CURRENT-POSITION.md | theory/changes/TC-029-clean-edition.md, theory/changes/README.md |
| W-054 | 89 | Core question 3 (D4, D15): what an agent is now that cells are the units. Will picks read… | cited, no row | CURRENT-POSITION.md, THEORY.md, SIGNATURE.md | theory/CONNECTED-RESEARCH.md, theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-agent-moves-cells-toward… |
| W-055 | 90 | Core question 4 (D5): L2, the system's activation, stays supplied: the theory receives it… | cited, no row | CURRENT-POSITION.md, THEORY.md, SIGNATURE.md | theory/CONNECTED-RESEARCH.md, theory/current.md, theory/decisions.md, theory/changes/TC-029-clean-edition.md, theory/ch… |
| W-067 | 104 | The approved theory text may be cleaned up: first the four 15 October wordings (W-004, W-… | cited, no row | CURRENT-POSITION.md | theory/changes/TC-029-clean-edition.md, theory/changes/README.md, theory/changes/TC-028-fifteen-october-wordings.md |
| W-071 | 110 | The seven oldest Lean modules (kept byte-for-byte from the canonicle import) may be updat… | cited, no row | SIGNATURE.md | theory/changes/TC-030-oldest-proofs-into-the-cell-era.md, theory/changes/README.md, theory/proofs/CLAIM-MAP.md, theory/… |

### Absent from both the four text files and the ledger

| key | approvals line | topic | governing rows | text files | also in theory, outside the four |
|---|---|---|---|---|---|
| W-030 | 65 | The 'shrink fastest' motion as a declared synthetic law for test worlds | — | — | theory/claims-bindings.json, theory/proofs/CLAIM-MAP.md, theory/proofs/claim-map.json |
| W-032 | 67 | How much blur in the positions the real-motion test may carry before its answer counts | — | — | — |
| W-033 | 68 | Whether the real-motion test may use how fast cells move, or only which way they go | — | — | — |
| W-034 | 69 | Whether a cell's activation sets how fast it moves | — | — | — |
| W-035 | 70 | Whether the first real-motion test watches pairs of cells or lone cells only | — | — | — |
| W-036 | 71 | Whether to make a rule about single cells reaching the cone's surface, or leave 'no rule … | — | — | theory/changes/TC-029-clean-edition.md |
| W-037 | 72 | A cell slid straight out to twice its distance from the top point: whether the extra room… | — | — | theory/changes/TC-029-clean-edition.md |
| W-039 | 74 | Whether a group of cells that have met and move together should get its own word in the t… | — | — | theory/changes/TC-029-clean-edition.md |
| W-041 | 76 | Fast-forward of main to the reviewed head branch at ca300ff, with Will's qualifications o… | — | — | — |
| W-042 | 77 | The rule for an essay's error in the direction check on real dated essays | — | — | — |
| W-043 | 78 | Spending on the direction check on real dated essays (queue item 37) | — | — | — |
| W-044 | 79 | The reader route and model for the direction check: the subscription route with the harne… | — | — | — |
| W-045 | 80 | After the direction check's AGAINST at the bar (tracker #92): accept the verdict, or run … | — | — | — |
| W-046 | 81 | The second reader's gate stop (tracker #95): the mid-size model's harness boilerplate los… | — | — | — |
| W-047 | 82 | The second reader's gate failure (tracker #95): accept it, reword the gate's surrounding … | — | — | — |
| W-048 | 83 | Merge 2: fast-forward main from ca300ff with the real-text direction check (tracker #91-#… | — | — | — |
| W-049 | 84 | Direction after the OODA memo (records/runs/20261028-ooda/MEMO.md): close the real-text l… | — | — | — |
| W-051 | 86 | The drawing, part 3 of question 1: a test that favours one drawing records it as favoured… | — | — | theory/changes/TC-029-clean-edition.md |
| W-053 | 88 | Core question 2 (D2, A6): must the extra room drawn around the cone hold every cell? Will… | — | — | theory/changes/TC-029-clean-edition.md, theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md |
| W-056 | 91 | PREDICTIONS.md §8 question 2 (candidate 1's immunization): whether windows that break 'A … | — | — | theory/changes/TC-029-clean-edition.md |
| W-057 | 94 | Merge 3: fast-forward main from 13afad7 with the first synthetic loop under rival dynamic… | — | — | — |
| W-058 | 95 | W-049 step 4 (real text in a domain with a computable mapping) is not to be scoped yet | — | — | — |
| W-059 | 96 | The GitHub copies of Obelisk made on 2026-10-29 from the founder account were asked for b… | — | — | — |
| W-060 | 97 | Step 0 of the organization exercise (the safe housekeeping) may proceed | — | — | — |
| W-061 | 98 | arkenOS is retired as a lead and owner of the project, but must stay able to pick up new … | — | — | — |
| W-062 | 99 | arkenOS re-entry set up: notice in its instruction files, guard on the main folder, re-en… | — | — | — |
| W-063 | 100 | The finished working copies and their landed branches may be tidied away, every name reco… | — | — | — |
| W-064 | 101 | Of the three arkenOS-era rules, only 'Do not make Will a messenger to Hermes' is kept; th… | — | — | — |
| W-065 | 102 | Questions reach Will one at a time, each with a picture and the head's pick | — | — | — |
| W-066 | 103 | What the head may decide alone, with three changes: no spending without Will's word; the … | — | — | theory/changes/TC-029-clean-edition.md, theory/changes/TC-028-fifteen-october-wordings.md |
| W-068 | 106 | Will confirms that the four changes in TC-028's before/after table are the edits he appro… | — | — | theory/changes/TC-029-clean-edition.md |
| W-069 | 107 | The clean edition (TC-029) is approved as an organizational cleanup only; any change to a… | — | — | theory/changes/TC-029-clean-edition.md |
| W-070 | 109 | The sentence-by-sentence index of the approved theory (theory/CLAIMS.jsonl, the claims re… | — | — | — |
| W-072 | 111 | Merge 4: finished and reviewed work to main with known failures recorded; unfinished proo… | — | — | — |
| W-073 | 112 | The nine results proved on 22 October are recorded as proved under their stated assumptio… | — | — | — |
| W-074 | 113 | Append dated corrections identifying the seven older rulings as button clicks, preserving… | — | — | — |
| W-075 | 121 | The dormant paid research tool's key file in the main checkout (tools/context/.env.local)… | — | — | — |
| W-076 | 122 | The notes vault stays whole and in place for now; a separate home outside the code projec… | — | — | — |
| W-077 | 123 | Measuring L2 first (2026-10-22) and L2 given from outside (W-055) both hold: the first is… | — | — | theory/current.md, theory/decisions.md |
| W-078 | 124 | Hermes's comments arrive in a shared folder Hermes's account can write and the head can r… | — | — | — |
| W-079 | 125 | Will's answers to the eight remaining decisions, and the instruction to finish the proof … | — | — | — |
| W-080 | 126 | The 'Three cones in one cone' claude.ai session belongs in the Obelisk research library | — | — | theory/sources/three-cones-202610/README.md |
| W-081 | 127 | Optimus (arkenOS) owns a short desk-only proposal for external activation measurement | — | — | — |
| W-082 | 128 | What activation (L2) means: how strongly actors across the system recognize A as existent… | — | — | theory/current.md, theory/decisions.md |
| W-083 | 129 | The activation target (and Obelisk) is system-general, not restricted to human or social … | — | — | theory/current.md, theory/decisions.md |
| W-084 | 130 | Seal the head and hand off to a new head session: handover record, merge of the head bran… | — | — | — |

### Correction rows and the two keys that are not W-numbers

Eleven approval rows are corrections attached to a W-number (`W-054-tc`, `W-055-tc`, `W-067-tc`, `W-069-note`, and seven `W-0xx-input` rows). They are approvals. They are not a second ruling with the same number. Two further keys are not W-ids. `INTERIOR` governs register rows, including the interior block and several retired rows. `INTERIOR-SCOPE` governs none.

| key | approvals line | class | governing rows | in the four text files |
|---|---|---|---|---|
| W-054-tc | 92 | both | — | — |
| W-055-tc | 93 | both | — | — |
| W-067-tc | 105 | both | — | — |
| W-069-note | 108 | both | — | — |
| W-031-input | 114 | both | — | — |
| W-036-input | 115 | both | — | — |
| W-045-input | 116 | both | — | — |
| W-046-input | 117 | both | — | — |
| W-048-input | 118 | both | — | — |
| W-057-input | 119 | both | — | — |
| W-058-input | 120 | both | — | — |
| INTERIOR | 33 | absent-from-text | CL-029, CL-030, CL-031, CL-032, CL-033, CL-034, CL-035, CL-036, CL-037, CL-145,… | — |
| INTERIOR-SCOPE | 34 | both | — | — |

## Contradictions

Compared `research/operating-state.json` (as of 2026-11-09) with `research/compiler-contract.md` and `research/system-spec.md`. Each item is a place those texts assign different standing to the same named thing.

**Shared project.** `operating-state.json` decision `direction-fundamentals` has status `confirmed_direction` and disposition `integrated`. Its summary says shared project and goal-directedness are fundamental across systems. `research/system-spec.md` line 25 states the same sentence, and the mathematical-objects row (line 42) requires objects and relations for shared project. `research/compiler-contract.md` §3.3 lists shared project with signature carrier *none* and status **unresolved**: `GoalDirected` is primitive and agent-scoped, and no project sort or relation is ruled. Section 5 says shared project has no ruled signature representation and that specifying it requires Will's meaning. Goal-directedness is not given the unresolved mark in that table. The contract points at the primitive predicate. The conflict is the shared-project object. The direction register calls it confirmed and integrated. The contract calls the object unresolved and still in need of Will's meaning. Those are different layers, a direction and a signature gap, and the status words still disagree.

**Composition.** `system-spec.md` line 25 says the conceptual account must retain composition, and line 42 requires objects for it. `compiler-contract.md` §3.3 lists composition with carrier *none* and status **deferred**, because `project-composition-question` is an open investigation. Section 5 repeats that deferral. `operating-state.json` does not contain the word composition. Its gate `semantic-compiler-contract` is `verified` and points at the contract. Other decisions list `research/system-spec.md` as an integration path. The verified contract and the requirements file therefore stand differently on composition, and the direction register does not record a sentence that chooses between them.

**Source, IR, and views.** `operating-state.json` marks gate `semantic-compiler-contract` `verified`. The next action says the concrete design exists, names four-tier surface language and source/IR/view authority among its parts, says review passed, and says the contract adopts no theory, toolchain, backend, or dependency. `system-spec.md` line 16 says no specific source/IR/view authority or backend has been adopted, and that the obligations table is a design brief rather than a claim that an IR already exists. Line 49 says the baseline does not pretend those design choices were settled in earlier sessions. `compiler-contract.md` opens with “Status: design output, not adopted architecture,” and §3.2 states a choice: authoritative source is versioned Markdown, IR is typed JSON records plus the Lean signature, views are disposable projections. All three agree that this is not an adopted theory and not a running compiler (`compiler-implementation` is `not_implemented` in the operating state). They disagree on whether a source/IR/view choice is now the current design: the operating state says that design is verified, the requirements file says the choices were not settled, and the contract both states the choice and says it is not adopted.

**Activation's object row.** `direction-fundamentals` says activation is A-salience, not compliance, with status `confirmed_direction`. `system-spec.md` line 26 says activation concerns A's consequential and existential salience in within-system engagement, that highly activated opposition is possible, that there is no adopted universal maximal-opposition law, and that externally supplied L2 remains. `compiler-contract.md` says an `exactMatch` must never express “activation = compliance,” which stands with those two. Section 3.3's engagement row names `L2` as engagement and says engagement maps to activation only by declared correspondence. The salience reading is confirmed in the direction register and in the requirements file. The contract does not give that reading its own represented object. It files L2 under engagement and leaves the map as correspondence.

The other confirmed directions were set beside both files and do not disagree with them. Concurrent modes, denotation distinguished from truth-decidability, GitHub not load-bearing, recovery still unverified, the external notes corpus left external, and `architecture.md` / `programme.md` as historical proposals are stated in the same way in the operating state and in `system-spec.md`, and the contract repeats the concurrent-modes, denotation, GitHub, and recovery sentences. Neither the contract nor the requirements file calls the configuration/state distinction a discovery. The operating state's sentence that this distinction is not a discovery has no contrary sentence in the other two.

## Reconciliation table

The three ledgers are `theory/CLAIMS.jsonl` (285 rows), `theory/proofs/claim-map.json` (33 claims), and `theory/APPROVALS.jsonl` (130 keys). A register row and a map claim overlap when the register id is the map id (`kind: claim-map`) or when a register row's `claim_map` array names the id. An approval and a register row overlap when the row's `approval.key` is that approval.

### What each ledger contains

| ledger | what is in it |
|---|---|
| `theory/CLAIMS.jsonl` | 285 rows. Kinds: carrier 201, conjecture 39, hypothesis 17, claim-map 20, editorial 7, approval-text 1. Status: approved 199, unapproved 64, retired 22. 220 rows have an approval key. 65 do not. Ids: CL-001–CL-209 with retirements inside that range (209 CL ids), C-001–C-039 (39), H-001–H-017 (17), and 20 claim-map ids. |
| `theory/proofs/claim-map.json` | 33 claims. proved 27, encoding_limit 3 (`state-law-domain`, `state-space-expressions`, `header-status`), conditional 1 (`exterior-links`), hypothesis_not_asserted 1 (`h1`), candidate_not_selected 1 (`cylinder-candidate`). |
| `theory/APPROVALS.jsonl` | 130 keys, no duplicates. W-001–W-084 with no gap (84). Eleven correction keys. S keys present: S10, S11, S13, S14, S15, S19, S20, S23, S24, S25, S26, S27, S28, S29, S30, S31, S32, S34, S35, S39, S40, S41, S42, S44, S45, S46, S47, S48, S49, S50, S51, S52, S54. Missing S numbers between the lowest and highest present S key: S12, S16, S17, S18, S21, S22, S33, S36, S37, S38, S43, S53. Plus `INTERIOR` and `INTERIOR-SCOPE`. |

### Claim map against the register

In both, as a `kind: claim-map` row (20): aperture, arrangement, boundary, circle-segment, cylinder-candidate, diminishing-returns, exterior-links, finite-sandwich, full-cone-versus-bounded-solid, h1, interior-core, lipschitz, model-nonvacuity, normalization, reference-geometry, rel-departure, rel-departure-recovery, state-law-domain, state-law-reading, state-space-expressions.

In the map and named by another row's `claim_map` field, with no row of their own (3): e7a-gap-distance, e7c-room-hemisphere-slices, e7d-cone-dual-slope. C-008 names e7a-gap-distance, e7c-room-hemisphere-slices, and e7d-cone-dual-slope. h1 is both a claim-map row and named by C-001 and by carrier rows.

In the map only, no register row and no `claim_map` link (10): attraction, cell-admissibility, cell-rules, cells, heredity, never-raises-instances, reach-in-sweep, wedges, week-facts, header-status.

Claim-map ids that appear as register ids and are not in the map: none.

### Approvals against the register

Approval keys that govern at least one register row: 37. Approval keys that govern none: 93. Register approval keys that are not in `APPROVALS.jsonl`: none.

Keys that govern no row:

INTERIOR-SCOPE, S10, S11, S13, S14, S15, S19, S20, S23, S24, S25, S26, S27, S28, S29, S34, W-016, W-020, W-021, W-022, W-023, W-024, W-025, W-026, W-027, W-028, W-029, W-030, W-031, W-031-input, W-032, W-033, W-034, W-035, W-036, W-036-input, W-037, W-038, W-039, W-040, W-041, W-042, W-043, W-044, W-045, W-045-input, W-046, W-046-input, W-047, W-048, W-048-input, W-049, W-050, W-051, W-052, W-053, W-054, W-054-tc, W-055, W-055-tc, W-056, W-057, W-057-input, W-058, W-058-input, W-059, W-060, W-061, W-062, W-063, W-064, W-065, W-066, W-067, W-067-tc, W-068, W-069, W-069-note, W-070, W-071, W-072, W-073, W-074, W-075, W-076, W-077, W-078, W-079, W-080, W-081, W-082, W-083, W-084

Of the plain W-001–W-084 keys, the ones with no governing row are the “absent from the ledger only” and “absent from both” lists in the previous section. The nine proof-only map rows that do exist (`aperture`, `arrangement`, `boundary`, `circle-segment`, `diminishing-returns`, `finite-sandwich`, `lipschitz`, `rel-departure`, `rel-departure-recovery`) have `status: unapproved`, `claim_map_status: proved`, and no approval key. W-073's text says to record those nine as proved under their assumptions and not adopted. The rows record proved and unapproved. They do not cite W-073.

### Only in one ledger

Only in the register: the 201 carrier rows, 39 conjecture rows, 17 hypothesis rows, 7 editorial rows, and 1 approval-text row. None of those ids are claim-map ids. The hypotheses' paths are the dangling `../experiments/register/hypotheses/` locations. The conjectures are one row per file in `theory/conjectures/`. The register points them at line 1 or at the file with no line range; where the file still has the "See the source" sentence, that sentence is later in the file.

Only in the claim map: the nine unbound proof claims (`cells`, `cell-rules`, `week-facts`, `never-raises-instances`, `heredity`, `cell-admissibility`, `wedges`, `attraction`, `reach-in-sweep`), the three E7 ids that C-008 only links, and `header-status`.

Only in the approvals file: every key in the “govern no row” list above. That list is the approvals that have no register row. It includes W-038 and W-050, which are in `CURRENT-POSITION.md`, and the correction keys, which are notes on other W-rows rather than separate claims.

