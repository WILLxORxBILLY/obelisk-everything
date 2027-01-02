# Review: what other fields know about the three open choices at the surface

Agent-written 2026-11-11 by `starscream` (independent reviewer; not the owner of any file reviewed). tracker: pending (no issue exists; the lead files it). Nothing here is adopted, approved or ruled; only Will adopts.

## Version reviewed

The run folder is uncommitted by the worker's standing rule, so the version reviewed is pinned by SHA-256. All nine hashes were recomputed on disk in `records/runs/20261111-surface-questions/` and match the brief given to me:

```
027c15e40742e3f3868c68bf8703b55ec7f0a2fbf0f667058d4282b2f8d9e62c  FINDINGS.md
a2c7c20e92fc961c13479307530e0b00a5e800015f63f03ab19840d0d495f6ee  brief.md
7b2edac10fcb11b1113bbbbbde61ebffaaa11ff3c46dec8bf718588cca517c13  interactions.md
7335c0c5cabfe9c8ea8eb683d3cba581aae05127b3525c6fd4b62cd66107ba35  coupled_example.py
a30c7c7e691c24985dd4d31a5c50c95afed713eade05d2c689000d811026242b  coupled_example.out
8a2650d10627dd7d97b938aad942ca8ca6595fcfe63aa509c7c6b7ad2a675f26  sweep-medium.md
a9f6d51354cbfaf12a7d7728eea0ecf73ab1b1c8327f8b68b6190706181ec8d1  sweep-memory.md
d115d3661d57fa739d9798c68b93310b598d7225565bd47c8bfc37b1a080e5c2  sweep-patch.md
27f058d2c0ebcef6f0e23f705d6ef8033b62fdc69abd874984cd1b54eff16bd0  sweep-prior-art.md
```

Records and Lean read at `49b1d6c8` (as FINDINGS states) and compared with the head of `claude/session-e13cf057-20261111`, `55398b41`. The Lean modules are identical at both; the conjecture prose is not (finding 6).

## Verdict

**Pass with changes (16 findings).** The worked example is correct: I re-derived it by hand and reran it, and its conclusion holds once its assumptions are stated. The sweeps are mostly carried faithfully. But two statements in the "In short" block misdescribe what the records already encode. Records already say that arrivals at a patch add and the patch answers in proportion, and the ledger already books a cast that misses as a loss. Neither is open in the encoding. One statement about the medium is reversed for half the parameter range. The single reading offered to tell the two lighting models apart has the wrong quantity in it. All of this can be fixed by rewording. None needs new research.

## Findings, most serious first

### 1. The records do not leave "do arrivals add / proportion or threshold" untouched; they assume one answer

- FINDINGS "In short" 5: "No proof in the eight records touches the question as put." Section 3: "So neither "do arrivals add" nor "does a patch answer only past a threshold" is touched by any of the eight records."
- Evidence: `SurfaceLoop.lean` (49b1d6c8), F4 docstring and `loopM_quad`: the round trip is `M_ρ = Ks diag(w ρ) Ksᵀ`, with `uᵀ M_ρ u = Σ_s w_s ρ_s (Σ_x Ks x s u_x)²`. What reaches patch `s` is the sum `Σ_x K x s u_x`, so arrivals add. The patch sends back the fixed share `ρ_s` of that sum, so it answers in proportion. C-044 assumptions: "the round trip ... is a non-negative linear map T". C-040's surface line is also linear in the share. The `Response` structure covers only how a place answers. The patch is linear by construction.
- Correction: "Every loop theorem in the records assumes both: arrivals at a patch add (the patch sees the sum of what the places send) and the patch sends back a fixed share of that sum. That is the encoding's choice, not a result. Nothing is proved about a patch whose answer is not proportional, or about arrivals that do not add. Each place's own response is also assumed to have no threshold (`Response.sub`)." Make the same change in "In short" 5.

### 2. A cast that misses is already booked as a loss in the proved ledger

- FINDINGS section 4 and "In short" 6 present four treatments as open ("Other fields treat it in four ways; each does something different to the ledger already proved").
- Evidence: `SurfaceBook.lean` (49b1d6c8), "Note after review": "`lostIn` and `lostOut` are defined as exactly what the medium does not deliver". So whatever is cast and does not arrive at a patch is a loss by definition, and that is the first treatment ("lost to an outside"). `sweep-patch.md` B says this: "my reading (Judgment) is that the shortfall between cast and delivered is already booked as a loss there." FINDINGS drops it. This matters because his words are that he does not "yet want to impose any rule" on it (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`), and the encoding imposes one by default.
- Also: the table's "more gain is needed to switch on" and "less gain is needed" are strict. C-044 item 7 gives only "no smaller" and "no larger", and item 8 (`strict_fails_across`) shows the strict form is false in general. `sweep-patch.md` B uses "no smaller" and "no larger".
- Correction: add to section 4 and "In short" 6: "The ledger as encoded (C-040, `SurfaceBook.lean`) already books anything cast that does not arrive as a loss (`lostIn`), so the first treatment is the encoding's default, not a choice he has made. The other three would need the encoding changed." In the table, replace "more gain is needed" with "the gain needed is no smaller", and "less gain is needed" with "the gain needed is no larger".

### 3. The worked example needs more stated than "only the record's own hardening law and its own loop"

- FINDINGS "In short" 3: "one is shown here by an exact example built only from the record's own hardening law and its own loop." Section 2: "Worked here exactly: one patch that hardens with loss (the record's own law), one place that answers what comes back (the record's own class of response)."
- What I checked: the three rests are right. For e ≠ 0, e = γρe/(1+ρe) gives ρe = γρ − 1, and κe(1−ρ) = λρ gives ρ = κe/(κe+λ). Together these give e² − (γ−1)e + λ/κ = 0. With γ=3, κ=1, λ=3/4 that is e = 1/2 or 3/2, with ρ = 2/5 or 2/3. The patch law is exactly `plainRate` (`InteriorStore.lean` line 141). The script reruns byte-identical to `coupled_example.out`. The middle state is a true divide: its Jacobian determinant is negative, so it is a saddle. The other two states are stable. Both facts hold for every ratio of the two speeds, because scaling one row of the Jacobian does not change its sign; I checked ratios 0.05, 1 and 20. So no fast-and-slow split is smuggled into the existence or type of the three states. Which start ends where does depend on the ratio, though. The start (ρ, e) = (0.5, 0.3) ends silent at ratio 0.05 or 1 and lit at ratio 20 (the script's value).
- What is not stated in FINDINGS (interactions.md section 1 states only the first item, and only in part):
  - (a) The outside supply to the place must equal what the patch takes in, (1−ρ)e, at every rest: 0 when silent, 0.3 at the divide, 0.5 when lit. So the supply has to rise with the state, on demand. The lit state is a steady channel: outside supply to the place, to the patch, to the store, then dissipated. Nothing is created at the surface, so C-040's ledger is respected. But the memory sits partly in a supply that follows the state.
  - (b) The light is identified with what the place sends (I = e). That means the medium delivers everything (no removal or smearing), there is one place and one patch, and everything sent back returns to the sender.
  - (c) C-044's loop is a fixed-point equation. The example adds its own rule for how e changes in time (de/dt = c(g(ρe) − e)).
  - (d) It is one response law.
- A refinement the example supports: what produces memory is that the *amount* taken in, (1−ρ)·e*(ρ), rises with the store over some range, because the light rises with the store. That is the same self-reinforcing condition as C-045 item 3, with the light taking the place of the share. "Memory does not need a softening patch" is fair only with that said.
- Correction to "In short" 3 and section 2: "built from the record's hardening law for the patch and its loop's class of response for one place, with three further choices: the light on the patch is what that one place sends, everything sent back returns to it, and the place is supplied from outside with exactly what the patch takes in (0.5 per unit time in the lit state, none when silent). What makes the memory is that the amount taken in rises with the store, because the light does." In interactions.md section 1, add (a) to (c) and the refinement. Also add that which start ends where depends on the ratio of the two speeds, while the three states do not.

### 4. The by-place limit in interactions section 2 is wrong: it can reverse, not just approximate; and "measured" in "In short" 2 is a model

- interactions.md section 2: "so the table is exact for the heading-by-heading count and approximate otherwise." FINDINGS section 1: "distance costs a far place something only if the surface answers past a threshold". "In short" 2: "This follows from a Lean theorem in the record, and a measured case of it was found."
- Adversarial case (my run of the exact `step` and `init` of `MediumWalk.lean` in rational arithmetic): a = 9/10, pD = pX = 1/2, threshold b = 1/4. Counted by place (both headings summed, which is what a patch receives), the work above threshold goes 0.5 at d = 1, then 0.65 at d = 2. That is a rise. The saturating response min(x, 1/4) goes 0.5, then 0.35, a fall. Both directions in the table reverse. `walk_convex_antitone` covers 0 ≤ a ≤ 1. On a grid with a ≤ 1/2 I found no reversal, but none is proved. The entropy bound `cell_work_rise_le_log_two` is for x·log x only, not for every convex cost.
- "Only if" overreaches. A response that is first steep and then saturating (an S-shape, which is the usual threshold in the sources) is neither convex nor concave, and nothing is proved for it.
- The mirror step itself is sound. `smoothing_never_raises` takes any φ convex on a convex set, and so does `walk_convex_antitone` with φ(0) = 0. Applying it to −ψ, for ψ concave with ψ(0) = 0, gives that the sum never falls. But that step is not in Lean (FINDINGS section 8 says so; "In short" 2 does not).
- "Measured case": `sweep-medium.md` D2 says "raised *modelled* annual gross photosynthesis" and "Lee et al. is a model calibrated on eddy-covariance data", read as abstract and section 1, with confounds from temperature and humidity.
- Corrections:
  - interactions section 2: replace "approximate otherwise" with "counted by place alone (what a patch receives) nothing general is proved; for a switching chance above 1/2 the direction can reverse (example: a = 9/10, equal split, threshold 1/4, d = 1 to 2); for a ≤ 1/2 no reversal was found in the cases tried."
  - FINDINGS section 1: "only if" becomes "if (for amounts counted by place and heading)", and add that responses that are first steep and then level are not covered.
  - "In short" 2: "For amounts counted by place and heading, whether spreading costs anything turns on the curvature of the receiver's response; this is one step (not in Lean) from a Lean theorem. One modelled case of the helping direction was read (forest photosynthesis, abstract and introduction)." Drop "not on the medium", which conflicts with interactions section 2's "Removal makes distance cost whatever the surface does".

### 5. The reading offered to separate the two lighting models has the wrong quantity in it

- "In short" 5: "whether a second arrival does more than twice what the first did". Section 3: "whether a second arrival does more than twice what one does". Section 6: "whether a second arrival does more than twice the first".
- Evidence: `sweep-patch.md` A2: Dodds and Watts compare P1 and P2, "the chances of infection after one and after two exposures": P1 ≥ P2/2 gives class I, P2/2 > P1 ≥ 1/T class II, and 1/T > P1 class III. The test is whether *two exposures together* do more than twice what *one* does (P2 > 2·P1). "A second arrival does more than twice the first" is P2 − P1 > 2·P1, which is a different threshold (P2 > 3·P1). The sweep also says "read in the HTML edition, model section and the analysis of the three classes", through a tool that summarises pages (sweep-patch preamble). FINDINGS says "read in full". It also merges class III into "if so". And it gives no warning that P1 and P2 are all-or-none chances in a mixed population.
- Correction: in all three places use "whether two arrivals together do more than twice what one does". Section 3: "read in its model section and the analysis of its three classes (through the summarising tool)".

### 6. Version drift: the sweeps read later versions of the records than FINDINGS cites, and that explains the C-044 disagreement

- FINDINGS section 5: "The sweep also flags C-044 item 5's prose as false if its λ is read as an upper bound. In the record's text λ is "the largest value of T", and read that way the sentence is right ... This session does not carry the flag forward."
- Evidence: at `49b1d6c8` (18:01) C-044 reads "Let λ be the largest value of T". The owner is right about that text. If "largest value" means the leading characteristic value, item 4 and item 5 are both true mathematically. Lean proves them with an upper bound (`no_switch`) and a lower bound (`switch_on`), which meet in `switch_on_iff` and `switch_on_iff_symm` when the vectors are supplied. But at `fffaf67c` (18:19, before the sweeps were saved at 18:32 to 18:38) the preamble reads "λ below is a bound on T: either a number with w·T ≤ λ·w for some strictly positive weighting w ..." and item 5 still reads "If γλ > 1 a non-zero state exists". That is exactly the version `sweep-prior-art.md` section 13 quotes, and under it the flag is right (T = 0, λ = 1, γ = 2). `55dda469` (18:21) then rewrote item 5 with a separate lower bound μ. So the sweep was right about the text it read, the owner was right about 49b1d6c8, and the issue is moot at head.
- More broadly: by the time FINDINGS was written (18:40), the branch was at `55398b41`. That head already includes changes this run prompted: C-042's limits note "(Raised by the nested research session's sweep on the medium ...)" and C-044's "The threshold in items 4 and 5 belongs to the whole loop". It also narrows C-041 item 5 to places at or below the height of A, which interactions.md section 6 restates without that narrowing. `sweep-prior-art.md` line 5 says it read "at the brief's commit", but its quoted preamble does not exist at that commit.
- There is also an ambiguity the owner's defence relies on. Read as "the largest entry of T", item 5 is false: T = [[0,1],[0,0]] with γ = 2 has only the zero state.
- Correction: replace the section 5 bullet with "The sweep read the 18:19 version (`fffaf67c`), whose preamble defines λ as an upper bound; under that text item 5 was false as written, and it was corrected at `55dda469`. At `49b1d6c8`, 'largest value' read as the leading characteristic value makes it true (not as the largest entry)." Add a line in the header naming which commit each sweep read, or saying it is unknown, and note that the records moved to `55398b41` during the run.

### 7. interactions section 3 contradicts section 1: a silent loop does not harden its own surface

- interactions.md section 3: "A loop that is silent on a fresh surface can switch on later with no change in the places."
- Evidence: in the record's coupling the light on a patch is what the places send. A silent loop sends nothing, so I = 0, and `plainRate` with I = 0 drives ρ to 0. In the worked example the silent state is stable, as shown above. The surface hardens only if something else lights it: other places, or a drive (C-044 item 6). "Falls" is also strict, and it needs item 8's condition (`top_strict`: the leading pattern reaches a patch whose share rose).
- Correction: "A loop that is silent on a fresh surface can switch on later with no change in its own places if the patch is lit meanwhile by something else (other places or a drive) and the leading pattern reaches that patch; lit only by the silent loop, it stays silent."

### 8. Section 6's memory row cannot separate the routes FINDINGS itself found

- FINDINGS section 6: "The surface's memory | hardening with loss; softening; no loss | the level a patch settles to under the same arrivals from different starts".
- Evidence: in the coupled route (section 2's headline) the arrivals are part of the state. Hold the arrivals fixed and the patch shows one level, which would class the coupled route as "hardening with loss, no memory". Let them float and it shows two levels. The row lists neither the coupled route nor the two-store route.
- Correction: add "coupled with places that answer what comes back" to the alternatives. Add the reading "the levels reached, from different starts of both patch and places, under the same outside supply to the places, compared with the level under arrivals held fixed".

### 9. Section 8's account of conduct and downloads undercounts what the sweeps record

- FINDINGS section 8: "possible breaches of a crawl delay on two sites"; "at least nine" PDFs; "Refusals, none retried by another route"; "The brief said no downloads".
- Evidence from the sweeps' own sections:
  - Crawl-delay risks: arXiv (all four sweeps), PMC 1 s (sweep-patch, "two PMC article requests went out in one parallel batch"), chem.libretexts.org 5 s (sweep-memory F item 3: "fetched twice before its robots file was read"), and the ar5iv hosts. Bot checks fired on PMC in two sweeps (sweep-memory: "reCAPTCHA on the last request"; sweep-patch: "browser-verification page on my third request"), straight after possible rate breaches.
  - PDFs cached by the fetch tool: medium 5, memory 8, patch 4, prior-art at least 6 plus the Willems scans. That is about 20 or more, with a little overlap, not "at least nine".
  - Possible retry by another route: sweep-patch says Polsky et al. were read from "the abstract only, as reproduced by the ESTHER database page ... (PubMed refused, see C)". That reads as the same abstract taken from a second host after the first refused, against `.claude/agents/skyfire.md` ("never retry a refused fetch by another route").
  - The brief's rule is "No downloads of corpora" (brief line 43), not "no downloads".
- Correction: list the four hosts, the two bot checks, "about twenty single-paper PDFs", and the Polsky case as a possible retry, and quote the brief's rule exactly.

### 10. "C-044 can be stated without the symmetry assumption": already in Lean, with named extra hypotheses

- FINDINGS section 9: "C-044 can be stated without the symmetry assumption (section 5)." Section 5: "The known result gives it for any connected round trip with no negative entries."
- Evidence: `SurfaceLoop.lean` `switch_on_iff` (line 482) already proves the "exactly when" form with no symmetry. Its hypotheses are a strictly positive left vector w with w·T ≤ λ·w and a non-negative, non-zero right vector v with T·v ≥ λ·v, for the same λ. For an irreducible T, Perron–Frobenius supplies both, but that theorem is not proved in the module (its header: "the existence of the Perron vector itself ... is a hypothesis"). The record's own round trip, `loopM` = K·diag(wρ)·Kᵀ, is symmetric by construction (`loopM_symm`). So "what a place casts differs from what it gets back" needs a different round-trip encoding before the point applies.
- Also, section 5's "With every coupling non-negative, the first pattern to switch on is steady, not rotating" is unconditional. The sweep's own two-place example (sweep-prior-art section 13) cycles for ever under synchronous discrete updates. For a periodic T the linearisation has other characteristic values of the same size, which are complex when the period is 3 or more.
- Correction: section 9 becomes "C-044's 'exactly when' already holds in Lean without symmetry in the two-vector form (`switch_on_iff`), given a positive left vector and a non-negative right vector for the same λ; for irreducible T these come from Perron–Frobenius, which is not proved there; the record's own round trip is symmetric by construction." In section 5, add "(in continuous time, or for a primitive round trip)" to the "steady, not rotating" sentence.

### 11. "At least four other routes to memory" conflates slow forgetting with history and drops a caveat about pinning

- "In short" 3 and section 2: "at least four other routes to memory were found ... many slow timescales (forgetting as a slow power law with a single resting state ...); elements that are pinned until pushed past a threshold."
- Evidence: `sweep-memory.md` C, table row C5: rate-independent bistable elements: "each element is a softening (positive-feedback) unit in the record's sense, so this route *needs* softening inside the element". Rows C3 and C4 give slow forgetting with a unique rest, not a second rest. The sweep's judgment: "counterexamples to the *informal* reading, not to the theorem". Of the routes, C1 (no loss) and C2 (many stores) fall outside the record's hypotheses. Only the worked example stays inside the record's own system.
- Correction: "Other systems keep a history in ways outside the theorem's hypotheses: with no loss and a threshold; through coupled stores; and, as slow forgetting with a single resting state, through many timescales. Pinned elements keep history, but each is itself self-reinforcing. Inside the records' own system, the only route shown is the worked example."

### 12. Several sources are stated more firmly than the sweeps read them

- Section 2: "oxygen on copper (molecular beam, read in full). This is the record's simplest hardening law measured directly". `sweep-memory.md` A1 has "[FULL via PMC page]" and "Breaks: Desorption is not measured ... the record's 'with any loss' condition is not shown ... The share sent back also depends on incident energy and angle". Only the sticking-against-coverage half is measured. Correction: "sticking falls linearly with coverage, the same form as the record's hardening term; loss was not measured, and the share also depends on the arrival's energy and angle."
- "In short" 1: "measure loss and spreading separately in one system, with paired instruments." Seismology is a model fit to time windows (only the first 100,000 characters were read). Tracers use moments of one curve. Ocean optics obtains scattering as c − a, with instrument differences "of tens of percent". Tissue optics needs a diffusion model with 20 to 25% residual error. Correction: "estimate them separately, by paired instruments in optics and solar radiation, by model fits elsewhere."
- Section 2, Wikipedia row: add the sweep's "the store never leaks", which puts it outside C-045's "hardening with loss", and "survived revisions are also a count of arrivals".
- "In short" 4 and section 2: "no published study controls everything" becomes "none of the studies read controls everything". "Disagree on direction" should say they measure different things (removal of stored words, a recent window, a yearly flow).

### 13. interactions section 6: item 1 does not need loss for one resting level

- interactions.md section 6: "C-045 items 1 and 2 need a positive loss rate to give one resting level; with no loss the store only grows and the whole past counts."
- Evidence: `plain_rest_iff` and `plain_globally_stable` need only κI + λ > 0. With λ = 0 and κI > 0 the plain law has the single rest ρ = 1, reached from every start, so the past is erased and every patch ends fully hard. Only item 2 (`storeRest_unique`, which has `hl : 0 < lam`) needs λ > 0. `sweep-memory.md` G2 says the same ("ρ → 1 under any steady I > 0").
- Correction: "Item 2 needs a positive loss rate. Under item 1's law with no loss every lit patch ends fully hard whatever its past; under item 2's law with no loss the store can grow without limit."

### 14. "Most of the eight records restate laws already known" overstates what was checked

- "In short" 7 and the section 5 table.
- Evidence: `sweep-prior-art.md`, "What I searched": "C-045 item 4, C-041 items 1, 4, 5, 7, C-044 items 1–2, C-046 items 1–3, C-047 item 1: no identification attempted". C-040 item 5 was "not found stated". C-047 item 3 and the reciprocal patch (Kirchhoff) are RELATED, and C-047 item 4 is NOT FOUND. For the matrix form of the cone, the sweep notes that "the record's cone is truncated ... a bounded slice of the PSD cone".
- Correction: "Of the record items checked, most are known laws under other names; several items were not checked." In section 5, add "the record's cone is a bounded slice of that matrix cone".

### 15. Quotations: all exact; one context and two labels to fix

- Checked character for character, by script against the files at `claude/session-e13cf057-20261111`:
  - the surface sentence (CURRENT-POSITION "The surface — open conjecture", and ledger `dec-20261111-d4e1903d-l1133`);
  - the cast sentence (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`);
  - W-092 "No cylinder. No need for it", W-083 "nothing in the theory requires human domain" and W-090 "a fixed place";
  - "definitely cell memory." (ledger `dec-20261108-09-gemini-thread-his-statements`, turn 8).
- Context: interactions section 6 says "answering where new facts are contained". In the filed transcript (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`) the question it directly answers is the tool's "do you picture it **overwriting** the old content in that cell, or **accumulating/layering** content inside the cell like memory?", which followed his own question "where actually are new facts contained?". Say that. It also bears on the second half of question 2 (lasting or leaking).
- W-095's own words are "yes add it". The sentence is cited as "(W-095)" in interactions sections 5 and 6. Cite the sentence's ledger row as well.
- Labels: the quotation "Tell me where I said “objects” ..." (interactions section 5, from a Downloads file) and "few more things worth putting in front of you:" (section 6) carry no label saying they are not in the ledger and could not be checked from the repository. FINDINGS section 9 covers only the session messages. Add "(not in the ledger; not checkable from the repository)" at each.

### 16. The example's response satisfies `Response` only after extension to negative values

- interactions.md section 1: "one place that answers what comes back (the record's own class of response)".
- Evidence: `Response` (SurfaceLoop.lean line 178) requires `Monotone g` and `BddAbove (range g)` on all of ℝ. γb/(1+b) has a pole at b = −1 (and in Lean x/0 = 0), so it fails both on ℝ. On b ≥ 0 every clause holds: zero at zero, rising, bounded by γ, g(y)/y = γ/(1+y) strictly falling, and the limit at 0⁺ is γ. Extended as g(max b 0), it is a `Response`.
- Correction: add "(extended by its value at zero for negative b, as `hypHard` is in `InteriorStore.lean`)".

## The limits in brief.md

No breach found. Nothing is read as activation or given a measure. None of the held items is given a meaning. No law of change is put to him or recommended. Section 6 states readings without a pick, and I found no question to him in disguise. The 2 by 2 matrix paragraph uses depth below the top as a coordinate and states no pairing, angle or inner product between points. The sweep's mention of self-duality was rightly not carried. Two phrasings come close to treating another system as evidence: "the record's simplest hardening law measured directly" (finding 12) and "a measured case of it" (finding 4). Fix both as given there.

## What I checked

- All nine hashes; the brief's Limits section; every factual sentence in the FINDINGS "In short" block, the tables and section 6 against the named sweep passage; interactions.md sections 1 to 6.
- Lean, read at 49b1d6c8 (identical at head):
  - `InteriorStore.lean`: `plainRate`, `plain_rest_iff`, `plain_globally_stable`, `storeRate`, `storeRest_unique`, `second_rest_needs_softening`, `rest_unique_of_mild_softening`. The light `I` is a fixed real parameter in all of them, so the brief's question (a) is answered yes.
  - `SurfaceLoop.lean`: `Response`, `no_switch`, `switch_on`, `switch_on_iff`, `switch_on_iff_symm`, `loopM_quad`, `top_mono`, `top_strict`, `strict_fails_across`. The brief's question (b) is answered yes for places; finding 1 covers patches.
  - `MediumWalk.lean`: `step`, `init`, `smoothing_never_raises`, `walk_convex_antitone`, `walk_barrier_work_antitone`, `cell_work_rise_le_log_two`. The brief's question (c): the mirror is sound, but the stated limit is wrong (finding 4).
  - `SurfaceBook.lean` note on `lostIn` and `lostOut`.
- The conjecture records C-040, C-044 and C-045 at 49b1d6c8, and the diffs to `fffaf67c`, `55dda469`, `212e7b66` and `55398b41`.
- Re-derived the three rests by hand. Reran `coupled_example.py`: the output is identical to the saved file. Computed Jacobians at the three rests for speed ratios 0.05, 1 and 20, and reran from four starts at ratios 0.05 and 1. Computed the outside supply needed at each rest.
- Adversarial: an exact rational run of the walk counted by place, which found the reversal at a = 9/10, plus a grid search for a ≤ 1/2 (none found); the "largest entry" reading of C-044 (T = [[0,1],[0,0]]); the λ = 0 case of item 1; a silent loop's own light.
- Quotations by script against the ledger, approvals and current position on the e13cf057 branch, plus the Gemini transcript's turn 7 and turn 8.

## What I did not check

- No source in any sweep was opened; the brief barred web access. Every judgment of fidelity is FINDINGS against the sweeps, not the sweeps against their sources.
- The two Downloads files, his typed session messages ("this session we are in right now ...", "oh and there is this research too ...", "few more things ...") and the pasted blocks: not in the repository, not opened.
- `lake build` and the axiom reports were not run. The work under review adds or changes no Lean, and the Lean is identical at 49b1d6c8 and head, so I read the statements only.
- I did not read C-041, C-042, C-043, C-046 or C-047 in full, only the parts FINDINGS relies on and the diffs. I did not read the measurement snapshot of the design on file.
- I cannot confirm which models the sweep subagents ran on; only `sweep-prior-art.md` names Opus 5.5.
- I did not check the order of the Polsky fetches; finding 9 rests on the sweep's own wording.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `FINDINGS.md` at sha256 `027c15e4…` and `interactions.md` at `7b2edac1…`, uncommitted. The folder was first committed in `b7a8733e`. `RESULTS.md` line 20 there says "All 16 findings were applied afterwards … The corrected files were not rechecked." This section is that recheck.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Records assume arrivals add, proportional answer | closed | FINDINGS In short 5 and section 3: "That is the encoding's choice, not a result". |
| 2. A missed cast already booked as a loss | closed | Section 4 and In short 6 have "the encoding's default" (`lostIn`). The table says "no smaller" and "no larger". |
| 3. Worked example's extra assumptions | closed | FINDINGS gives "exactly what the patch takes in … What makes the memory is that the amount taken in rises with the store". `interactions.md` §1 has (a) to (c) and the speed-ratio sentence (line 25). |
| 4. By-place limit can reverse | closed | `interactions.md` §2 has the a = 9/10 reversal, and "approximate otherwise" has 0 hits. FINDINGS has "counted by place and heading", "first steep and then level", "not in Lean" and "modelled case". |
| 5. Wrong quantity in the separating reading | closed | "whether two arrivals together do more than twice what one does" (3 places). |
| 6. Version drift | closed | Section 5 names `fffaf67c`, `55dda469` and `55398b41`. |
| 7. Silent loop does not harden its surface | closed | `interactions.md` §3: "if the patch is lit meanwhile by something else …; lit only by the silent loop, it stays silent". |
| 8. Memory row | closed | Section 6 adds the coupled route and the comparison with arrivals held fixed. |
| 9. Conduct and downloads | closed | Lines 174–176: four hosts, two bot checks, "about twenty" PDFs, "No downloads of corpora", and the one possible retry by another route. |
| 10. C-044 without symmetry | closed | Section 9 has `switch_on_iff` in its two-vector form. Section 5 has "(in continuous time, or for a primitive round trip)". |
| 11. Four routes to memory | closed | Reworded: outside the theorem's hypotheses; pinned elements are self-reinforcing; inside the records, only the worked example. |
| 12. Sources stated too firmly | closed | Copper ("loss was not …"), paired instruments in optics, "none of the studies read", and "the store never leaks". |
| 13. Item 1 does not need loss | closed | `interactions.md` §6: "Item 2 needs a positive loss rate … fully hard". |
| 14. "Most … restate known laws" | closed | "several items were not checked", and "a bounded slice". |
| 15. Quotation context and labels | closed | `interactions.md` §6 has the "overwriting … accumulating" context, the ledger row for the surface sentence, and "(not in the ledger; not checkable from the repository)". |
| 16. Response extended to negative values | closed | `interactions.md` §1: "(extended by its value at zero for negative b, as `hypHard` is …)". |

Bookkeeping, not a finding: `RESULTS.md` lines 20 and 40 and `FINDINGS.md` line 9 ("not rechecked") are stale with this recheck.

RECHECK: 0 open
