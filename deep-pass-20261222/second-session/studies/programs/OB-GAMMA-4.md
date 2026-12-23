## 3-studies/exchange-and-witnesses/gamma-support-01a2913b
(Evidence ids are OB-GAMMA-4-nnn.)

- **What the programs are:** 23 listed, using `model`, `case`, `read` columns, `other`/`change`, `prove`/`refute`; some use `turn`, `braid`. No imports.
- **What is declared:** cases: All9 72, Ten 16, Left and Classify 256, RelayGuards 324, Support 8, Original 256; supplied tables of 216 (Choices9), 1,422 (Choices11), 1,008 (Events), 924 (Shuffle) rows.
- **What is built:** six big generated guard circuits (6,983 to 11,745 paid `change`, except All9 with 5,005) over five graph states; `jointReady` multiplies six permissions [005]. Four files are `turn` chains.
- **What is judged:** 865 judgments, 518 of them the empty `force(blank,0,blank,0)`.
  - All9, Ten, Left, RelayGuards: only edge identities [001, 003].
  - Classify: edges, plus the 17 predicted two-pair matrices [007, 008].
  - Support: when 8 to 10 is the only move, repeatability goes 0 to 1; z alone decides it [009].
  - Small files: force, covers, build, compile, reversible [010-015, 018-023, 027, 028].
  - Return9, Return11, Interleave, Mesh: none [016, 017, 024, 025].
- **In Lean:** none on the list.
- **What result of the study this carries (Report.md):**
  - Same: relay table, concurrency, nine classes (State), 17 matrices (Classify, given a typed-in `rightFromSwap` column), 9-10 as decisive reading (Support).
  - Less: "All 16 matrices qualify. Ten.obl" is not judged [004]. "Only three pass" of 924: Shuffle judges only "free" [026]. "All 72 reachable graphs... are checked in All9.obl and Choices9.obl": All9 judges edges, not permissions [002]; Choices9 judges a supplied table. Original shows only the 8x8 kernel is trivial, not all ten-port masks.
- **Beyond or against:** Left never judges the column Classify takes as input. Concordance prices four outputs at 2 products. RelayGuards' permissions are judged in Agreement.obl (not listed). Checks.md does admit zero-judgment files. No judgment contradicts the report.
- **Not read:** large files: lines 1-200 and last 40 (Ten, Left, RelayGuards: 1-66, 196-200, last 40; Left and RelayGuards 61-200 match Classify by diff; Ten 67-195 not shown). Middles are repeated XOR/AND lines, scanned by script. Data literals of Events, Choices11, Shuffle were tallied only.

## 3-studies/exchange-and-witnesses/gamma-witness-01a2913b

- **What the programs are:** one Lean file, Probe.lean (119 lines). Imports `Obelisk`, `Obelisk.Readings.Reciprocity`. The folder's .obl files are not listed.
- **In Lean:**
  - `survives`: after an admitted send by a, contact a is still positive (from self-silence and XOR write).
  - `criterion`: for an admitted arrival, the outcome certifies contact a iff every actor arriving there is silent to a [029].
  - `coloring`: a tag keeps all asked positives iff clashing preparations get different tags. `impossible`: no postprocessing repairs a clash [030].
  - `after`: if z(y)=u(z(x)) with u injective, two arrivals at y start with equal z.
  - `hidden`: two-bit countermodel. `d4`: constancy on fibres gives recovery.
  - `common_endpoint`: the criterion when all sources reach one endpoint [031].
  - `residual`: an abstract three-Boolean policy has a passing neighbour, under four hypotheses.
  - 0 `sorry`, 0 `axiom`, 0 `native_decide`; one `decide +kernel`.
- **What result of the study this carries:** Report.md says Lean proves survival, the all-arrivals criterion, the counterexample, no repair by postprocessing, separation and common endpoint. That matches.
- **Beyond or against the report:** Lean is less than the prose in places: no "turns commute" equivalence, and no states 69/86, 97 preparations, seven labels or partition counts. The report says the finite graph is not formalized.
- **Not read:** nothing in Probe.lean.
