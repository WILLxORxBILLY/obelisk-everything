# Proposed loneness rule: a bound on the shift, not a fixed angle (tracker #56)

```text
revised: after starscream's review (review.md, 6472d69): step 2 rewritten for F2; marked [F2], [F4]
status: PROPOSED by ratchet for quintus-prime to take into the next real-motion scope revision; nothing adopted
basis:  RESULTS.md in this folder (declared synthetic law only, W-030); W-035 (Will: "ok"), recorded scope
        "the first real-motion test watches lone cells only"; the bar is W-032 ("positions known to a hundredth
        of the cone's height; three hundredths only with five looks in a row")
```

**Why not an angle.** Within the declared law, there is no fixed angle on the reader's grid short of the two cells' "wedges" separating that keeps a neighbour's shift below 0.003 everywhere. The shift itself depends on four things:
- both cells' heights and departures;
- the drawing, by more than a factor of 10 between the sector and the tent at the same point;
- the window's length;
- the declared departure conversion.

So the rule bounds the predicted shift, and the angle enters only through it.

## The rule (proposed)

For a cell C and one window w (between two consecutive dated looks of C), C **counts as lone for w** if **both** of the following hold:

1. **No contact (exact, cheap).** For every other cell present at w's start, C's azimuth and the other cell's differ by at least wedge(C) + wedge(other), where wedge = arccos((1 − h) / r). This is the package's `regions.components` test.
   - When it holds, the neighbour's effect is exactly zero under every drawing, over the whole window: wedges did not grow over a window in the reviewer's checks [F4]. Step 1 is sufficient for zero effect, not necessary.
   - **If it holds for all present cells, C is lone and step 2 is skipped.**
2. **Shift bound.** Otherwise, for every candidate drawing D ∈ {tent, sector, sweep}, every declared departure conversion, and every corner of the blur box in 2.3, the predicted shift Ŝ satisfies Ŝ_D(C, w) < f · b. Here:
   - b is the bar that applies to C: 0.01, or 0.03 with five looks in a row (W-032);
   - f is a declared fraction, **proposed f = 0.3**, giving 0.003 at the bar: the lower of the two levels this map measured. The value is a choice for quintus-prime and Will, not derived here.

   2.1 **Ŝ is always the full form. [F2]** Ŝ is the distance between C's end over w with all present cells and C's end alone, from `obelisk.flow.run`, under the same setting as the decision's own runs. All present cells are run at once, never as a sum over pairs.
   - **A covered neighbour counts as present and is run in full.** A neighbour inside C's own region changes C's starting pull by exactly zero, but it is not harmless over a window. As C moves its region shrinks, the neighbour can come out of it, and then it pulls C. The reviewer found shifts up to 0.057 from such neighbours, more than five times the bar (`review.md` F1).

   2.2 **The one-gradient screen is only a pre-filter, never a pass. [F2]** The screen is P = τ_w · |g_C(all present) − g_C(C alone)|, from one `obelisk.flow.gradient` call. It may be used to order the full runs, so that the cells most likely to fail are run first. It must not let a cell through.
   - On the neighbour map it was above the full shift in every run made, but those runs were chosen by large screen value.
   - Where they were not, it undershoots. A covered neighbour gives a screen of 0 against a full shift of up to 0.057. With neither cell covered it undershoots by up to 1.5 times under the tent and 6.3 times under the sweep at 15–30 degrees, and by 1.4 times for a neighbour directly below.
   - One tent point had a screen value of 0.0024, below f·b, and a full shift of 0.0036, above it.
   - So "the screen is an upper bound" cannot be relied on.

   2.3 **Blur.** Evaluate Ŝ at C's and every neighbour's placed position, and again with the azimuth gap reduced by its upper uncertainty and with heights and departures moved by their σ_look upper bounds toward larger shift. Take the largest.

   2.4 **Window length.** On real data the clock's rate is not known (SCOPE §3.2). Use the **largest** rate in the declared range, because Ŝ grows with τ_w.
3. **The rule must not pick a drawing.** A window passes only if it passes under all three drawings and every declared conversion. A cell that passes under one drawing and fails under another is "not lone" for w. The neighbour map shows the drawings' shifts differ by up to 0.02 at 90 degrees, so a drawing-wise rule would select cells by drawing.
4. **Report.** Every window set aside goes into NO RESULT (not lone), with Ŝ per drawing and the neighbour that caused it. Keep the existing W-035 consequence: "If too few lone cells remain, there is no result."

## Data a reader must supply to evaluate it

| item | per | needed for | status today |
|---|---|---|---|
| height (cone units) | every look of every cell present | wedges, Ŝ | reader gives 0–9, mapped h = s/10 (declared) |
| departure (cone units) | every look of every cell present | wedges, Ŝ | reader gives 0–4; **no conversion declared** (SCOPE §2.2). The rule runs under each declared alternative |
| **azimuth (an angle)** | every look of every cell present | step 1's gap; Ŝ | **not available.** The direction items are "not in cone units at all" (SCOPE §2.2). A declared conversion from the direction items to an angle is required before the rule can be evaluated |
| dates | every look | which cells are present at w's start; τ_w | rule chosen under SCOPE §7, question 3 |
| σ_look upper bounds (height, departure, azimuth) | per cell | 2.3 | from the blur study (#58); azimuth blur not yet planned |
| clock rate range | declared once | τ_w (2.4) | not known on real data (SCOPE §3.2) |
| **which cells count as "present"** | declared once | steps 1–2 | **undeclared.** All five subjects share one A space (audit item 2), so every writer's stand on every subject may count. Candidates for the protocol: (a) every (writer, subject) stand with a look dated before w's end; (b) only stands on C's subject; (c) (a), with a stand's place carried from its last look. Each needs the others' looks placed, not only C's |

## Open, for quintus-prime and the head (not for software to choose)

- The value of f.
- The azimuth conversion.
- What counts as "present".
- [F2] The cost of step 2, now always in full. Each window needs one `flow.run` with all present cells per drawing, per declared conversion and per blur corner. On this map that was 1–60 s each, so the cheapest protocol may be the next item.
- Whether a step-1 failure with no step-2 computation is "not lone" by default. This would be the cheapest protocol, and on the reader's grid it sets aside almost every pair within about 90 degrees.
