## Post-C sensitivity run finished

One-shot `ai.canonicle.fed-c-sensitivities-1` exited 0. The fresh summary records **97 variants run, no execution errors, and 50 variants not run** because other inputs are required. These are checks on the same provisional maps, not independent replications or complete sensitivity coverage.

The default remains five hits: E3, E4, E5, E7, E8. E1, E2, E6 remain misses.

After excluding changes caused by a map abstaining everywhere, the reported changes are:

| Alternative | Change from default |
|---|---|
| D29: Not a departure | E8: hit → miss |
| D30: Primary component only | E8: hit → miss |
| D58: Treat panic as absent | E3 and E8: hit → miss; E6: miss → hit |
| keynesian:U2 | E4: hit → miss |

**Missing PAN must not be replaced by “panic absent” in the primary analysis.** That assumption changes three predictions. The apparent E6 improvement is conditional on that assumption, not a new observed hit. No primary setting was changed.

C's control failure remains: DeepSeek 32/36, excluded; OpenAI and Anthropic 36/36 each. Q7_changed still fails reliability, and Q7_contingency remains not estimable. B's initial output/input fit failure still restricts it to order-only; full B analysis remains pending. No additional reader requests or spend.

Evidence: `stance/SENSITIVITY-SUMMARY.json` (SHA-256 `2950c77e36d50a7951f5a2f6d4c4fe638b1a45415f18c421e8392b46e8321975`), `stance/SENSITIVITY-SUMMARY.md`, and per-variant outputs in `stance/sens/`. These remain in the private experiment root.
