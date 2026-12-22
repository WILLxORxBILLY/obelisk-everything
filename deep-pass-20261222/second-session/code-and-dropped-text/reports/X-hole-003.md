# X-hole-003 report

## What this pack is
Four long AI final answers from two saved sessions in the observatory folder (background, not authoritative). `history/145` has two, `history/147` has two. There are no user messages. Dates are inferred from the names of the notes the answers cite: about 2026-11-14 for three, 2026-11-16 for the boundary-memory answer. All of it is from before Thanksgiving, so take it with a huge grain of salt.

## What it says the algorithm is
It does not state an Obelisk algorithm. There are no steps, loop, start conditions or finish test. What it has:
- A broad summary: geometry, boundary exchange, hidden structure and collective prediction (038).
- A proposed test: hold what is observed fixed, change the hidden inside, and measure how the future changes (042). It had not been run (043).
- Measurement rules, as the AI reports them from a "v2 canon" at commit 8ffde112 (012). G depends only on the current configuration (013). Change in G over time is only a candidate reading (014). L2 is still open (015). A combined temporal value is never plain V (016). Cases with missing pieces get no number (019, 020).

## What it adds or corrects
- Nov 14: the state can return to the same configuration while keeping a hidden "trace". A later probe can expose it (001, 002, 004). The claimed law is: response equals trace curvature times how sensitive the gap is to trace (006). It needs a transport law the framework does not give (005, 009).
- Nov 16 corrects this. The Nov 14 answer said a closed loop must read V=0 (003). The later answer says only the temporal comparisons D_G and R_G are zero. Instantaneous organization and general V need not be (011, 017).
- Nov 16 sharpens the result. A hidden difference is detectable exactly when some written difference escapes the part that the fixed release cannot see (010, 021 to 025). This holds only in a linear two-field class with added assumptions.
- A worked example uses a hysteresis switch (026 to 029). The AI says it shows possibility only (028). It drops the need for two independent controls (030).
- A no-go: if transitions and readings depend only on configuration, hidden history never shows (031, 032).
- The cone and 45 degrees are not needed for this theorem (033, 034). The swap is only a meridional isometry (035).
- The fold: the AI records that Billy claimed geometric cleanliness. Information preservation and a quantum reading were extra demands (039). This is second-hand.

The latest statement in the pack on memory is the Nov 16 one. It replaces the Nov 14 measurement reading.

## Contradictions and cautions
- 003 against 017, described above.
- A notation trap (my observation). On Nov 14, D means gap contraction. In the canon text, D_G means later G minus earlier G, which has the opposite sign.
- My own reading of the Nov 16 theorem and hysteresis example found no error. I did not formally recheck them, and ran no code. The AI says it checked the Nov 14 loop example exactly. I have not seen that check.

## Not read, or not settled
- I read the whole pack. I did not open the rest of either session, beyond the first lines of each file to check the format.
- The notes and report the answers link to are not in the pack. A filename search shows copies of some elsewhere in the collection (trace holonomy, familiarization, testing blueprint, boundary memory v2). I did not read them.
- The canon files and commit 8ffde112 were not checked.
- "Investigations VII to XI", Shadow and the fold are only named or summarized here (038 to 041).
- Dataset details in the testing plan were not checked.

Claim numbers above are the last three digits of ids `X-hole-003-NNN`.
