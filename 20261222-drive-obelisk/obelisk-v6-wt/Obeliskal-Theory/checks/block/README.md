# Proof of the block deletion and carrier formulas

Start with an arbitrary finite symmetric Boolean comparison with a zero diagonal. The construction in `Profiles.lean` allows binary sums and identifies questions agreeing on every original probe. It derives the separating alternating space. A single positive entry gives an injective copy of the v6 charge plane inside the completion.

The main theorem is `Otherness.accounting` in `Link.lean:15`. For a finite-dimensional vector space over the field of two elements, a separating alternating bilinear form and any surviving subspace H, it gives integers m, q, t and k. The ambient dimension is 2m. The quotient by equality on the remaining probes has dimension 2q. The intersection of H with its perpendicular has dimension t. The codimension of H is t + 2k, and m = q + t + k.

The second conclusion concerns the explicit algebra `Sectors K t q` of 2^t full matrix blocks of size 2^q, over any field K. The smallest dimension of a faithful unital algebra representation is exactly 2^(q+t). The equality q+t=m holds precisely when H contains its perpendicular. Identifying a physical carrier with this sector model is a further hypothesis. In particular these files do not reconstruct quantum mechanics from bare inequality or certify a physical implementation.

## Proof structure

- `Profiles.lean:23–89` constructs the comparison quotient, checks that the table entries are preserved and that the original names span, and proves equality is exactly agreement against all original names. Lines 92–120 specialize the deletion result and embed the native v6 charge plane for every positive comparison.

- `BlockDeletion.lean:20–72` splits off one nondegenerate plane and inducts on the dimension.
- `BlockDeletion.lean:75–121` characterizes identical responses by equality in a quotient, then proves that the quotient has even dimension.
- `BlockDeletion.lean:124–184` gives the deletion formula for arbitrary finite dimension over a field and the special result for one missing direction.
- `BlockDeletion.lean:195–254` builds an injective copy of the actual v6 charge cell. It checks the v6 addition and the commutator `chiB` against the alternating form using `ObeliskV6.Bridges.RefinementTable`. Its first generator can be any x outside a surviving hyperplane. Its partner y lies in that hyperplane and is invisible to every surviving probe.
- `Carrier.lean:16–84` proves the lower bound by independent images of diagonal idempotents. It constructs an attaining block diagonal action.
- `Link.lean` states the two conclusions with the same rank parameters and the corresponding power-of-two identity.

- `Probe.lean:21–118` adds the complementary direction. A new probe preserves every old equality exactly when its column belongs to the image of the old comparison matrix, exactly when the augmented column span has unchanged dimension, and exactly when one unique completed profile produces those answers. Failure provides a previously silent combination that the new column detects.

## Replay

Use a built Obelisk v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, including its Mathlib artifacts. The checked version is Lean 4.36.0. These are standalone modules outside the v6 guard registry. The script writes fresh module outputs to a temporary directory and checks all 40 theorem dependency reports against the three permitted standard Lean axioms. The original comparison table, permission to add questions and the physical interpretation of the sector algebra are explicit choices.

```sh
shasum -a 256 -c SHA256SUMS
bash check.sh /Users/will/Developer/obelisk-v6
```

The included `check.log` records the fresh run, the complete statements of `Otherness.accounting` and `Otherness.Profiles.edge` and the three probe equivalences, together with every theorem's axiom report. The replay uses the existing v6 and Mathlib builds as dependencies. It does not promote any new result to the main wall.
