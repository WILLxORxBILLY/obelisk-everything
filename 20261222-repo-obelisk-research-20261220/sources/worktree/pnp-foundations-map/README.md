# Obelisk and P versus NP
## Dependency map and evidence ledger

The program has two endpoints. The uniform endpoint is an equivalence. The circuit endpoint gives a sufficient condition for separation. Neither supplies the hard language or the uniform algorithm. The finite branches below test proposed implications. Their bounds do not accumulate into a percentage of the problem solved.

### 1 · A distinction becomes a question

[Recovered original exchanges](../pnp-resume-01a29159/orthogonality/README.md) · [Logical map](../whole-29078/logic.md) · [Fibre theorem](../../obelisk-v7/core/Obelisk/Recovery.lean)

Take possible cases X, observations R and desired answer b. A decoder on attained records exists iff R(x)=R(y) implies b(x)=b(y). Equivalently ker R ⊆ ker b. The choice of cases, readers and target is part of the theorem. Under XOR comparison, labels and their simultaneous complement have identical differences. An anchor supplies orientation. Deriving entropy from the disagreement law alone cannot tell us which orientation occurred.

The [witness work](../witness-scalar/Reduction.md) concerns a completed, separating alternating comparison algebra. There a positive pair splits off a binary cell and the remaining orthogonal complement can be examined recursively. A signed crossing has a direct Boolean realization. The geometric completion and availability of physical moves have separate premises. The circuit complexity reduction uses the Boolean operations.

### 2 · Three exact tests for determination

* [Perp](../minimum-recovery/perp/Perp.lean) takes a question family S to the pairs it cannot distinguish. The double perpendicular returns all questions respecting those identifications.
* [Calculus](../minimum-recovery/calculus/Calculus.lean#L103) gives finite completeness for constants, available reads, XOR and change. [Infinite support](../minimum-recovery/calculus/Limit.lean) explains the restriction. A single spike can escape any finite list of coordinate reads.
* [Panel entropy](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L29) selects fair pairs with opposite target labels. Conditional entropy is exactly one bit for a collision and zero for separation. The worst value is the failure indicator. In [sign entropy](../../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L16), zero correlation means balanced disagreement instead. Orthogonality to (1,1) and to (1,−1) have opposite implications on a pair.

[Critical binary exponential](../minimum-recovery/critical-cover/Saturation.lean#L87). For XOR-closed markings of required distinctions, a minimum d-bit cover must use all 2^d−1 nonzero difference words. A missing word would permit quotienting out its direction. On opposite-target pairs this is a recovery theorem. The exponential counts reports. In continuation problems 2^d can count states. The 64 to 128 Walsh threshold in the HC₄ study is a third statement about integer divisibility. None is implicitly a gate count.

### 3 · The uniform endpoint

[Machine definitions](../fundamental-9d56c052/lean/StandardComplexity.lean#L346) · [Asymptotic escape](../minimum-recovery/asymptotic/Asymptotic.lean#L55) · [Machine-class theorems](../fundamental-9d56c052/lean/StandardComplexity.lean#L1415) · [Saved declaration audit](../pnp-resume-01a29159/orthogonality/audit.log)

Let P⊥∞ contain sequences of input pairs on which each fixed P question eventually agrees. The starting index can depend on the question. The uniform theorem is

    P ≠ NP  iff  ∃ L ∈ NP, ∃ (xᵢ,yᵢ) ∈ P⊥∞, ∀ i, L(xᵢ) ≠ L(yᵢ).

P is closed under finite Boolean derivations and admits an exhausting sequence of finite panels. Every fixed P question eventually belongs to every later panel. For a supplied NP-complete L, equality P=NP is equivalent to zero residual opposite-pair entropy at some stage. That stage consists of finitely many uniform machines working on all input lengths. The moving pair is essential. A fixed unequal pair can be distinguished by a fixed test. Finite experiments finding difficult pairs do not give the universal sequence.

### 4 · The price of building one answer

[Signed circuits](../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L124) · [PanelCost](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L84) · [Recursive dual](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L210)

A scalar crossing acts as an AND. Constants, XOR, prior wires and fan-out are free in this model. At width w allow an arbitrary free decoder of the w outputs. Minimize the worst-pair entropy over shared programs of budget s. Its value drops from one to zero exactly at J_w. At w=1 the decoder can only keep, complement or discard a bit, so J₁ equals AND cost. The adversarial pair can depend on the proposed program. No single pair has to fool all programs.

A failed affine readout may require a parity functional on many cases, since the raw inputs already separate points. The budget refutation quantifies over every next admissible product. For a nonaffine target the last-gate identity is

    C(f) = 1 + min C_joint(a,b,c) over all f=c XOR ab.

The three readings share one prefix. In the reverse direction a shortest circuit's last product must enter the readout, leaving the operands and the affine remainder available immediately before it. The minimum over all decompositions is essential.

### 5 · The shared-space criterion

[Inside.lean](../cycle-reuse-01a29159/Inside.lean#L75) · [Dimension argument](../cycle-reuse-01a29159/THEOREM.md)

For a candidate final wire space W containing the raw affine space A, start at A and repeatedly span with products of currently available members that lie in W. Call the result B∞(W). The written dimension argument gives

    C(f) = min dim(W/A) over W with f ∈ B∞(W).

The Lean component proves generation, least closure and common realization of finite lists. The dimension argument chooses independent new products round by round. A circuit supplies the converse by spanning its actual wires. Algebraically, B∞ is contractive and right adjoint to the inclusion of generated spaces. The logical double perpendicular is extensive. These are two different closure questions. Every Boolean answer is determined by the raw input, yet most are not affine in it.

The simultaneous square-free cubic study gives costs 2, 5, 12, 22 on 3 through 6 inputs. For overhead h beyond the number of requested cubics it gives n ≤ 4·3^(h−1). This is a growing overhead on a growing output list, not a scalar lower bound.

### 6 · The two formal connections to standard complexity

[Force switch](../inevitability/Inevitable.lean#L72) · [Probe repair theorem](../completeness-pnp-cycle2/p5-standard-complexity-bridge/UnifiedComplexityDuality.lean#L1710) · [Circuit compilation](../completeness-pnp-cycle2/p5-standard-complexity-bridge/REPORT.md) · [Cycle 7 implication](../pnp-cycle7/StandaloneComplexityBridge.lean#L1255)

The switch separates existence of some completion from a forced relation over completions. The repair theorem counts satisfying assignments through resolving masks at the designated budget. Its asymptotic equivalence assumes NP-completeness for the decoded language. Neither counting equality nor existence of a witness prices the decision procedure.

The machine simulation puts P inside P/poly and gives a polynomial scalar budget for every P/poly language. Consequently a single NP language whose scalar cost exceeds every polynomial bound at some lengths would be outside P/poly and separate P from NP. This is stronger than required. The converse is not established. A length-dependent advice bit can have zero gates at each length, and the class of all such advice sequences defeats countable exhaustion. See [nonuniform obstruction](../fundamental-9d56c052/lean/StandardComplexity.lean#L1468).

### 7 · Cycles and the obstructions they located

| Work | Earned conclusion | Limit or correction |
|---|---|---|
| [2](../completeness-pnp-cycle2/p1-multicut-reuse/REPORT.md) | Many balanced cuts each require crossings. Total incidence divided by maximum reuse bounds distinct gates. | A useful bound on reuse is an extra hypothesis. |
| [3](../pnp-cycle3/REPORT.md) and [4](../pnp-cycle4/REPORT.md) | Large spaces of query slices force restricted mixing-depth bounds. A stronger embedding forces a cost linear in input size per specified cut. | At greater mixing depth the monomial space grows. The cut multiplicity factor remains. |
| [5](../pnp-cycle5/REPORT.md) and [6](../pnp-cycle6/REPORT.md) | One crossing can serve 922 of 924 balanced cuts. Shared lift tests constrain one common representation, including XORs of tests. | Summing local bills overcounts. Single-layer rank has an ambient dimension ceiling. |
| [7](../pnp-cycle7/REPORT.md) and [8](../pnp-cycle8/REPORT.md) | Joint repair becomes a coloring problem. First-touch elimination and suffix projections legitimately charge certain gates. | Vector obligations, hard residuals selected by counting, and conditional dispersers have different hypotheses from one explicit NP decision. |
| [9](../pnp-cycle9/REPORT.md) and [10](../pnp-cycle10/REPORT.md) | On a fixed execution fibre only the remaining gates can add new dimensions. Global Walsh divisibility survives arbitrary fan-out. | Constant-factor volume loss gives a linear ceiling. The scalar divisibility test becomes vacuous at s≥n. The [suffix repair](../cycle-reuse-01a29159/Suffix.lean#L210) replaces an overly strong deletion premise. The concrete DAG conversion is separate. |
| [11](../pnp-cycle11/REPORT.md), [12](../pnp-cycle12/REPORT.md), [13](../pnp-cycle13/REPORT.md) | Finite orbit slack audits and restrictions on HC₄ gate profiles. | Orbit 9222 and HC₄ are different targets. Enumeration assumes a valid normalization and rank floor. |
| [14](../pnp-cycle14/REPORT.md), [15](../pnp-cycle15/REPORT.md), [16](../pnp-cycle16/REPORT.md) | Divided squares, acyclicity, annihilator constraints and wire order narrow finite cases. | Each bound must apply to a hypothetical circuit through explicit hypotheses. |
| [17](../pnp-cycle17/HC4D0Cycle17.lean#L1399) and [18](../pnp-cycle18/HC4D0Cycle18.lean#L1006) | Filtered profiles are exhausted. | [Isolation audit](../pnp-resume-01a29159/README.md) shows the final list theorem does not prove the required circuit implications. The d=1 and d=2 cases also remain distinct. |

Two controls matter throughout. [Broadcast](../multi-cut-complexity/full-chain/REPORT.md) separates one AND for the answer, 18 retained bits and 152 ANDs for a simultaneous output. [Conjunction elimination](../multi-cut-complexity/REPORT.md) proves exact additivity for g(y) XOR a fresh t-variable conjunction. Its proof deletes t−1 gates on one nested path and leaves g. The difference is whether the argument charges distinct operations of the same computation.

### 8 · HC₄ as a finite test

[Lower bound](../multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L1403) · [Fourteen-product construction](../../obelisk-frontier/lanes/hcfour/HC4Fourteen.lean#L114) · [Prefix restriction](../hc4-one-01a29159/README.md)

The target is the parity of six directed cycle monomials on twelve bits. The interval is 9–14. The historical eight-product prefix needs six more. The argument does not constrain circuits avoiding the prefix. The [five-vertex study](../multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md) gives a written and computational lower bound of 16. Neither finite result establishes an NP-complete family.

* [Rank cuts](../hc4-frontier-cut/README.md). An eight-product impostor passes all 263,424 coordinate rank tests and all Walsh comparisons modulo 64. It misses 1,936 decisions.
* [Cubic mixing](../hc4-cubic-mixing/README.md). Seven products reproduce all fixed-split cubic terms. A 16-input witness rules out finishing one such prefix in two more gates. The 18 changing coordinate families force agreement modulo degree two.
* [Residual identification](../hc4-residual-audit/README.md). Under that slice test 157 Walsh residues modulo 128 identify the answer. The 78 equations constrain the same function. They are not 78 independently forced gates.
* [Repair](../hc4-native-repair/README.md) and [two-reading fix](../hc4-clever-fix/README.md). Six readings can identify the 64 shifts. Fourteen fixed raw readings give every parity a two-reading path. The reference H and access to those probes are supplied.
* [Compilation](../hc4-obl-compose/README.md). Eighteen slots allow permutation closure under the six specified turns. The generic emitter preserved answers but altered support on 42 decisions. Explicit pair wiring restored the access contract. 18 slots are not 18 independent bits.

### 9 · What the linked recovery session adds

[Witness and occurrence](../hc4-thread-crosswalk/README.md) · [Source experiment](../missing-29078/Read.md) · [Selection](../participation-trace/selector/README.md)

The ninth participant is representable as A+G+E+F, yet admitting it changes the full permitted menu on 48 of 72 matched states. A derived expression can have an operational effect without raising comparison rank. The input roster and permission to act matter. Recovering the whole menu, choosing any permissible act, triggering an occurrence and deciding existence are four different specifications. To charge any of these obligations to a Boolean decider requires a proof it cannot bypass that obligation.

### 10 · Open implications

1. Uniform separation needs one NP language and a moving opposite pair eventually invisible to each fixed P decision. Equality needs a uniform polynomial decider for a complete language. The equivalences alone choose neither.
2. The circuit route needs an explicit growing NP decision family and a bound against every shared construction beyond every polynomial. The fixed HC₄ calculation is neither necessary nor sufficient.
3. The scalar route must survive every last-gate decomposition, every candidate generable space and unrestricted fan-out. A preselected vector, menu, schedule, decoder or observation budget cannot be silently required of the decider.
4. Any proposed transfer between computational models must account for input encoding, advice, access, output requirements, permitted operations and overhead. A behavioral equivalence does not guarantee cost preservation.

This is a source audit and synthesis of local proofs, reports and prior experiments. The cycle reports and saved checks were not all independently recompiled for this map.
