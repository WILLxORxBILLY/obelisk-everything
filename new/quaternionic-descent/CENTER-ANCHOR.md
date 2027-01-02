# Two anchored character tests acquire the joint center

[Native replay](center_anchor.obl) · [Schedule, inverse and witnesses](center_anchor.py) · [Canonical U01](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad58868817c2bf97a8beebff2210c243b4f2ea06/canonical/registry/THEOREMS.md#u01)

## 1. What is forced

**One fixed pair of charged addresses cannot suffice, even with every common transport. Two suffice in exactly 118 forward address steps.** The readout is just the **XOR across E and U** of a binary center character on each chart. Two such scalars take 119 snapshots including the initial one. They share the same input at every snapshot. A specific high-digit coupling below can read both on two ancillary bits in a single pass through a joint source, without an absolute scalar phase reference.

This answers [the acquisition question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ad58868817c2bf97a8beebff2210c243b4f2ea06/canonical/registry/THEOREMS.md#u01) **under this particular restricted menu**. We use the [installed library of XXV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/603be5294ed0ff0c16ec0e2542a53cc61627290b/new/joint-acquisition-frontier/core-concordance-v1/FIXED-FUSION-CLASS-CHARGED-COMPILER.md) and take the [attainability and kernel theorem of XXIX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5667b460aae1d7a5290808035694004ae292bf4a/new/joint-acquisition-frontier/core-concordance-v1/ATTAINABLE-JOINT-FUSION-MEMORY-238.md) as mathematical input. The categorical model is additional to the original bank. [XXX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5667b460aae1d7a5290808035694004ae292bf4a/new/joint-acquisition-frontier/core-concordance-v1/OPTIMAL-CHARGED-CENTER-ACQUISITION.md) obtains fourteen full-vector settings and [XXXI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5667b460aae1d7a5290808035694004ae292bf4a/new/joint-acquisition-frontier/core-concordance-v1/COHERENT-SHARED-INPUT-ACQUISITION-8.md) obtains eight coherent oracle calls in stronger, different models.

### The original comparison carries an unavoidable ambiguity

Follow [§4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at acquisition. Work in each chart's hyperbolic coordinates (Bᵀa,b) from its actual eight-row table. Write J for the 16 by 16 block swap and C(x,y)=xᵀJy. Cases are the two fixed-grade center residues M_E,M_U. Each is alternating and has zero contraction σ(M)=Σᵢ M[i,i+8] over the first eight indices. By XXIX the full 238-dimensional product is attainable. The binary grade alone leaves the entire product unresolved. Relative readings, indexed by a pair of installed catalogue numbers, are

    r = M_E(x_E,y_E) + M_U(x_U,y_U)     over F₂.

Start both charts at those same catalogue numbers, using their respective actual vectors. A command j applies the native turn Tⱼ to all current probe addresses, with the same command number on both charts. A snapshot then samples the indicated scalars on the **unchanged** residual pair. Address transport leaves the residue fixed. Independent chart addressing, arbitrary linear combinations of address registers and hidden extra source outputs are excluded. A swap of registers has no effect on alternating evaluations.

**Four-case obstruction.** Since 8 is even, σ(J)=0. Therefore shifting M by J in either chart is a genuine attainable ambiguity. The two-dimensional shift (eJ,uJ) adds precisely

    e C(x_E,y_E) + u C(x_U,y_U)

to a reading. Both coefficients are invariant under every turn. Even an adaptive controller granted arbitrarily many steps from a single seed sees only one linear functional of these two shifts. Its unresolved dimension is at least one and at least two for a pair silent in both charts. The native fixture takes the four possible shifts as cases. It computes the two fingerprints by comparison, tests coverage, forcing and derivation, and verifies that a reversible two-class update on those invariant flags still fails. The silent-plane encoding of the flags represents their constant action. It is not a compiler for the other 236 dimensions.

The per-seed bounds are attained already by specific installed pairs, with one-based indices.

| Seed | E,U hit bits | Exact accessible dimension | Residual uncertainty |
|---|---|---:|---|
| 1,2 | 00 | 236 | Both J shifts |
| 1,11 | 01 | 237 | E shift |
| 4,11 | 10 | 237 | U shift |
| 1,3 | 11 | 237 | Simultaneous shift |

For a reproducible lower bound represent each row by the two upper-triangle vectors x∧y with coordinates xᵢyⱼ+xⱼyᵢ. Quotient by the two σ rows. Starting at each seed, follow all sixteen turns from each newly independent row until no new direction is found. Every retained row has an actual finite word. The closed span is invariant because transports act linearly and preserve the two quotient relations. The four ranks in the table are exact integer computations. No assumption of independent chart commands is needed.

## 2. What is supplied

How does a scalar character become an actual physical distinction? The following is a sufficient coupling. First remove a known base lift of the current grade if necessary, charging its implementation separately. In a chart let an excitation have binary low label x and high label h in the mod-four vector x+2h. The kernel action I+2X, M=JX, leaves x fixed and takes

    h ↦ h + J M x.

Suppose this label shift occurs on physically exposed sectors. The source may have arbitrary phases, private memory and even noisy internal dynamics provided each input label goes with certainty to its specified output label. On the path that remains in the lab supply a controlled sign D_y acting by (−1)^C(h,y) on the sector h. A common fixed phase multiplying D_y is allowed. Both charts' signs can be applied on one control to measure just their product.

**Realization.** Prepare the control in plus. Apply the controlled character before the source, invoke the source unconditionally, apply the controlled inverse character on the output, and measure X on the control. In one chart the difference is

    C(h,y)+C(h+JMx,y) = M(x,y).

The two-chart answer is r. This holds independently of h, so no initialized high word or full high readout is required. For a fixed supplied low label the sign is constant across all h and all unobserved internal alternatives. On each component of a purified physical implementation the two control amplitudes therefore differ by precisely that sign, leaving no hidden which-branch information. Two such controls commute and return two bits in one source pass when x is shared. Source-dependent global phases disappear and the same unknown checker phase cancels against its inverse. The checker and its return must be isolated from the source. Measuring the controls does not undo the source action. If restoration is required, a further physical inverse of the full process must be supplied, or the label permutation alone can be undone by the same kernel action. A second use need not restore private memory.

The physical primitive here is an **independent relative high-character coupling through the same path convention on both sides**. For explicit binary high registers this is a controlled parity of the bits selected by Jy, available from pairwise controlled Z gates. The code computes these selectors from the original turns. There is no inference that an abstract half-braiding supplies those registers. Nor does observing the expected binary grade imply this coupling exists. If the output checker instead uses the transported character h′↦C(h′+JMx,y), every relative sign vanishes for every M. With only low-grade behavior there can be 2^238 distinct deployments with identical observations. This is the same obstruction as [the live bearer duplicate](WORDS-ANCHOR.md) at the level of the accessible action. A comparator exposed on a surrogate along with the object cannot attest which body implemented that action.

## 3. The minimum repair

Use one common x starting at axis 11 and y addresses starting at axes 1 and 4. Their independent fingerprints 01 and 10 are necessary on the two-dimensional shift ambiguity. A concrete 118-command sequence is the list `word` in [the replay](center_anchor.py). It was found by trying the sixteen address updates in shuffled order, retaining a candidate that increases rank by two. The frozen sequence is checked directly with no reliance on search success elsewhere.

1. [Native source](center_anchor.obl) builds all 32 axis profiles and checks the contact flags. It executes 118 turns on each of three address registers in each chart. Each prefix including the empty one gives two scalar rows. The input to the physical source is the transported common **catalogue** axis, in general two distinct chart coordinates. Both charts receive the same chronological commands. A source requiring identical numeric coordinates at all times is a different contract.
2. Append the two σ rows to the 238 observed rows. The 240 by 240 matrix is invertible. The checker constructs its inverse and verifies every column. For any deleted reading its inverse column is an attainable pair of norm-zero residues, nonzero at exactly that reading and zero on every remaining one. These are explicit single-deletion witnesses, valid even though the full case space has 2^238 elements. The inverse also gives the decoder by appending two zeros to the measured bits. Thus every prefix of k snapshots yields exactly 2k independent bits.
3. Replay the two collision paths from XXIX in each chart. Native turn propagation reaches 64626 in E on both paths and 49318 in U on both paths. The respective published residue masks, taken as input and placed individually on the corresponding chart, trigger 92 and 100 of the scalar readings. The high-character shift formula is checked independently for both masks at every prefix. This uses the peer's matrix witnesses. We do not recompute its mod-four lift construction.

Fewer than 238 binary readings cannot identify the whole case space, even adaptively. At most two new bits are available per address snapshot, so at least 119 snapshots and 118 common forward updates are necessary, achieved above. The specific two-contact experiment uses 119 joint source passes, 238 binary outputs, 708 individual address turns if batched commands are expanded, and two controlled joint character couplings with their inverses per snapshot. Preparing the input, resetting a probe and implementing an unknown categorical action are separate costs. The lower bound concerns this classical-address scalar menu. It does not bound general coherent vector queries.

**Loss and reuse.** With independent unknown but constant binary readout offsets per contact, only within-contact differences are reliable. Their rank is 236, checked by subtracting each contact's initial row. Both J shifts absorb exactly those offsets. Thus two independent binary calibrations are needed in this offset model. A single shared unknown offset loses only one bit. Using the same checker and its inverse above eliminates these offsets by construction. For the full menu any coarsening merging distinct residues loses a permitted continuation because some prefix and contact separate them. Keeping the full decoder permits all later address updates by the pullback action. For a single seed the exact future quotient is the residue modulo the invisible shifts in its table row, preserved by every permitted transport.

## 4. Remaining physical boundary

The two fixed contact types suffice within the declared readout model. Any alternative must at least distinguish the four attainable contraction flags to recover everything. The stronger universal assertion that every possible implementation requires these *particular* hardware primitives does not follow. A different high-sector effect can substitute if its accessible continuations separate the same residues. The missing physical inference is whether the source actually exposes such a stable effect across a cut whose reference does not move with it.

Run `python3 -B center_anchor.py "$OBELISK_LANG"` and `lean CenterAnchor.lean`. [Lean](CenterAnchor.lean) proves the one-contact collision, two flag readings, phase and offset identities and the step arithmetic. The replay regenerates the native source byte for byte, checks two Rust runs for identical results and verifies twelve judgments. The linear ranks, inverse, peer-mask responses and independent high-shift checks are Python computations. The full source-persistence argument is mathematical. There are no physical trial data.
