## 3-studies/memory-and-records/contact-memory-285a9
- **Programs:** 17 `.obl` files and `proof/Closure.lean`, no imports between them. Words: `model`, `read`, `prove`, `refute`, `other`, `change`, `covers`, `force`, `build`, `cancel`.
- **Declared:** cases: Acquire 2, Echo 8, Exit 14, Neighborhood 64, Reached 17, Silent 256, Strip3-6 8 to 64. Seven Pairs files: 500 cases each (last 462), two per label, 1,731 pairs.
- **Built:** g(a,b,c) = (a xor b) and (b xor c) recurs: Echo checks it, Strip_n uses n copies (n paid). Neighborhood: two output bits, 24 and 22 terms, 46 paid. Reached: 3 paid. Others: none.
- **Judged (99: 62 prove, 37 refute):**
  - Pairs, 35: visible does not recover answer; incoming, write, carrier, answer recover each other in a cycle [011, 012].
  - Acquire, 8: seam fails; the chain closes [004, 005]. Exit, 1: current misses future [008].
  - Silent, 6: `exact` free on constant `solo`; four keys recover it, three do not [015, 016].
  - Echo, 6: one paid product [006, 007]. Reached, 5: one product cannot build either bit or their xor [013, 014].
  - Strips, 36: each window product is independent of inputs and other products [017-020].
  - Neighborhood, 2: `covers` [009, 010].
- **Lean (Closure, `import Std`, 4 theorems):** the image of g never reads 101; g thrice equals g twice; two-layer ones exclude the next two; g is 1 exactly on 010, 101 [001-003]. 0 sorry, axiom, native_decide.
- **Result carried:** `Protocol.md` and `Extension.md` are plans; no report is in the folder. `../endogenous-285a9/Bridges.md` says two encounters "leave the same boundary reading and differ at exactly one interior cell. Exchanging that cell exchanges extinction and recurrence." The programs state the first part; extinction appears only as Acquire's unexplained `lives`.
- **Beyond:** in all 1,731 pairs (my count) visible agrees and the other four differ, stronger than the one `refute`. Silent has one `exact` case in 256; `single` and `deathCycle` are never judged. Neighborhood's `covers` holds for any expression in its six bits, so it checks no automaton. No contradiction found.
- **Not read:** nothing. Nothing was run.

## 3-studies/memory-and-records/continuation-readout
- **What the programs are:** six Lean files, no `.obl`. Chain: `addresses/Memory` to `finite-law/Probe` to `addresses/Storage` to `addresses/Probe`. `actual/Recursive` is Mathlib only; `arrow/Arrow` imports `imprint` Proof. All six: 0 sorry, 0 axiom, 0 native_decide.
- **Declared:** binary return words with positive splitting weights; bias p in (0,1); d-letter tapes.
- **In Lean:**
  - Recursive (13 theorems): with t(t+1)=m, strict fitting iff tx+y is smaller; the matching tests fix one real ratio [021, 022].
  - finite-law (33): finite column space gives eventually periodic scales; fair law only given supplied readout and limit hypotheses [023, 024].
  - Memory (44): under window reproduction, AB and BA futures agree iff fair; six returns suffice; biased cases have no finite signed model [025-027].
  - Storage (34): 2^d values minimum; in this family finite dimension iff p=1/2 [028, 029].
  - Address (60): 3^d states for the completion reply; finite rank forces a constant reply; reading one bit among d costs 2^(d-1) probes [030-032].
  - Arrow (4): six alternating exchanges restore the table; the endpoint loses who went first [033, 034].
- **Result carried:** the subfolder READMEs (`order-memory` for Memory, `recursive-storage` for Storage). They match the theorems. `finite-law/README` states more than Lean and says so: "In particular, fromWindows still requires the readout maps and limit properties." `actual/README` calls the mass nonnegative; I saw no theorem for that. `addresses/README`'s arbitrary-length count and adaptive bound are written only.
- **Beyond the report:** the study's top `README.md` and `Scaling.md` concern subgroup completion tests; none of these six files proves them.
- **Not read:** nothing on the list. Imported files outside it were only searched for definitions.
