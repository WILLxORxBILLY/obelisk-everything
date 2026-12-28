## 3-studies/exchange-and-witnesses/gamma-query-01a2913b
- **What the programs are:** 11, in two forms. Port form (`port`, `compare`, `turn`, `braid`, `produce`): Orbit (16 ports), Release (12), Writers (11), Reject and RejectGraph (10). Case form (`case`, bit columns, `force`, `covers`): Presence, SoleMoves, Dead, Extra, Ties, Six. Dead and Six type in what SoleMoves and Presence compute.
- **What is declared:** cases Presence 64 (subsets of six added ports), SoleMoves 606 (303 trials, before and after), Dead 1,012, Extra 2,518, Ties 14,409, Six 64.
- **What is built:** Presence and SoleMoves compute the receiver guard from `other` and `change` (paid: 30,191 and 12,367), before and after two turns each way; six guards are multiplied into `jointReady`. Dead has 4 paid, Six 5, Ties and Extra 0.
- **What is judged:** Presence 245: readiness equals "all six present", free, not covered [005, 006]. SoleMoves 135 [012]. Dead 31 [001, 002]. Extra 3, each free [003]. Ties 64: 63 free, 1 zero [013]. Six 12 [010, 011]. Orbit, Release, Writers, Reject, RejectGraph: none [004, 007-009, 014].
- **In Lean:** none listed.
- **What result of the study this carries:** Report.md "Only the full set works": same. "Exactly three trials open any repeatable pair": less. SoleMoves judges only pair 0-1; the three are a given column in Dead. "Minimizing links and then minimizing exceptional profiles leaves one": less; Ties has no exception-count judgment.
- **Beyond or against the report:**
  - No minimum-link repair admits an added sender (Ties line 71).
  - 184 of Presence's and 92 of SoleMoves's judgments are `force(blank,0,blank,0)`. They are inside the report's "623 satisfied judgments".
  - Identity checks (56, 40): two turns one way match one turn the other way, endpoints exchanged.
  - Report says Release.obl "verifies" the opening and return. The file has no judgment.
  - My count from Ties' columns and Actor's matrix matches the report's link table.
  - Ties' column `exclusive` is not explained in the file and is not the exception count.
- **Not read:** Presence lines 201-69395 and SoleMoves 201-28134 (generated circuit and identity judgments; scanned by script). Long literal columns were counted, not read digit by digit.

## 3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b
- **What the programs are:** Selection0, Selection1 (case form, one for each wiring), Compose (ports, `compare` against a list of profiles, then case columns), Probe.lean.
- **What is declared:** Selection: 32 policies, one certificate column for each source. Compose: 8 ports, 97 profiles.
- **What is built:** Selection: three products of columns (92 paid). Compose: six request bits, 33 class indicators, one extra bit `change(at29,a6)`, eight sends, eight next contacts (382 paid). B, C and J are never sent.
- **What is judged:** each Selection 16: one `impossible` forced 0; for each of five choices, free without certificates, then forced or not under `maximal` and `exact` [020-022]. Compose 10: eight `covers` proved, one refuted, one `force` [017-019].
- **In Lean:** `blind`: one shared update on the supplement cannot distinguish choices. `paired`: joint step and decoding commute, given a class action and a decoder. `permanentLoss`: two merged states stay unrecoverable. `price`: a three-to-one merge needs 3 values. `oddPair`: a self-updating bit cannot give those opposite answers with period four. 5 theorems; 0 `sorry`, `axiom`, `native_decide`. Imports Obelisk, Obelisk.Readings.Reciprocity.
- **What result of the study this carries:** Report.md "I E H H I, zero-based policy 23": same (forced bits 10111). Alternate "policy 28": same. Two late-comparison survivors: same. "Compose.obl implements the simultaneous minimum": less.
- **Beyond or against:** Compose judges only that an odd number of chosen sends have contact. It does not judge exactly one send, the leaf guard, or the next state. The report's "checked on all 97 viable masks" is not a judgment in this file.
- **Not read:** nothing skipped; long columns compared by diff and name.

## 3-studies/exchange-and-witnesses/gamma-support-01a2913b
- **What the programs are:** Access, Agreement, All11 (case form; Agreement's model is named `RelayGuards`), Probe.lean, Reduced.lean (certificate of Reduced.obl).
- **What is declared:** Access 18 cases; Agreement 324 preparations, 11 ports; All11 826 states.
- **What is built:** guard circuits as above (paid: 9,423 and 9,421); Access 12 paid.
- **What is judged:** Access 7 [028, 029]. Agreement 223: 111 final `force` 0, two `covers`, 36 identities, 74 `blank` against `blank` [030, 031]. All11 110: 36 identities, 74 blank [032, 033].
- **In Lean:** Probe: `keep` and `forever` (a repeatable pair persists along permitted paths); `handoff`; `two` (the repair needs exactly 2 labels); `involutive`; `withinTwo`; `noSlack` (equality case of the bound); `changeToDouble`; `noSerial`; `distinct` [024, 025]. 10 theorems; 0 `sorry`, `axiom`, `native_decide`; imports Obelisk, Obelisk.Readings.Reciprocity. Reduced: 12 theorems matching Reduced.obl's 10 judgments, including "no free build" of the restore bit [026, 027]; 0 of each; imports ForceDictionary, StandardComplexity.
- **What result of the study this carries:** Report.md "Each pair's repeatability is the other pair's double contact": Agreement states it for the left pair only; it does state that 106 other ordered sends are never permitted. "826-state audit": All11 states much less.
- **Beyond or against:** All11 judges nothing about availability or repeatability; it builds `jointReady` and stops. Access's `badL`, `badR` are zero by their form.
- **Not read:** Agreement lines 201-21339 and All11 201-21335 (generated circuit and identity judgments; sampled and scanned by script).
