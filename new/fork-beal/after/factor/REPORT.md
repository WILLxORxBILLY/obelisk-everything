# Report 09 · Find a witness by changing the order of the gates

[Interactive atlas](atlas.html) · [Proof and replay index](README.md) · [Exact explorer data](atlas.json) · [Report 08](../propose/REPORT.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0846f4d1ea2522aa6a3f96d6ddba6b2624c3fa68)

**Result.** A deterministic algorithm can construct a complete witness on a uniform class of disclosed circuits that escapes both raw low-degree testing and compressed search in every fixed raw order. The key is to use a computed guard to regroup the factors, keeping the input assignments that actually realize their answers. On a stronger example, even giving the algorithm a large collection of affine readings first leaves **every** consistent transcript outside the single-split method. A modular weight guard already in the source suffices. The result separates two construction methods on fully specified circuits. Uniform synthesis for arbitrary syntax remains open.

## 1. What the original question asks

The [source ledger](../../PROVENANCE.md) distinguishes historical claims from recovered declarations and independent reconstructions. In the December 21 transfer, T04 B0013 and G00557 quantify over every fixed positive prefix length and every finite panel of polynomial-time questions on the **entire encoding**. The reported full-cube condition asks for one attained record supporting every answer word, with infinitely many formulas per word in the strengthened version. Each formula has exactly one extendible prefix. Completions below it may vary. [T03 and T04](../../FORK-READING.md) also distinguish the sharp finite block theorem from this uniform problem. Nothing here infers a separation from the proposed characterization.

The [independently reconstructed word-cube argument](../../Cube.lean) from G00551 says that a first nonzero binary product moment on a set of coordinates, with every proper submoment zero, gives odd cell sums for every assignment there. Use a record indicator to obtain actual support. Arbitrary occurrence does not imply odd multiplicity. On the history example below the full cube appears over **witness coordinates inside one label**. Such a cube has no implication of unbounded label ambiguity.

In the shared bank, constant one and XOR combinations of available wires are free. Each [change](../../Algorithm.lean) pays for one binary product with unrestricted subsequent reuse. The disjoint block theorem [reconstructed here](../../Blocks.lean) charges the used conjunction blocks of width $r$ at $r-1$ apiece. This gives the cost of forming those specified block outputs, and an upper bound for forming their XOR. The [protected cost argument](../../Protected.lean) adds a denominator exponent only with the protected output lower bound and an odd signed numerator on the required fixed independent slice. Neither lower bound automatically applies to selecting a single seed. A branch selector, a scan of the gate list and Gaussian elimination have ordinary execution costs throughout this report.

## 2. Synthesis theorem

[Proof and clocks](COMPILE.md) · [Executable compiler](linear.py) · [Row invariant](Rep.lean) · [Cut plate](figures/rank.png)

For each gate, represent its answers by a sequence of binary matrices indexed by the next input bit. Compress by testing actual prefixes against a basis of actual suffixes. The minimum internal dimensions are the binary ranks across those cuts. If one passes the rank budget, the procedure can exhibit a larger nonsingular minor at that gate. Otherwise it extracts a real witness whenever one exists. It decides sparse restrictions too. The same principle works on a tree.

There are three ways into the theorem.

1. Compile gates in a prescribed order and verify rank as they are built. An unrestricted number of reused products is allowed.
2. Expand each paid product into two affine operands in raw bits and earlier paid values. Whenever a new raw direction appears, use the corresponding operand value as a coordinate. With only $k$ products lacking a new direction the method has degree at most $k+1$ **in the registers at a cut with future choices fixed**. For fixed $k$ this is polynomial even for unbounded raw degree. The change of coordinates is invertible.
3. Test one part of the input with the explicit bounded-degree sign generator and compile the remaining part. A minorant for each fixed assignment of the remaining part suffices with inverse-polynomial mean averaged over both parts. Only one of polynomially many uniformly generated routes must work. [§1.3](COMPILE.md) proves strict enlargement over the two raw methods taken separately.

### A general syntax test for changing the order

Here is a sufficient rule for **discovering** schedules. It is an algorithmic test of an existing circuit, with no change to its semantics. Recognize the following layout by comparing gate lists to the declared Boolean macros, including the indicated input identities.

* A common selector has polynomially many values. Each branch uses a guard for its value and an output test. For that branch both tests are computed from local events and their aggregates. Aggregate registers are commutative monoid folds with explicit polynomial-size tables or polynomial-time updates, with **joint** state count polynomial. Examples include several modular sums and a parity. Local events are ordinary circuits on specified input positions. A separate final test may operate on the registers.
* In each branch separately, collect the raw supports of the local events **including those of the selector**. Join positions that occur together in any such event. Require each resulting connected component to have at most $C\log_2 H$ positions for fixed $C$. A disjunction of explicitly guarded predicates works as well. There need be no common partition across branches.

Make the components by graph traversal, order them by their least position and enumerate local assignments only inside a single component at a time. For each reachable joint state retain one real prefix. Append each component assignment, update all registers, and retain one predecessor and the local assignment for each reachable next state. Induction on components gives exact reachability because each future update uses only the retained state and unprocessed coordinates. Commutativity permits the reordering. With $a$ components, $b$ states and largest component size $w$, at most $ab2^w$ transitions per branch are tried, each with polynomial work. Follow predecessor pointers back and re-evaluate the source. This gives a second direct extraction algorithm. One can also compile the reordered routes by Theorem 1 since a wire can be evaluated by keeping the registers, one component and one saved bit. Larger components are permitted whenever the gatewise compiler itself succeeds. The guard may be a global function of the inputs. Treating the entire guard as one local event would lose this guarantee.

No branch is required to be dense. If a candidate ordering fails, its failure certifies a limitation of that ordering. It does not tell us whether a witness exists.

## 3. Why this reaches further

[Single-split lower bound and construction](SWITCH.md) · [Affine preprocessing theorem](PARITY.md) · [Uniform builder](family.py) · [Grid proof](Grid.lean) · [Plate](figures/parity.png)

Use an exact-half family on $n$ data bits and one extra bit. The enable bit is the XOR of the extra bit, a generalized inner product on aligned blocks and a modular event on a matching. Hamming weight chooses a shift. Every shift maps whole blocks to whole blocks. Once the guard is known, components contain at most two blocks. Thus the syntax test works. The simple extra bit also makes an independent shortcut possible on this family. The proof concerns the methods.

Try instead **any single split** between low-degree testing and raw rank compilation.

* With too few data bits on the compiled side, many entire product blocks remain in the test. Even after incorporating the selector and matching phases, the enabled sign has negligible correlation with every fixed-degree sign. This rules out all the allowed signed minorants.
* With many compiled bits every order or tree cuts a large matching. Hold the weight guard fixed by complementing private companion bits. Three count residues reveal an invertible exponential matrix over the four-element field. The low-degree perturbation on this restricted grid is too small in binary rank to remove it.

**Stronger version.** A second parameter choice defeats the same strategy even after any consistent system of up to
$$
 t=\left\lfloor n/(64r(q^2+4^r))\right\rfloor
 =\Omega\!\left(H/((\log H)^7(\log\log H)^{13})\right)
$$
independent affine readings, potentially adaptive. Here $r$ is the block height and $q$ the length of the duplicated shift list in [§3.1](PARITY.md). Solve for any pivot positions and split the remaining free raw positions. Reserve at most one edge per independent reading **on each side** of the cut. Use these edges to keep pivot values constant without introducing any products across the cut. A cyclic weight estimate sets the desired selector. The matching grid survives in every transcript. This does not cover arbitrary linear remixing of the free positions or a solver constructing a different witness from the outset.

The [separate shift-graph obstruction](SHIFT.md) proves that exact suffix-support preservation alone can require $2^{\Omega(H/\log^2 H)}$ actual representatives in every raw ordering. That example also has an easy witness. The two obstructions use different families and quantify over different forms of compression.

## 4. What a completed witness settles

[Native section and failures](native/README.md) · [Circuit plate](figures/circuit.png) · [Port plate](figures/ports.png)

For the arbitrary dense search task, only enable matters. A successful seed permits evaluation of the payload and all original gates. For $D_m$ the legal input additionally has one common colour among $m+1$ on the enabled seeds. Excluding one wrong colour need not reveal a seed. A binary common bit need not reveal a complete assignment. On the tagged one-bit circuit CNF, a checked complete model includes the prefix, seed, constants and all gate wires. The verifier checks actual clauses. It establishes existence even on a sparse branch. It proves uniqueness of a label only with the corresponding promise or a separate exclusion of alternatives.

On the classes solved here one can return the recovered full model as a single degree-zero map of an unused tape, with success one. The work is in computing its coefficients from the syntax. [Report 08](../propose/TRACE.md) under $D_m$ permits much more, including blanking, a fixed number of unknown bounded-degree maps, logarithmic-rank errors, and inverse-polynomial total verified success with no frequent individual certificate. A general uniform construction under those premises would give deterministic dense seed search. Conversely search immediately gives such a proposal. Thus strict enlargement is proved relative to specified **raw construction methods**, not that existential condition.

On Report 08's growing disjoint family, processing a column at a time needs only the product so far, a block parity and a running parity. Every intermediate XOR macro can be evaluated with constant extra memory. The exact compiler works at constant rank. The [retention bound](../propose/TRACE.md) says that at any fixed degree, polynomial branch count and logarithmic error rank, preserving a fixed positive fraction of original data blocks on successes has negligible probability for the stated uniform starts. These facts coexist because synthesis can replace all the data. Preserving the exact union of passing seeds by guarded computation also puts no low-degree bound on the trace of a random retained seed.

## 5. Paid formation, preservation and historical access

[Source pins, proofs and exact history table](RESOURCES.md) · [Budget plate](figures/budget.png) · [History plate](figures/history.png)

Observer's realization criterion asks for a common legal code throughout each reading cell, stable under the supplied operations. Entropy's 258-product loader prices a particular chronological installation even where the phase is determined. Relational Origin's histories can have identical complete partial actions. The three results have different contracts.

* With the full actor alphabet and explicit action coordinates, a spelling of the target duration can be constructed by linear algebra. For an attained duration and effective prefix in the specified span, the exact universal remaining reserve is $0,2,4,r$ for dimensions $1,2,3,r\ge4$ respectively. This sharpens the earlier sufficient reserve under the stated hypotheses. Two plane words still have identical effects in all surrounding tests, yielding exponentially many histories by concatenation.
* On a tagged punctured product chain with $h$ historical bits and $p$ required nonlinear directions, let $k$ be additional stored bits beyond the raw chain inputs. With $e$ products before storage and $d'$ afterwards, exact reconstruction of the original model is possible **if and only if**
$$
 k\ge h,\qquad e+d'\ge p,\qquad k+d'\ge h+p .
$$
Erasing the historical bits before they can be read defeats every product budget when $h>0$. A replacement may set them all to zero. The common prefix costs nothing here.

These give explicit failures of interchangeability. Access to erased ancestors does not follow from the ability to pay for products. An executable section does not in general reconstruct the ancestor. A historical record can suffice for mathematical decoding while leaving expensive products to form.

## 6. What remains unresolved

[Proof map](figures/scope.png) · [Conditional oracle result and Fortnow source](../propose/ORACLES.md#3-what-a-relativizing-proof-would-buy)

The open step is a uniform way of finding useful guard decompositions, alternative coordinates or other verified proposals on **arbitrary** disclosed syntax. Expanding one branch per assignment, taking an unrestricted answer chart, assuming oracle access to erased histories or reading an off-promise exclusion reply would all bypass the necessary argument. General gates need not have the small components or low ranks used here. The guard rewrite inspects the actual Boolean operations. An arbitrary oracle gate has no supplied factorization. Nothing in these proofs establishes a general implication between exclusion parameters, resolves Fortnow's question, or separates complexity classes.
