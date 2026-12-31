# Report 11 · Exact certification and two bad tapes

[Native source](Window.obl) · [Lean proof](Pure.lean) · [Disclosed circuits, tagged CNFs and all models](fixtures.json) · [Replay](verify.log) · [Adaptive theorem](RANK.md)

## 1. Three votes and a sharp reversal

Let $p:X\to Y$ be any projection and let $f$ be a **total** binary answer. Some correct bit $b$ is returned outside a single unknown fibre of $p$. Inside the fibre anything can happen. For three probes $u,v,w$, majority returns $b$ for **all** such failures exactly when $p(u),p(v),p(w)$ are pairwise distinct. Sufficiency follows from two correct votes. For necessity flip the entire repeated fibre. [Pure.lean](Pure.lean) proves both directions for arbitrary types with decidable equality on the target. Its Boolean implementation is $x\oplus((x\oplus y)(x\oplus z))$. This costs one shared product on three arbitrary input bits with XOR free. Degree two forces at least one product on the entire three-bit cube.

For a disclosed affine projection of rank at least two, select two columns of its linear part that are nonzero and different. Probe any seed and its translations by the corresponding unit vectors. All three images differ. No bad fibre or correct bit needs to be identified first. The correctness guarantee uses the single-fibre assumption. If blanks are allowed and at least half of tapes return $b$, emit a nonblank bit only on two agreeing nonblank votes. For a uniform starting tape the expected number of correct votes is at least $3/2$. With success probability $q$ the expectation is at most $1+2q$, so $q\ge1/4$. Three independent attempts with first-success selection give success at least $37/64$. No wrong answer survives. This extension uses uniform translation and the extra error geometry.

In the four-bit model $x=abcd$ in binary order, take $f=1\oplus abc$. The only errors are 1110 and 1111. The three probes are $x,x\oplus0010,x\oplus0100$. Their $abc$ projections are distinct. Rotating the source to $1\oplus abd$ leaves two errors but repeats the $abd$ projection twice. The wrong majority occurs at 1101 and 1111. Swapping the first shift to 0001 repairs the reversal. For an arbitrary two-point error line the failed starts are exactly the two translates placing that line on a pair of probes, when its direction is 0010, 0100 or 0110. There are eight lines per such direction. The other 96 lines all pass. Five distinct probes suffice solely from the two-error bound. More generally $2B+1$ distinct probes suffice for at most $B$ errors whenever that many seeds exist. With at most $2B$ probes, an adversary can answer with at most $B$ votes for either bit on distinct queried seeds and repeat the same answer on revisits. Both constant backgrounds then extend the transcript. This argument concerns only seed evaluations.

## 2. What a leaked answer changes

The source emits $f$ unconditionally. Clean enables exactly when $f=1$. Leaky enables on $f\lor abcd$, which is $f\oplus abcd$ since the terms are disjoint. The added tape 1111 has payload zero. Fixed emits the three-probe majority unconditionally. Each row below uses the same four seed bits. The counts include constants and one tagged prefix variable in $V$.

| Disclosure | AND | NOT | Source bits | $V$ | Clauses | CNF bits | Models at 1 | Models at 0 | Force on enabled fibre |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| Source | 2 | 1 | 45 | 10 | 13 | 183 | 14 | 2 | Free |
| Clean | 2 | 1 | 45 | 10 | 13 | 183 | 14 | 0 | True |
| Leaky | 4 | 4 | 82 | 15 | 25 | 355 | 14 | 1 | Free |
| Fixed | 15 | 17 | 352 | 39 | 84 | 1567 | 16 | 0 | True |

Only Clean and Fixed are legal dense single-colour inputs. An attempted erroneous hit on Clean is Infeasible. Leaky no longer covers the payload with the enable bit alone. On the full seed cube Clean agrees with the payload even on blanks in this particular implementation. Coverage is mathematical determination on the indicated data. On blanks there is no emitted answer. These tests do not change the semantics of [Force or shared products](../../../native/README.md).

In the [shared bank](../../../Algorithm.lean) containing raw coordinates and one, $ab$ costs exactly one product and $f$ exactly two, verified by the positive and negative build tests. The lower bound for $f$ already holds on the $abc$ cube, since a single product of affine forms has degree at most two. Adding $d$ cannot help by restriction. Given the two source products, both translates are free by XOR with $ab$ and $ac$ respectively **once** $ac$ is also formed. Thus the explicit majority expression can use four products in all. Its final function is identically one on this fixture, hence has minimum zero. Likewise the reversed majority is just the rotated source. A zero-product build for **rev** takes that source as supplied. This comparison keeps circuit serialization, explicit evaluation and arbitrary equivalent formation separate.

## 3. Evidence and limits

[verify.py](verify.py) uses the [binary encoding](../../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) and [Report 07 encoder](../../replace/examples.py) with its payload port and both equality clauses redirected to the actual answer wire. Wires are indexed from zero in the raw source, with seed bits followed by constants zero and one and then topologically ordered gates. In CNF the prefix occupies variable zero and every wire moves up by one. Each literal is a pair of variable index and satisfying value. Both streams are reparsed. The audit checks both prefixes at every evaluated seed and independently traverses assignments, pruning only when a completed clause fails. The arrays **rows** and **pairs** preserve all native observations needed for the translations and all 120 error lines, including the [adaptive probe traces](RANK.md).

Use Python 3.12 and Lean 4.36.0 with [pinned CLI and isolated kernel](../../../native/README.md#reproduction-and-limits) and [StandardReplay](../../../standard/README.md#unedited-native-certificates) on the outer Lean path. Run here.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

Following [Report 10](../../guard/native/verify.py), the [shared replay](../../../native/replay.py) checks [40 native judgments](Window.json), with all 40 single reversals failing at exactly the changed position. There are 21 Force checks, 13 coverage checks and six build checks. Isolated certification returns 2 for the missing unused StandardComplexity import. Omitting that one line gives the [isolated proof](Window.cert.lean). StandardReplay checks the [unedited export](Window.raw.lean) at exit 0 with matching [dependency reports](Window.lean.log). The [seven handwritten reports](Pure.lean.log) cover the three-vote theorem, Boolean implementation and finite rotation and leak identities. The probability, serialization accounting and adaptive generalization are written arguments with finite controls. No checked theorem resolves arbitrary promise derandomization.
