# What the first leaf adds to sign and made status

[Tags.obl](Tags.obl) reads the two original seeds and twelve products in the [right-carrying suite](../SUITE.md). It combines the framework's [signAndMade and firstOfAll][source]. The sign is relative to the representatives $q_X=iX$, $q_Y=iZ$ and $q_Z=q_X q_Y$. The **first** bit identifies the leftmost original leaf. The **made** bit is 1 at a product and 0 at a leaf. No bit changes the underlying comparison.

## Same inputs, different sides

Take $u=X$, $v=Y$, $c=Y*X$. The product $X*Y$ and actor $c$ have the same meaning, so either turn holds the product unchanged.

| Route | Meaning | Sign | Made | First |
|---|---|---|---|---|
| Hold $X*Y$ | Z | + | 1 | X |
| $(X*c)*(Y*c)$ | Z | + | 1 | X |
| $(c*X)*(c*Y)$ | Z | + | 1 | Y |

Right carrying holds on every reached input. Of the 1,820 triples of actor and active ordered pair, left carrying fails on 600. The precise condition is that **the actor differs in meaning from the second maker and differs in first leaf from the first maker**. Indeed a right turn keeps the target's first leaf. An active left turn puts the actor's first leaf first. On the left of the carrying equation that turn is silent exactly when the actor has the product's meaning. On the right, the turn on the first maker is silent exactly when the actor has the first maker's meaning. Exactly one of these turns is silent when the actor differs in meaning from the second maker.

## Each of the three bits matters

The native `perp` check separates all fourteen rows. Dropping a bit causes a collision even with every other field retained. Brackets below indicate an ordered product.

| Only difference | Tree 1 | Tree 2 |
|---|---|---|
| Made | `x` | `[[x,y],[x,[x,y]]]` |
| First | `[x,y]` | `[y,[y,[y,x]]]` |
| Sign | `[x,y]` | `[x,[x,[x,y]]]` |

## Verification

The native file computes profiles by `turn` and signed words by `enact`. It lists each first leaf and the two root makers. For leaves a silent self-pair pads the maker columns. The root comparison supplies the made bit. [TagsRows.lean](TagsRows.lean) independently builds the fourteen readings and checks the reading columns and full representative words against them. It checks agreement with dictionary turns and signed multiplication on the 130 active cells, the three displayed routes, and the full finite carrying test. [tags.py](tags.py) also reconstructs all 118 right-suite tree pairs in [comparisons.tsv](../comparisons.tsv) from the native representatives. Optimality is addressed separately in the [suite argument](../SUITE.md).

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u tags.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](tags.log) records 14 passing judgments and 14 single reversals rejected at the changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only that unused import and checks the [certificate](Tags.cert.lean) and bridge. Their 71 and 5 axiom reports list standard dependencies or none.

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L360-L401
