# Beal: prime result, formal status and exact-grid precision

The source-native review confirms that G00146 itself includes a rapid jump, not merely a 2s sampling gap. Native n00050 (1.6667s), n00053, n00056 and n00059 retain the following exact details; the boxed sharpness line still has a literal right-clipped ending and the collapsed tool payload remains unavailable.

The displayed sixth row reports 26,403 and 26,396.8, immediately corrected by the exact text:
\[
\frac{2{,}772{,}300-2{,}771{,}580}{105}=\frac{48}{7}.
\]
The exact sixth averages are 2,772,300/105 and 2,771,580/105, respectively, approximately 26,402.8571 and 26,396. The historical answer explicitly says these exact values supersede the rounded sixth row. The second rounded number is not a trusted value.

The exact displayed precision corollary is
\[
|M_j(A)-M_j(B)|\ge \frac{j!}{pmD^j},\qquad
\epsilon_j<\frac{j!}{2pmD^j}.
\]
The written proof replaces ordinary powers with falling factorials; lower terms cancel by assumed agreement, and each integer falling factorial of degree j is divisible by j!. Both five- and seven-entry examples attain equality at D=1. Without denominator or scale restriction the historical answer explicitly states arbitrarily small differences remain possible. This corollary is labeled a written proof rather than Lean-checked.

The 10:47 AM footer then reports successful Lean check with warnings treated as errors, standard propext, Classical.choice and Quot.sound for general theorems, and only propext for Boundary.sharp5 and Boundary.sharp7. It says no unfinished proof placeholders remain. Exact footer caveat: "The external novelty audit remains open. The physical interpretation also remains open. The mathematical recovery result itself is established."

Subsequent visible progress: "I’ll turn the decoder-existence proof into an algorithm that takes only the observed moments. The key test is whether it can recover the length without seeing either underlying list or searching over possible lists." The UI displays "Explored 1 search · Ran 5 commands" collapsed. The following visible progress reports a formula for the largest common power of p dividing every entry using only the power sums, to normalize before decoding and handle rational denominators and large common factors. This is a progress report, not final proof that the algorithm succeeded.

G00158: the later formalized report independently displays prime length 5, largest alternative length 9, 4 required power averages (S08 00049–00051 at 9.6–10s). It numerically corroborates earlier panned comparison table row (other cells 9, 9, 4). The earlier table's left header is only “rime” in original n00583 and first cell remains offscreen; the later table has a different header ("Prime length") and cannot be used as the verbatim earlier header. Keep G00158 open.

G00245: native n04308–4311 exposes a small sideways bounce of the table. The rightmost column remains clipped ("Irreversible op…", "Transient state…", "Available throu… / points of powe…"). No new full wording established.
