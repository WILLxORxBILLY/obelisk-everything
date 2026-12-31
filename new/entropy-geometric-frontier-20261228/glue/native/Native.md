# Which cells can the existing words produce?

[Report 28](../README.md) · [Native program](Incidence.obl) · [Raw replay](physical.py) · [Results](physical.log)

## 1. Exact availability on the retained record

Apply [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) to the attained inputs of one preparation. For a requested mixed cell $C$ and answer bit $Y$ (one means minus), the two output queries are membership in $C$ and membership in the outside minus set. A grouping is available from a joint binary record exactly when every fibre lies in a single output class, provided finite Boolean construction with constants and controlled placement is admitted as in [F17](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md). In particular, knowing $Y$ separately is unnecessary inside $C$.

Necessity follows since any calculation on equal inputs agrees. For sufficiency form each needed attained pattern by multiplying its literals with `change` and sum disjoint patterns by `other`. Without a constant, each requested output bit must additionally vanish on the all-zero pattern if attained. This suffices by extending the truth table by zero there and expanding in square-free monomials. If labels can be recoded, the class containing that pattern can receive the zero code. Flat incidence flags retained individually already allow sums of chosen flags. Passive totals need not disclose them.

These hypotheses matter operationally. On an alternating plane with $B(a,b)=1$ the [F18 turn](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) gives
$$
 T_{ra}(s b)=s b+rs\,a.
$$
A comparison with $b$ reads the product. Retaining the actor allows exact undo. This uses two **live** inputs placed in the indicated directions. A fixed word on a single profile with affine initial coding and affine readings cannot compute $rs$ on the four input pairs, since it preserves their vanishing sum. The program verifies both the action and the cancellation failure. The [installed four-slide comparison](../../mass/native/Native.md) supplies $Y$ on active words by two fixed turns and address comparison after the requested advance. Flat signs are read separately. Neither Boolean grouping nor turn composition selects the advance, pairs independent preparations or requires any crossing.

## 2. Exact price of a mixed cell

Grant the 294 mutually exclusive name indicators and $Y$. For one fixed setting choose two name predicates $U,V$, selecting the desired plus and minus outcomes respectively. A name may belong to both. Use binary addition. The output bits are
$$
 M=U+YU+YV,\qquad N=Y+YV .
$$
They encode mixed, outside minus and outside plus as $10,01,00$. Every permutation of three distinct binary codewords is affine on their plane. The cost below is unchanged by such recoding.

Under [F11 shared products](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md) the exact cost for any list of settings at one delay is the rank of **all** their $U,V$ restrictions to the eight active names, modulo the constant vector. Indeed $YW$ is linear in the named inputs on flat cells. On active names its within-name differences are the eight bits of $W$. In the initial affine span all these differences agree. Thus $YW$ belongs to that span precisely for constant active restriction. Each supplied output pair recovers $YV=N+Y$ and $YU=M+U+YV$. Each product can enlarge the span by at most one. Multiplying $Y$ by a basis of selected name predicates attains the bound.

At each delay the joint atoms number 277 positive and 25 negative. Among all 6,925 opposite pairs, 4,573 cost zero, 2,296 cost one and 56 cost two. The cost counts distinct active names touched by that pair. For example selecting address 0 plus and address 1 minus costs two. The entire list costs **seven** shared products. A single programmable device with independently disclosed flags $U,V$ and $Y$ takes two products on the full eight-row domain, since $YU,YV$ are independent modulo affine functions. This excludes preparing the flags from a program identifier. The static list and the programmable interface have different inputs.

## 3. How much of the original packet must be disclosed?

**Complete indicator bank.** Let the joint inputs and unit span $d$ binary dimensions and distinguish $n$ attained patterns. The exact number of shared products for all pattern indicators is $n-d$. The rank bound is necessary. While the span is proper, two of its elements have a product outside it, since otherwise it would contain every minterm. Each such product adds one dimension. A list of opposite pairs incident to every pattern already requires all these indicators when $Y$ is supplied. The selected negative endpoint is $N+Y$, and adding $M$ gives the positive endpoint.

One name with one sign cannot select an individual active raw word. Each active joint atom contains 256 of them. Joint delayed readings on the **same** start separate the phases since the four-slide trace has full period. The [exact check](physical.py) reconstructs the [4,382 rows](../../signed/atlas/partition1.csv) and [trace](../../cycle/winner.txt). With name indicators supplied, the rank at one delay is 295. With all delay bits it is 552. The active translate rank over the binary field is 259, including constants, by [Report 27](../../mass/Ambiguity.md). Flat restrictions are already known.

* To return every delay's own pair settings together, the required span has dimension $286+8\cdot259=2358$. Each active address requires the translated span separately. Multiplying a basis of 258 nonconstant directions by seven address flags suffices since the eighth follows by subtraction. The exact cost is **1,806**.
* To return **raw** atom indicators and thus every pair setting on raw words takes $4382-552=3830$ products. The checker constructs the missing 253 phase monomials and splits 511 nonconstant monomials by seven address flags. This requires common-input access to the columns, well beyond independent delay statistics.

With only an injective nine-bit name code, the code and unit have rank ten, so building every name flag alone costs 284. With one answer the rank is eleven and all joint indicators cost 291. With all delays the rank is 269. Indeed the 259-dimensional delay span meets the name functions only in multiples of the active indicator. A combination constant on active phases uses an even number of translates by their common highest Pascal coefficient, so vanishes on flats. The active indicator belongs to this span but cannot be affine on nine-bit codes, since 286 flat codes exceed half the cube. Complete the name bank using that indicator and the code in 283 products, then use the preceding constructions. The two all-delay costs become **2,089** and **4,113**. These costs begin after the indicated readings are available.

## 4. Lost distinctions and checks

A reversible refinement at one fixed opposite-pair setting must distinguish the largest output fibre privately. With 302 joint atoms its three sizes are $(2,276,24)$ in order mixed, outside plus, outside minus. This takes 276 private values, or nine bits. For a pair of individual raw words the sizes are $(2,2316,2064)$, requiring 2,316 values or twelve bits. Numbering inside each fibre attains these bounds for injective coding. They count total side information, which can already be present if the source is kept.

Separate address and phase laws fail even on four changed words. Start at the count. In units of $1/150528$, take addresses 0 and 1 and phases 5 and 0 (raw codes 101 and 164, opposite answers). Increase the two diagonal weights by one half and decrease the others by one half. Both marginals survive, including the complete unaddressed response law. Pool address 0 plus with address 1 minus. At delay zero the folded area divided by $\pi$ changes from $512/150528$ to $513/150528$. This alternative relaxes conditional sign fairness. Any nonzero variation preserving both marginals needs at least two entries in every used row and column.

Run `bash verify.sh` here for the portable control or `bash verify.sh --full` with [native preparation](../../native/README.md#reproducing-the-checks). The [historical evaluator](native.log) accepts 37 judgments, with all 37 isolated reversals failing exactly where expected. [Independent replay](independent.log) agrees on 37 without skips. Historical `certify` exits 2 at the missing `StandardComplexity` import. Lean accepts the scratch copy dropping only that unused import. The general span arguments above are written proofs.
