# Two integration failures outside the onset proof

These are observations from the concurrent primary checkout, not failures of the nine targeted tests. The original fast run passed Gates 1, 2, 4 and 5; Gates 3 and 6 failed independently. Do not change the onset theorem or relax either gate to address them.

| Failure in that run | Owning fix and acceptance check |
|---|---|
| Gate 3: `Space in directory name: research_notes/Fringe backflow wide survey` | Research-notes import/layout: use `research_notes/fringe-backflow-wide-survey`, update any references, and rerun the hygiene and link gates in the importing checkout. The renamed directory was visible there on inspection. |
| Gate 6: `CommonProbeSearchTests.test_five_percent_is_repeated_preparations_inside_the_disturbance_limit`, `KeyError: 'cost_per_shot'` (one error among 451 coherent-bridge tests) | Conditional-relationship protocol and its contract test, not the acquisition resolvent: agree on `preparation_impulse`, `probe_impulse`, and `cost_for_error`; check the latter equals preparation plus shots times probe impulse for each sign. The primary checkout's later test uses those keys. Rerun that test with its matching producer before declaring the primary checkout green. |

Neither owning change is part of the onset commit. A clean-branch run cannot by itself validate changes in the concurrent primary checkout.
