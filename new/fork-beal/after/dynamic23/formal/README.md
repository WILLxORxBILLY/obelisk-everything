# 23 · Exact width after synchronized contacts

[Contact](Contact.lean) · [Boundary](Boundary.lean) · [Width](Width.lean) · [Pin ledger](archive.json) · [Clean verification](source.log)

## The checked implication

Supply n independent copies of the [installed quota service](../../controller22/REPORT.md), allowing each copy to receive either AACBEBDDC or CBAAEBDDC in a block. At a paid hit, take the comparison of A with the product of A and the updated recipient. E is stationary and contributes no column. A block produces one vector of n readings per paid hit. Retain the span of those vectors across blocks. The next demand is its **rank increment** after a further legal block.

[Contact.lean](Contact.lean) imports the historical [ForceDictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f7c6fc1923667eb9f6220ed490b0656221150e32/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean). The kernel checks both nine-event lists in `valid`. At each event it verifies the actual comparison, the next profile from `turnProfile`, and at a paid hit the complete eight coordinates of `produceProfile` and the readout under `pairD`. The supplied post-hit grades, product masks and bits in `localTrace` are candidate witnesses verified against these operations. The starting profile is 128. E has negative guard and the proof inserts a silent zero at that tick. The first four events of each list end at grade 163. The first list starts with A, the second with C. Their first product masks are 128 and 0 respectively.

For the vector x of lane choices, where one means the first list, `block` gives the columns
$$x,\ \mathbf1,\ \mathbf1+x,\ \mathbf1,\ 0,\ 0,\ \mathbf1,\ 0,\ \mathbf1.$$
The first zero is E padding. Thus `packet_eq` proves that their span is precisely the span of the all-ones vector and x. These are actual columns, with no assumed input matrix.

[Boundary.lean](Boundary.lean) proves reachability and necessity. With $n,k\ge1$ and $k\ge n-1$, the possible boundaries after k blocks are **all subspaces containing the all-ones vector**. For the converse, intersect the proposed W with the kernel of coordinate zero. Its dimension is at most $n-1$ because W contains the ones vector. Use a basis padded with zero columns as the k legal choices. Every vector in W differs from one in that kernel by a scalar multiple of the all-ones vector. This is `all_boundaries`.

On a reachable boundary W another block with choice x gives $W+\langle x\rangle$. Its gain is zero precisely when x belongs to W and one otherwise. Since all choices are legal, equality of future block gains is equality of W. The update depends only on W and x, giving closure under iteration. The theorem `force_iff` specializes the [archived recovery test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f7c6fc1923667eb9f6220ed490b0656221150e32/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean) to any record r. It recovers the entire next-gain function if and only if it recovers the boundary.

[Width.lean](Width.lean) gives the quantitative consequence. Put $n=p+q+1$. After taking differences from the first coordinate, partition the remaining coordinates into p and q entries. For each binary p by q matrix A, impose the relation that the last q differences equal the first p differences multiplied by A. The resulting subspace contains the ones vector. The row test `row_iff` recovers each row of A by setting the first coordinate to zero and the p differences to one basis vector. Distinct matrices give distinct attainable boundaries. Therefore any finite record meeting the gain demand contains at least $2^{pq}$ symbols. With p and q balanced, the fixed-width price is at least $\lfloor(n-1)^2/4\rfloor$ bits. The matrices index witnesses in the proof of a lower bound. They are never offered as native observations.

## Verification and limits

The [verifier](verify.py) uses Lean 4.36.0 and mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. From this directory, with absolute paths to a repository containing Report 22 and to a built mathlib checkout, run

```bash
set -eo pipefail
python3 -IB verify.py "$REPO" "$M" | diff -u source.log -
```

This variant builds all 20 pinned archived modules from source in dependency order, then rebuilds and reimports the three new modules. The logs [Contact](Contact.log), [Boundary](Boundary.log) and [Width](Width.log) contain all 19 dependency reports. The verifier checks the logs and allows only propositional extensionality, classical choice and quotient soundness. With `O` set to a separate cache containing matching sources and compiled dependencies, an additional replay checks all 20 source hashes and rebuilds just the three new modules. This faster variant relies on the supplied compiled objects.

```bash
python3 -IB verify.py "$REPO" "$M" "$O" | diff -u rebuild.log -
```

Lean checks the local events and the stated one-comparison boundary service. The full quota and signed-history enumeration is checked separately. Synchronized lane choices, repeated blocks, and formation of the joint observation are explicit interface conditions. The rank and existence arguments use mathematical submodules. They do not constitute the bit-level transducer or its gate-price proof. No scheduler, provenance claim, standard complexity separation or physical realization follows.
