# Report: N-notes-004 (AI progress notes, December 2026 Codex sessions)

Claim ids below are the last three digits of N-notes-004-NNN.

## What this pack is
About 1,500 short progress notes, all written by the AI (speaker: ai). Each is marked [message key | C | time]. Dates run from 2026-12-11 to 2026-12-18.
- Two files are Pass62 session files (circuit lower-bound work on targets called S4 and HC4).
- The rest sit in the observatory folder, which is marked NOT AUTHORITATIVE and is background only: GrandRead history 22, 25, 27 and Grand150 src 24, 25, 26, 27, 28, 30, 32.
- The claims file holds 60 claims.

## What the notes say the algorithm is
- The Obelisk algorithm is described as a check of whether the information you kept determines the answer you want (024). The recovery tool minimizes the extra measurements needed to resolve conflicting answers (026).
- The invariant counts the distinctions that must survive the allowed continuations (031). A collision is two cases that look alike but need different answers. A repair is the smallest extra probe or bit that separates them (027, 036).
- Notation: X is exchange, Z is conditional sign, XZ the real quarter-turn, Y=iXZ the Hermitian operator (028). One sign bit read after left and right composition separates all 16 signed operators. Keeping both masks loses the phase (029).
- SAT link: each 3-SAT clause becomes six ternary exchange tests (030). An equal-weight SAT/UNSAT pair connects through one bit of conditional entropy (032).
- Otherness thread (Dec 11-17, observatory): a pair has two cases, same and different. The fourfold appears only when asking which cases a yes-or-no rule accepts (050). The core of the "needs memory" argument is a failed congruence square (053). A clock-free three-input test forces extra memory (052). XZ=-ZX needs extra assumptions (051). Rules for a positive comparison reduce to complementation, overlap or parity (054).

## What it adds or changes
- The Pass62 sessions (Dec 17-18) build many exclusions for gate counts: HC4 cannot use eight gates (009). Nine gates stay open (010). The best verified circuit is 15 ANDs (see 009, 010). S4 has minimum contraction rank 12 (015). Fourth moments rule out every 16+16 translated product in the two-stage model (018). The 31+1 exception needs algebraic degree 28 (019).
- The notes keep stating which parts are Lean-checked, which are natively replayed, and which are enumerations outside Lean (006, 055, 056, 057).
- Rank-six quadratic-boundary work (Dec 17-18, observatory src 28) reaches Lean-verified minima step by step (28, then 32, 58 and later), and ends with a Coverage22 gap flagged open (055-057).
- The Dec 13 note on the Mac package says it ran 184 replay jobs: 146 completed, 38 failed (see 025). Two archived memory certificates fail their original checks (025).

## Routes the notes say do not work
- Adding balanced-cut ranks (011), counting sections (012), signed cut score (003), rank as circuit size (038), summing split ranks (039), rank-kernel tradeoff under free XOR (017), the syndrome/coset law for S4 (016).
- A single AND of two parities defeats three proposed charges (002). Three functions with 64 future classes each cost 4, 3 and 5 ANDs (004).
- The width-limited-solver attack works, but not for every polynomial solver (013, 014).
- A direct sign reader solves Petersen inputs with zero ANDs, so bounds must handle direct sign access (037).
- The circuit-collision theorem assumed finite panels list every question, which the source class does not allow (035).

## Retractions and corrections (the strongest signal here)
- 10,364 planes retracted, corrected to 972 (021).
- General rank-six argument withdrawn (022). The 282 rank ceiling withdrawn (043).
- Claim that all 201,376 coordinate spaces were excluded withdrawn (023).
- Earlier description of both collision functions as homogeneous was premature (007). The top four layers plus mod-16 Walsh are not a complete record (020).
- L123 used mask 29 in code but 77 in prose (048). Catalog error: two code symbols, not three (045).
- A first synthesis used topic labels and buried work (046). A ledger that reproduces its own summaries does not show the mathematics is preserved (047).
- Four-tag detector conclusion depended on a counting law (060). Graph snapshots lose repeat history (059).

## Contradictions and open points
- Many results are called "Lean checked" while the same note says the enumeration feeding them is outside Lean (055-057).
- The archived last reply differs from the direct-join result seen in one session. The notes keep both and do not settle it.
- Hash and replay claims come from the AI only. None were rechecked here.

## What I did not read or settle
I read every line of the pack, in order. I skipped as routine (not made into claims) notes such as "I'll check the latest thread", "I'll keep this read-only", "packaging and sealing the manifest" and similar. I did not check any claim against Lean or the files cited. The dates are note times, not proof dates. Some observatory notes repeat Pass62 results from other threads, so counts may be duplicated.
