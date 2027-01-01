# Exact history fibre and causal comparison price
2027-01-01 UTC. Supplement to the [nine-role joint gate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8dfdc649bb62e8e2a3e82062dee3bf76f96f97f0/new/joint-acquisition-frontier/NINE-ROLE-JOINT-GATE-20270101.md). The six existing assignments remain unchanged; this is a shared acceptance refinement. No new prompt needed.

## Receipt granularity
Fix the installed five mutually hitting axes H, sum H=0. Label the two initially hit actors A,C; label the initially silent actors B,D,E. E is the attempted and refused actor after four accepted hits. Observe only the exact final bank, counts 2,2,2,2,0 and the refusal position. If the first four successes were **distinct**, legality forces:
- calls 1,3: A,C in either order;
- calls 2,4: B,D in either order;
- calls 5,7: B,D in either order;
- calls 6,8: A,C in either order.

Indeed each increment toggles the other four hit bits, while its own bit stays unchanged. After the first four distinct hits, each of those four actors has seen three toggles and the starting hit bits reverse. The refused E sees four toggles. There are therefore four independent binary choices, exactly 16 legal closed trajectories. Swapping either matching pair changes the permutation sign by one transposition; sign relative to grouped squares is one affine Boolean parity of these four choices. Eight trajectories have each sign. The two preselected control trajectories are not the full fibre. Sign known leaves eight histories, three bits worst case; full history needs four bits. Merely knowing four successful hits before refusal, with no distinctness receipt, gives exactly 44 legal trajectories: 28 positive, 16 negative. Full history then needs six fixed-length bits. In the uniform *counting* law on these 44, guessing positive wins 7/11. Neither uniform law nor any actual event scheduler follows from the counts.

## Sharp fixed-bank observation theorem
Write d1=A+C, d2=B+D over F2. At accepted cut 2 the grade is x+A+B + u*d1+v*d2 for u,v in F2; cut 4 merges to x+A+B+C+D. At cut 6, with the order reversed by legality, the grade is that merged grade + B+A + u'*d1+v'*d2. The two halves are independent; the full sign is affine parity u+v+u'+v'. At the odd intermediate cuts only one of the two choices in the corresponding half can affect the grade; at cuts 0,4,8 the grade is fixed.

A binary read of the unchanged resident r has row (B(r,d1),B(r,d2)). A resident of row (1,1) gives the local parity on each of cuts 2 and 6, so two reads suffice for the sign predicted by faithful signed execution. Conversely no single grade cut, even with full grade revelation, can determine sign: its other half remains free. Without an unchanged row-(1,1) resident, every available nonconstant scalar comparison at every cut reveals at most one of that half's two choices; at least two reads per half are necessary even for an adaptive scalar-query strategy. Four suffice: use A and B at cuts 2 and 6, whose rows are (1,0) and (0,1). The same four reads recover the *whole* 16-way history, optimal by cardinality. This lower bound concerns only ordinary comparisons to fixed residents of the moving, faithfully executed target, not an unrestricted source or chronology feed.

In all ten shortest true-axis layouts (five E and five U), slot 4 contains 16 and has row (1,1). XOR the two reads to get sign (zero positive, one negative; the replay verifies the convention). Slot 1 in E has grade 2 and slot 2 in U has grade 11, both row (0,1); adding those reads gives all four choices.

| Across 270 exact installed banks | E | U | Total |
|---|---:|---:|---:|
| Original joint-gate selected target and refused axis: two-read sign possible without additional writes | 79 | 69 | 148 |
| Allow choosing any existing two-hit target and any silent refused axis: two-read sign possible without additional writes | 86 | 84 | 170 |
| Also allow one positive preparatory turn on a four-hit target, plus inverse | 132 | 135 | 267 |

Fixed selected layouts: 122 lack the resident parity row; four comparisons are necessary and sufficient without further mutations. The choice of fixture cannot be silently changed if the refused actor or target address is externally prescribed. The three E seeds 191,248,255 remain without a parity resident even allowing the listed one-turn target preps and any silent refusal. This is not an optimization over all alternative shortest installations.

A further conditional two-read implementation works for any layout if it is legal to temporarily change actor B by A: B→A+B, compare target with that grade, reverse the turn. Its row is (1,1). Each cut costs two extra successful grade writes in addition to one comparison, two cuts cost four writes; preserves the grade roster afterwards, but signed restoration, actual source, timing, and authority remain unpaid. This option is a grade-level read/write tradeoff, **not** a physical sign measurement.

## Composition and the information/entropy boundary
Repeat the same distinct-prefix gate m times with the same faithfully restored grade bank and exact block receipts. Under the independent-choice legal language the fibre is 16^m, exactly 4m bits to recover a complete ordered history. Formal cumulative sign is parity of the m signs (cross-block pair counts are even), so 8·16^(m−1) tracks share each cumulative sign. Two grade read cuts per block are necessary to predict that cumulative sign from in-block grades even though only one output bit is retained; the free local parity choices cannot be recovered after the merger. With fixed resident parity row, 2m comparison reads and a one-bit accumulator suffice, conditional on the declared cuts and faithful execution. Without it, 4m fixed-resident reads suffice and are necessary. A full chronology recording is more expensive than its parity. A comparison can thus be cheap as information stored yet expensive as information acquired. Counts are not an experienced measure. Probability-based entropy requires a declared law; the four-bit worst-case count does not assert that law.

## Required negative control
A hidden phase insertion may preserve every grade, every hit/refusal, all four predicted history bits and all terminal grades while reversing a physical literal sign. An equally graded substituted source is a separate indistinguishability challenge. Reject any claim that the two-read predictor is already a physical scalar-phase observation. A native implementation must distinguish prediction, actual signed read, acquisition cost, and authenticated identity. The six assigned sessions should incorporate this as a common source, not repeat the two-route test as if it were the whole language. 
- Entropy and Check What to Pursue Next: the 16/44 disclosure distinction and four-bit/one-bit distinction, with distinct acquisition and retention costs.
- Blueprint and Origin: actual mutable live cuts and two-versus-four comparison schedule, conditional extra writes; no new grade role.
- Pusey and Review attached file: compare faithful predicted sign against an independently source-bound literal phase read, including inserted-phase and equal-grade substitution controls.

## Replay
`node history-fibre-replay-20270101.js > history-fibre-results.json` in the joint-acquisition directory. Inputs are pinned blobs cd68143fade48641b21f70c88971bda8cf44409e and b93f3f2b44260a8cf87081ff6030832eeca9d167; 270 selected final layouts and ten special layouts, exhaustive grade histories and alternate read rows. Exact integer replay in V8; no fresh Lean or native physical execution. The result is a finite combinatorial theorem and explicit conditional observation protocol, not an assertion of external novelty or physical realization.
