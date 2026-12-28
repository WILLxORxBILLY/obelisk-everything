# Being able to continue and what happens along a path

The record can keep growing forever, with an available comparison that is never taken. This is a quantifier check inside one historical model. It says nothing about a scheduling policy for Obelisk.

## Read the conclusion literally

At [framework commit 97a7186](https://github.com/WILLxORxBILLY/obelisk-everything/blob/97a7186740fd5c3fb0c5d483a4a80698a154cc56/framework-20261223/checks/NeverStops.lean), `Makeable f c` means that **some** reachable record contains the item. `NoneShutOut f` requires that from every reachable record there is **some** continuation to a record containing any given makeable item. Under the one-pair start, the initial grant and this condition, `everything_is_made` proves that every good construction is makeable.

The model keeps construction trees, has three nonzero meanings, and can append a fresh ordered construction from two distinct meanings whenever the count law permits it. This way of keeping records and the count law are hypotheses. The claim concerns possible extensions. The additional completeness condition on runs is explicit in [OneLawTwoSames](https://github.com/WILLxORxBILLY/obelisk-everything/blob/97a7186740fd5c3fb0c5d483a4a80698a154cc56/framework-20261223/checks/OneLawTwoSames.lean). [WhichStartsStop](https://github.com/WILLxORxBILLY/obelisk-everything/blob/97a7186740fd5c3fb0c5d483a4a80698a154cc56/framework-20261223/checks/WhichStartsStop.lean) studies which *other initial counts* allow a law to withhold a comparison. Here even the law admitting every positive pair suffices.

## A witness with one starting pair

Use the archived constant-true grant, `chains_law_qualifies`. Write

$$u_0=y,\qquad u_{n+1}=[x,u_n],\qquad R_n=\{x,u_0,\ldots,u_n\}.$$

The meanings of $u_n$ alternate between $y$ and $x+y$. Therefore $x$ is always a permitted left argument. Right depth increases strictly so the next item is fresh. The item $[y,x]$ is enabled from the start and still available at every prefix. Every composite on this path begins with $x$ so it is never made. Even $[x,y]$ has its meaning without being the same ordered tree.

[Counterexample.lean](Counterexample.lean) proves `allowed_path_omits_possible`. [Count.lean](Count.lean) strengthens the comparison. Every displayed prefix has exactly one item of meaning $x$, although for every $N$ there exists a reachable record with at least $N$ such items. The natural number labels prefixes in the proof. It supplies no clock or order preference to the participants. This path deliberately fails the additional fairness premise. It leaves the earlier complete-run theorems intact.

[Prefix.obl](Prefix.obl) checks four terms and the omitted alternative. The two comparison columns cannot recover the supplied order label. The program checks these finite columns, not the recursive law or infinite witness.

## Verification

Run here with the tools in the [main study](../README.md). The repository must contain the referenced Claude commit. Supply a fresh output path. The dictionary module directory and executable used below are the same as for the [first-session replay](../FIRST-SESSION.md).

```sh
python3 -I replay.py --repo ../../.. --mathlib /workspace/scratch/leancheck/mathlib4 \
  --output /workspace/scratch/quant-final
python3 -I native.py /workspace/scratch/leancheck/objs \
  /workspace/scratch/obltest/w/fundamental/rust/target/debug/obelisk-lang
```

[replay.py](replay.py) checks the original and adapted SHA256 digests and writes an exact patch alongside the temporary copy. The original source targeted Lean 4.15.0. This proof imports a **Lean 4.36.0 compatibility copy**. The edits rename four Finset lemmas, convert a nonempty result and make a double flip explicit. They leave the statements intact. No archival file was modified. See [commands](replay.log), [dependency](NeverStops.log), [path](Counterexample.log) and [counts](Count.log). The older file emits deprecation warnings. The new results use only `propext`, `Classical.choice` and `Quot.sound`.

[native.py](native.py) checks [the exact receipt](Prefix.json), seven individually reversed controls and [the certificate](Prefix.cert.lean). The raw export has the same unused `StandardComplexity` import as the dictionary examples. See [control and Lean results](native.log). `--record` explicitly regenerates the receipt and certificate.

### Additional check with Lean 4.15

[Historical toolchain script](replay415.sh) · [Second replay](replay415.log)

From this directory use `bash replay415.sh /path/to/mathlib4-v4.15.0` with Lean and Lake 4.15.0 on PATH and Mathlib at `9837ca9d65d9de6fad1ef4381750ca688774e608`. Build the six imports named in the script first. This run replaces the blanket Mathlib import in NeverStops with those imports, leaving its proof bodies intact. The full legacy binary cache was unavailable, so these dependencies were built from source. The counterexample is byte-identical across both runs. In our separate Count proof the rewrite `ite_eq_right h` uses its earlier name `if_neg h` for this replay. All six dependency reports and the three new reports are present.
