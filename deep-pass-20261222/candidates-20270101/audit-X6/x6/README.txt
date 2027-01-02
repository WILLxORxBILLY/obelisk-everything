Audit X6 (independent referee): the visual atlas session's proof of GM2 >= 0 for pure fermionic Gaussian
states of three parties (atlas 13, 8c72d6cc4; atlas 14, 4d1935e22, visual-atlas/GAUSSIAN.md on
claude/obelisk-visual-atlas-20270101). Findings: ../X6.jsonl (15: 0 high, 0 medium, 3 low, 12 confirmed).
num/   test scripts t01 to t15 and their logs (state-vector checks of Theorem 1, the steps of Theorems 2 and 3,
       adversarial searches, the zero set and maximizers, the stratum X = 0 and the sharp-1/4 lead).
lean/  setup.sh, cache.sh, build.sh, env.sh and logs/ (setup, cache, build, axioms). The 4.8 GB Lake project
       built with Lean 4.15.0 and Mathlib v4.15.0 is not kept; setup.sh rebuilds it from the tracked files.
The atlas's source files that the audit read are on the atlas branch at 4d1935e22 and are not copied here.
