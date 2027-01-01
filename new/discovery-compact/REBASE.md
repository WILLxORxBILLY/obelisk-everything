# Remove disjointness from the internal coordinates

[Program](rebase.py) · [Net](rebase/net.json) · [All tested transformations](rebase/proof.json) · [Lean lemmas](Compact.lean) · [Axiom report](Compact.log)

Even the internal requirement that all the masks exclude each other is avoidable. The complete controller now costs **185** changes. The price is 3,716 XORs in the direct emission. There are still only ten persistent pins. There is no table, extra state or external dispatch.

## Two corrections

For any four binary readings, even with simultaneous positives on both sides,

    pu + qv = (p+v)(q+u) + pq + uv.

The implementation has already paid for complete local and mask Boolean bases in the winning partition. Therefore **both** overlap terms are available by XOR, since each term lives on one side. [Compact.general](Compact.lean) proves this identity without axioms.

Write the static target as a sum of mask indicators h_i times vector-valued local rows F_i. Replacing F_i by F_i+F_j and h_j by h_j+h_i preserves the answer. Trial scores are the [pairing lower bound](PAIRS.md) on that transformed system. For an equal-coordinate representation the new paired product still restores both pure terms. In particular there is no charge for an additional nonlinear mask overlap. The actual linear operations are in the net.

## Discovery trace

Starting from the best of the two augmented controllers, evaluate all 90 ordered row additions at each stage. Take the largest strict improvement in the bound, breaking ties by index. The bound falls from 86 to 84 to 83. The search terminates after 270 alternatives. This is a supplied descent strategy. A better lower bound alone does not imply a better witness.

The new rank sum is 155. The paired capacity is 72. Try cyclic rotations of the intersection list and check routing on saturating candidates. The first full pairing delivers 25 routing products. Rotation eight attains 72 shared products and the **24** routing minimum simultaneously. Thus the reported net pays

    57 local + 11 mask + (155 − 72) joint + 6 restoration + 4 decoder + 24 routing = 185.

This moves outside the earlier family requiring the original disjoint coordinates. It neither contradicts that bound nor proves global optimality under further basis changes. The other Lean lemmas check the disjoint case, mixed difference factorization and the existence of a shared extension direction. The controller rank argument itself is outside Lean.

## Replay

With the previous pinned environment

```bash
lean Compact.lean | diff -u Compact.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B rebase.py fusion
diff -r rebase "$tmp"
```

Lean 4.15.0 and CPython 3.12.14, exit 0. No sorry. Native Rust verified all 47 static outputs. The independent full-width check verified all 8,192 key/request rows including 48 traversals of marker edges and all rejected inputs.
