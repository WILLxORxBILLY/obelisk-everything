# What the next firing can detect

[ReuseRows.lean](ReuseRows.lean) imports the [Direct bridge](DirectRows.lean) and tests the projection of [Reuse.lean](../Reuse.lean) in all eight generated readings. For a Z reading apply four right turns by X. Leave every other reading alone. This map $E$ clears just the mark on Z and takes the direct rows A,B to the longer rows U,V. It preserves meaning and any retained sign. A second application changes nothing.

Replacing either input of a later active product by its projection leaves the answer unchanged. Two Z readings give identical answers in every active use on either side exactly when their right products with X agree, equivalently when their projections agree.

Write $R_c$ for the right turn by $c$, holding a silent target fixed. For every active pair $s,t$ the bridge verifies

$$
(R_c s)*(R_c t)=E(R_c(s*t)).
$$

Right carrying fails exactly when $c$ has meaning Z and $s*t$ is marked. Thus the right product with X separates all Z readings exactly in the two models with neither direct order marked. Those are also precisely the models with universal right carrying. The [log](reuse.log) counts 22 failures among 2,480 triples across the eight models.

## Replay

Use the [Direct prerequisites](README.md#replay) with Lean 4.36.0.

```sh
python3 -IB -u reuse.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u reuse.log -
```

This reruns [Direct.obl](Direct.obl) and its 17 reversal controls, compares the original evidence, and compiles both bridges in a temporary directory. The six extra axiom reports appear directly in the log. The new checks run in Lean and Python on the existing native data.
