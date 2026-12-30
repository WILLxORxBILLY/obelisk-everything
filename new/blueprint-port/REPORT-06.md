# Report 06 · What must survive a shared boundary?

**Obelisk • December 21 Blueprint • Certified reversible allocation**

[Offline atlas](visual/index.html) · [Provenance](evidence/peers.tsv) · [Reproduce](REPLAY.md) · [Verification](evidence/verification.log) · [Report 05](../blueprint-one/REPORT-05.md)

## 1. The result in one experiment

Let two ends report only whether they differ. If the only subsequent action flips them together, the comparison is a complete live state. Four presentations reduce to two. The inverse restores that comparison. Permit one more action, resetting the right end. The next comparison now reveals the old left bit, and together the two answers recover both old bits. Four states are forced. The reset itself has two sources per image, so a single saved digit makes it reversible when the call is known.

This is a test on **current obligations**. Merely having used two ends once adds no state. Neither an old operand nor the identity of the expression that once carried it is available by default. Conversely a join from actually distinct live states has to pay for restoring them. Forgetting a coordinate before such a required inverse changes the problem. [06B §1](COMPILER.md) proves both directions and states the exact domain assumptions.

![Current observations and legal calls determine the executable boundary](visual/pipeline.svg)

## 2. The compiler theorem

For distinguishable modes with affine, surjective residual maps, the code computes observable rows by following all legal continuations backwards. Only the surviving independent rows enter the type widths. The controller then needs one capacity variable per mode, even when individual labels have different possible histories. Uniform incoming fibre size makes this exact. A chart derived from the actual map implements dispatch and undo. On other domains refine the types or use explicit residuals. There is no universal efficient refinement claim.

For a feedback component explore from each mode until an internal letter is missing or two arrivals at one destination require different letters. Denote the largest such depth by $h$. A saturated component instead has a primitive balance vector or an immediate impossibility certificate. For a nonsaturated component with $s$ types the least integer allocation is at most $s h 2^{h-1}$ strict sweeps from the verified real ceiling, independently of the size of any arriving integer load. Thus logarithmic escape depth gives a **polynomial bit algorithm for exact allocation** with a polynomial-time rational LP solver. The supplied exact simplex implementation certifies its answers without a worst-case polynomial pivot guarantee.

When full closure is expensive, failed rows alone receive a unit of extra LP slack. [06B §§4–6](COMPILER.md) gives the checked lower and upper interval, and a compositional bound. Local excess measured in units of the certified lower vector **adds along a dependency path**. Parallel paths take a maximum. One such unit on every path suffices for at most one extra packed live bit. This can work with large components and arbitrarily many parallel interfaces. The compiler also checks the tighter instance-specific sum. Every feasible upper runs the exact same operations, observations and inverse protocol.

| 26-type feedback component plus external modes | Certified minimum possible codes, lower bound | Executable codes | Packed bit interval |
|---|---:|---:|---:|
| Mark failed rows only | 31,557,943,296 | 94,472,503,296 | 35–37 |
| 35 strict sweeps | 35,299,262,464 | 94,472,503,296 | 36–37 |
| 167 strict sweeps | 47,278,194,688 | 47,278,194,688 | 36 |

[Exact certificates](evidence/allocations.jsonl) · [Independent arithmetic](evidence/audit.txt) · [Doubling schedule](evidence/dispatch.jsonl). The doubling search already certifies a one-bit gap at budget 32. The atlas shows an independently saved 35-sweep sample. The first improvement tightens the proof without changing a single executable code. Strict sweeps count improving rounds in the final solve. Repeated dispatch attempts, tableau work, chart construction and digit histories are additional costs.

## 3. Shared compared with independent

Take two readable $b$-bit presentations and one legal erasure to a terminal. A true diagonal has $2^b$ inputs. Two independent ends have $2^{2b}$. For $B=b$ or $2b$ respectively, each arriving label costs one code and the terminal needs $2^{B-1}$ copies to invert with one saved digit. The packed optimum is $B+1$ bits. There is one known input so no input log is needed. The phase is in that range already. At $b=1024$ the same two-type compiler obtains **1,025 versus 2,049 live bits**. The difference comes from the declared domain of present values. Neither computation allocates a vector indexed by all those values.

![Exact packed widths on the same payload axis](visual/bits.svg)

A different question concerns which pairs of histories occur. One shared occurrence with two possible values yields two diagonal entries, one each. Two independent binary draws give four joint entries. Two separate lists of two occurrences with matching marginals and a promised common index still allow diagonal or opposite alignments if the alignment is missing. Reading or conditioning on one end distinguishes these laws through the other. No implicit pairing of list positions is safe. The [atlas](visual/index.html#support) lets both legal multiplicity and mass vary. A surviving count with zero weight can destroy a Force conclusion. Neither that ledger nor a compatible joint table chooses an action.

## 4. Sharp local-to-global thresholds

For a complete family of consistent nonnegative integer counts on all subsets through depth $d$, call the common total $k$. For $2\le d<n$ the following statements concern finite alphabets.

1. **Existence is automatic below $d$.** Already at $k=d$ every $d$-face on $d+1$ bits can demand exactly one 1 and forbid every global word. For every larger total there are also nonextendible families.
2. **Decision and reconstruction are polynomial below $2^d$ in the explicit table input.** There is at most one population there. Reconstruct a light pinned slice recursively and subtract its forced predictions even on faces omitting the pin. A negative residual certifies impossibility. At equality the two parity populations of $d+1$ bits agree on every proper face.
3. **One support witness can require much less.** At depth $r+j$, $0<k<r\,2^j$ suffices for a word respecting all local tests through arity $r$. For one spare level both pairs and triples have exact first failure at six, over unrestricted finite alphabets. For pairs at every depth the improved bound is $0<k<2\cdot3^{d-2}$ by pinning a three-valued or larger domain first. Binary pair constraints at depth three always have a witness by direct extension. For $r\ge4$ the bound also includes equality $k=2r$ at one spare level. The optimal threshold for general positive spare depth remains open.
4. **Tree cover.** Given whole bag counts, separator equality is necessary and sufficient to assemble a population. The joint population is unique iff every occupied separator cell on every cut has a deterministic entire side in one assembled population. Adjacent bags alone can miss a dependence between distant exteriors.

[06A proofs](GLUE.md) · [Lean scope](lean/README.md) · [Reconstruction](glue.py). These are integer count statements. They neither identify missing weights nor manufacture an independent product law.

![The parity ambiguity is attained](visual/trade.svg)

## 5. Small separators have two separate costs

[06C](WIDTH.md) proves NP-completeness of exact designated-copy, total-copy and packed-bit thresholds already at **incidence treewidth two**, simultaneously with state treewidth two, maximum three incoming sources, two actual letters and optimal radix two. All required labels are visible. A two-terminal rounding chain makes a low binary prefix affect a return load of exponentially long period. The hardness proof uses its full composition and a separately priced packing chain. It does not rely on the period alone. The physical check covers 4,220 labels, 18,816 signed clause tests and 61,836 inverse checks across the different controls. Incidence forests allow direct exact topological rounding.

This sharpens Report 05 for exact thresholds. The gap here also excludes a total-copy FPTAS unless P = NP. It does **not** settle the one-extra-bit question restricted to width two. For the unrestricted problem [05A](../blueprint-one/GAP.md) continues to apply. Small incidence width controls adjacency. A capacity separator may carry exponentially many integer possibilities even through one variable. A bounded product of certified domains per primal bag gives an exact dynamic program. A short escape depth gives another route even when those domains look large.

## 6. Cross-checks against the other sessions

* [Hidden-return 05 §6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dcd1993726f921cad8560bde32c37d4b58d6caa3/new/hidden-return/05/REPORT-05.md) prescribes pair correlation $-1/(m-1)$ on odd $m$ signs. Even a positive semidefinite matrix and consistent proper laws miss the impossible mean square zero of an odd sum. Our whole-population result needs integer totals below its threshold. Clearing denominators can exceed it. [Hidden-return 06 §10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dcd1993726f921cad8560bde32c37d4b58d6caa3/new/hidden-return/06/REPORT-06.md) justifies products of scripts on separate conditionally independent tables. Two calls on one retained point contribute their joint likelihood.
* [Observer 05 §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d08ea2506816c232b3804ca09a6a540cd9decef/new/observer-composition/REPORT-05.md) conditions the product of the signs at address zero across a finite batch. Every proper subbatch is unchanged, yet the two full laws are disjoint. Projecting to those signs yields exactly our equality case $k=2^{N-1},d=N-1$. [Observer 06 §§1,6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d08ea2506816c232b3804ca09a6a540cd9decef/new/observer-composition/REPORT-06.md) separates continuing owners from the answer at an interaction. A cancelled port is retained only if its availability or comparison can still be asked. An affine coordinate is admissible here only as a function of a current permitted domain.
* [OBL exclusion, bb9e254a](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bb9e254a865668c5d689368d0abd08866769f5c9/new/fork-beal/after/exclusion/REPORT.md) concerns forced conflict batches for a **hidden** table. Our rows are explicitly disclosed. Its [packed proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bb9e254a865668c5d689368d0abd08866769f5c9/new/fork-beal/after/exclusion/PACKED.md) gives at least $Q+1$ accepted certificates by lowering prefixes of a delay chain in the earlier binary image, even at optimal packed width. This is why we keep bit equality, vector equality and mere feasibility separate.

## 7. What actually ran

The [replay log](evidence/verification.log) covers strict Lean proofs of the table core, raw and adjusted native evidence for 16 judgments, Rust chart inversion and expansion comparisons, selective LP pricing, an infeasible saturated component, tamper checks and offline interactions across six viewport widths. The inherited missing-import issue and the distinct scope of the mathematical proofs are documented in [REPLAY.md](REPLAY.md). No primitive, selector, original evaluator or foundational file was changed. The new programs are standalone controls and a separate compiler library.
