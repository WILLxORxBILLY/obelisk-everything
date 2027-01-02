# What reaches a peer?

**The previous countermodel survives. The answer depends critically on what counts as a probe.**

A peer can keep its grade and its complete row against the named inputs, even when the comparison graph itself changes. Once any named comparison changes, every peer with a nonzero row has a distinguishing test if it may compare against arbitrary fusion and turn expressions. One turn suffices, and one is necessary when the raw row stays fixed. The statement is existential for a specified pair of cases.

[Original result](../response-law/Proof.md) · [Native four-label witness](native/Path.obl) · [Lean](Peer.lean) · [Independent census](cross.cpp) · [Probe search](audit.py)

Take a positive path x–y–z–t. Replace x by turn(y,x). Now x compares positively to z too. The raw row of y remains 1010. Give y the probe turn(x,z) in each configuration. Its answer goes from one to zero. No frozen old x is supplied. This is conditional access, with no physical execution premise.

[Proof](Proof.md) · [Illustrated paper](plates/Proof.pdf) · [Interactive experiments](index.html) · [Replay and coverage](Replay.md) · [Handoff](HANDOFF.md)

## Which questions can the peer actually ask?

| Access | Result for a named reader |
| --- | --- |
| Direct comparisons | A change is visible precisely when its own row changes. |
| Turns on available inputs, with reuse | The minimum gate count equals the distance to a changed row. An unreachable row contributes no signal. |
| Free fusion before turns | A single turn suffices for any unchanged nonzero row if some comparison changes. |
| Repeated one-bit readings of a fixed input list | One named reader with a nonzero row can learn the full table. Section 4 prices the unrestricted case. |
| A common list of tests for all fusion readers | Section 7 gives simultaneous sharp bounds on probes and turns. A test that works for two readers can fail for their sum. |

Only paired evaluations are assumed in the first three results. Planning a test for two cases differs from finding an unknown change. Algebra alone selects no instruction to run.

## Experiments

![A pair of configurations that agree at the same direct reader](plates/1.svg)

![When the requirement of a path matters](plates/2.svg)

![A historical eight-grade experiment with changed edges highlighted](plates/3.svg)

Across 64 ordered positive hits on the E and U fixtures, there were 512 choices of reader. Of these, 272 detected directly. All remaining 240 detected with one turn using fusion. Of those, 24 needed two turns when limited to turns alone. These are counts of tests under supplied access. The [common menu](native/Menu.obl) separately tests every nonempty selection mask on the four-input example.
