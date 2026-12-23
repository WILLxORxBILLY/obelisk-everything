# OB-BANK-4: programs and Lean files named by the proof-bank note

All paths below are under `3-studies/exchange-and-witnesses/`. Nothing was run. Every status is the file's own.

## frame-query-01a290db
- **What the programs are:** 10 of the 64 menu banks (Menu3456 to Menu4032), 640 menus. The form is `model` with `port` and `compare`, `case`, literal `read` columns, `compile` with `braid`, `covers`. The banks do not depend on each other or on the other six programs.
- **What is declared:** two ports E and M; Z = other(E,E), F = other(E,M); 18 ordered triples; one 18-bit column `chiBit`; 64 grant columns in each file.
- **What is built:** each grant is compiled under braid at place 0 and at place 1. There is no `change`, so no paid step.
- **What is judged:** one `covers(q,chiBit)` per menu. The ten files hold 600 `prove` and 40 `refute`. Refutes per file, in order: 0, 4, 4, 0, 0, 4, 8, 6, 6, 8. [001-004]
- **In Lean:** none on this list.
- **What result this carries:** `Result.md` §7: "The [64 .obl banks](obl/banks/) compute and test all 4,096 quotients." A text count over all 64 files gives 3,912 prove and 184 refute, the numbers in its table. The banks state less than the headline criterion: no frame turn occurs in them, so "the unrecovered menus are those fixed by a frame turn" is not said in .obl.
- **What the programs show beyond the report:** menu bits 0 to 11 sit at triple positions 2-10, 13, 14, 17 (checked on all 4,096). The six positions always 0 are the triples with Z in the middle. `chiBit` is typed in here, not computed by `turn` and `compare`. No contradiction seen.
- **Not read:** the other 54 banks (text-counted only) and the six direct programs (only the head of Crossing.obl seen).

## generate-29199
- **What the programs are:** one, `Regrow.obl`, 1,790 lines. Form: `model`, `case`, `read`, `other`, `change`, `covers`.
- **What is declared:** 12 cases; 30 literal columns (15 pairs of 6 points, for partitions P and Q) and one `unit`. By the columns, the cases are the ordered pairs of four partitions: 0345|1|2, 045|12|3, 05|12|34, 03|15|24.
- **What is built:** the join of P and Q by path closure (j01 to j45), then the first reduced side by closure with one point's block removed (s01 to s45). 850 `change`.
- **What is judged:** one `prove covers` of the 30 inputs over `s01`. [005-007]
- **In Lean:** none on this list.
- **What result this carries:** `Result.md` §6: the program "computes both relational join and split using Boolean path closure on the twelve ordered distinct inputs of the six-point minimum witness, checked against Python." The program computes them.
- **What the programs show that the report does not say:** the one judgment holds by construction, because s01 is computed from the columns it is tested against. The file holds no expected value for any j or s bit. Its correctness rests wholly on the outside Python check. It is a circuit, not a proof of regeneration.
- **Not read:** nothing of the program.

## identity-29199
- **What the programs are:** one, `Silent.obl`, same form.
- **What is declared:** 21 cases; 7 pairs of reply columns a, b; typed columns `orbit` (18 labels, 0 to 17), `orientation`, `ordered`.
- **What is built:** s = a OR b for seven cuts, 7 `change`.
- **What is judged:** 2 `prove`, 1 `refute`: the seven bits recover the orbit; not the ordered case; with `orientation` added, the ordered case. [008, 009]
- **In Lean:** none on this list.
- **What result this carries:** `Result.md`, "Verification and limits": it "verifies the one-sided OR assembly and recovery judgments on 21 states ... It does not prove the blind reconstruction algorithm." Same. The program has no judgment that any of the seven bits is necessary.
- **Not read:** nothing of the program.

## joint-29199
- **What the programs are:** one, `Cuts.obl`, same form.
- **What is declared:** 27 cases (three contacts, each in one of three states); 12 input columns.
- **What is built:** for each of three cuts, a "changed at all" bit (OR) and a parity bit (XOR) of the two contacts that cross it. 9 `change`.
- **What is judged:** two `refute` (retention bits do not fix a parity bit; parity bits do not fix a retention bit) and one `prove` (two parity bits fix the third). [010, 011]
- **In Lean:** none on this list.
- **What result this carries:** `Result.md` §2 gives the record (P,T) with even parity; the last section says the ".obl replay checks all 27 reduced three-label inputs." The program is the three-label case only: independence of the two readings, and the sufficiency half of "n-1 parity bits". Less than §3's completeness.
- **Not read:** nothing of the program.

## metric-29078
- **What the programs are:** two Lean files. `Exchange.lean` is the generated certificate of `Exchange.obl` (not on the list).
- **In Lean, Exchange.lean:** imports ForceDictionary and StandardComplexity. 7 theorems: the derived formula equals the column `bounded` on 16 cases; `relative` covers it; five derivations refuted by named colliding pairs (from the constant column, and from each three of the four sign bits). 0 sorry, 0 axiom declarations, 0 native_decide; proofs by `decide`, `rfl`. [015, 016]
- **In Lean, Metric.lean:** imports four Mathlib modules. 6 theorems over ℂ and ℝ: -x = x gives x = 0; orthogonal inputs give two orders of opposite sign; two determinant/discriminant identities; a trace-ratio rearrangement; no positive g with g/4 = g. 0, 0, 0. [017, 018]
- **What result this carries:** `Read.md`, "Verification": "Metric.lean verifies the displayed algebraic steps. The compactness and spectral arguments above are mathematical proofs in prose."
- **What the files show:** neither Lean file states the four-way equivalence (no fading, onto, distance kept, shared inner product) or the bounded-echo criterion. The proof-bank note names these two files with that theorem; they do not carry it. The `bounded` column is typed in as the parity of the four sign bits, so the certificate does not derive boundedness from any matrix. The derived formula has 13 `change` nodes although its target is a free XOR of four reads (`relative`), so it is not a minimal-cost formula.
- **Not read:** nothing on the list.

## witness-29078
- **What the programs are:** `Peer0.obl`, `Peer1.obl`, 718 lines each, one circuit on two graphs. Peer0 is byte-identical to Reborn0 and step0, Peer1 to Reborn1 and step1.
- **What is declared:** 90 cases (ordered pairs a, b of 10 vertices); 45 edge columns, the graph relabelled so that a is 0 and b is 1. A text comparison matches all entries to graphs g0 and g1 typed in `Relay.lean`.
- **What is built:** degree counters, a leaf test, a lower-degree comparator, an exactly-one counter; then `enabled` and the toggles `flip2` to `flip9`. Only `other` and `change`; 262 `change`.
- **What is judged:** nothing. No `prove`, `refute`, `covers` or `force`. [012-014]
- **In Lean:** none on this list.
- **What result this carries:** `Read.md`, "Same law throughout": "A sends to B if adjacent, B touches a degree-one vertex, and exactly one common neighbor has smaller degree than A. The sender toggles B's contacts to all its other neighbors." The circuit states the same law for every ordered pair. It states less than the report: not that exactly one pair is enabled, not the successor graph, not the return. `Relay.lean` (not on the list) states those steps.
- **Not read:** the other Peer, Reborn and step files (compared by checksum only).
