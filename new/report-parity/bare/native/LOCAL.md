# Two seed actors pass, their product fails

[Local.obl](Local.obl) reads an ordered tree by its original meaning and one mark. The leaves X and Y are marked. At an active node, mark the result exactly when both children are marked and the new meaning is Z. Only the two leaves can be marked X and Y, so the other marked trees are exactly X*Y and Y*X. A silent turn keeps its target.

With $c=X*Y$ the target $X*Y$ is already of meaning Z. Turning it by $c$ leaves Z₁. Turning its makers gives Y₀ and X₀, whose product is Z₀. This works with the actor on either side.

| Actor | Turn the product | Multiply the turned makers |
|---|---|---|
| X | Y₀ | Y₀ |
| Y | X₀ | X₀ |
| X*Y | Z₁ | Z₀ |
| Y*X | Z₁ | Z₀ |

The native file runs the four rows on X,Y using the original profile turns. The mark is computed with Boolean readings. The columns for leaf status and marked children describe the six chosen representatives. [LocalRows.lean](LocalRows.lean) reconstructs them from the two leaves and checks the native results for both placements of the actor. It verifies dictionary agreement on all 24 active ordered pairs and tests every actor on every such pair. Both readings of X and both of Y carry on either side. Neither reading of Z does.

## Replay

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u local.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](local.log) records eight satisfied judgments and eight individual reversals rejected at the changed index. Raw `certify` exits 2 on missing `StandardComplexity`. The [shared runner](../../six/native/replay.py) removes only that unused import and checks the [certificate](Local.cert.lean) and bridge. Their 15 and 4 axiom reports contain standard dependencies or none.
