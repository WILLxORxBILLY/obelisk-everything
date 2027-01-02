# The wider gate check: result

Agent-written 2026-11-09 (CST). Plan: `PLAN-3-wider-gate-check.md`, checksum checked after the run. Run once, 16:02 to 16:05, `py/run_wider_gate_check.py`, output `runs/wider-gate-check.json`. No data; nothing fitted. This qualifies `PROOFS-FOR-THEORY.md` T4.

**In one line.** The product form cuts stray firings at every noise level and load, and lengthens the trigger's front under load. **With no load it shortens the trigger's front.** I had declared it would not.

**What was run.** Trigger at the first moment; each run ends at its first dark moment or at 300 (moments tick only on uptake, T9). 100 fresh seeds (7000 to 7099) per arm and setting. Each cell below: slow closing / fast closing.

| β | Load | Stray firings: additive | Stray firings: product | Front survival: no gate | additive | product | Product − additive, survival (95%) |
|---|---|---|---|---|---|---|---|
| 20 | 0 | 0 / 0 | 0 / 0 | 181 | 171 / 159 | **153 / 148** | [−27, −8] / [−20, −3] |
| 20 | 0.3 | 162 / 126 | 102 / 36 | 123 | 136 / 168 | 188 / 265 | [+15, +87] / [+65, +128] |
| 10 | 0 | 40 / 41 | 13 / 15 | 87 | 92 / 83 | 82 / **60** | [−25, +5] / [−38, −10] |
| 10 | 0.3 | 216 / 197 | 181 / 163 | 23 | 23 / 28 | 29 / 58 | [0, +13] / [+17, +43] |
| 6 | 0 | 121 / 110 | 98 / 46 | 27 | 23 / 23 | 22 / 17 | [−6, +4] / [−11, 0] |
| 6 | 0.3 | 222 / 209 | 191 / 146 | 10 | 10 / 10 | 10 / 11 | [−2, +3] / [−2, +3] |
| 4 | 0 | 153 / 143 | 131 / 84 | 7 | 7 / 7 | 7 / 6 | [−1, +2] / [−2, +1] |
| 4 | 0.3 | 253 / 235 | 209 / 153 | 5 | 5 / 5 | 5 / 5 | [−1, +1] / [−2, +1] |

**Against what was declared.**
- **W1, passes.** β = 20, load 0.3: fewer stray firings and longer survival than the additive form, both rates.
- **W2, passes.** At every setting the product form has no more stray firings than the additive form. Where there are any, it has fewer, with the interval below zero in all 14 such cases.
- **W3, fails in 3 of 8 cases.** I declared that at β = 20 and 10 the product form's front would survive no shorter than the additive form's. With load it does not survive shorter. With no load it does: both rates at β = 20, and fast closing at β = 10.
- **W4, as reported.** At β = 6 and 4 fronts live 5 to 27 moments in every arm and the forms do not differ clearly, except fast closing at β = 6 with no load, slightly shorter.
- **W5, passes.** With no load at β = 20 there are no stray firings in any arm, so the product form has nothing to gain there.

**What follows.**
- With no load, any gate shortens the front, and the product form shortens it most: 181 moments with no gate, 171 and 159 additive, 153 and 148 product at β = 20.
- So the product form is a trade: it buys suppression everywhere and survival under load, and pays in survival where there is no load and little noise.
- Why is not established. A reading and one more arm to test it were written down (`PLAN-4-hold-variant.md`). **That arm was not run**: Billy ordered this session to stand by at about 16:10, and at about 17:20 the theory session's instruction, relayed by him, was not to run it. Its stated reason: the counter species already excites the sender at the front, and the no-load difference comes from the additive form having held resting gates open at 0.66 to 0.91 before the front arrived. That reason is the theory session's and was not checked here.
