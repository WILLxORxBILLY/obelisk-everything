# Master XII · What the live record keeps

[Offline interactive atlas](atlas.html) · [Eight plates](plates.pdf) · [895 statements and 1,025 typed links](graph.json) · [Session handoff](HANDOFF.md) · [Replay](logs/replay.log) · [Master I–XI and source history](../INDEX.md)

**A machine can forget its input perfectly on every unconditional call and still return it intact to someone who controls delivery.** The separation persists with correct live crossings and exact calibration. The hidden variable is which comparisons of the discarded record can meet again. This release computes the repair cost for a specified class of those meetings.

## The principal reduction

On the actual two charts, run the conditional signed contact of [§2 here](parity/README.md#2-the-same-calibrated-contact) N times. It gives one-call tracial reset. Each contact has a uniform classical shift and phase address. Retain only a pair of prescribed Bell shares per address outside the controller. After N calls an observer missing any one of the 2N shares has no influence on the delivered payload by filtering those shares. The full collection identifies the net address b. Conditioning on b=0 returns the initial state at probability 1/256. On a Bell input its trace distance from ideal replacement is 255/256. Applying the inverse conditioned on the full address instead corrects every outcome.

Now consider a *restricted* observer. Let the actual controller retain b privately. Expose only its charge q and specified linear comparisons, directly or by a faithful implementation with no other accessible records. Require that **every** positive-probability decision to deliver based on this record yield tracial replacement, also against the spectator remaining after selection. The recoder can use s private fair signs and k paid binary products, with affine operations free. For a panel C whose restricted comparison form has rank 2t in dimension 2m the sharp region is

    s ≥ min(2m, m+t+1),                    s+k ≥ 2m.

[Proof, lower bounds and construction](PANELS.md). Every seed can give a permutation. A fixed upper budget of s signs differs from an entropy rate. Costs of acquiring the record, processing the gates, private dispatch and isolating the waste are additional. Without access to b an independent random signed grade needs all 2m signs even for charge alone.

For the original m=4, the difference between retaining just a boundary and retaining its history is observable in the price.

| What the selector gets in addition to q | Sharp private budget | Why |
|---|---:|---|
| A fixed commuting panel or the entire weighted decision transcript | 5 signs and 3 products at that budget | Reversible nonlinear recoding |
| Either of two prescribed commuting panels, one selected | 5 signs and 3 products | One circuit works for both |
| Both boundary labels at charged distance j | min(8,5+j) signs | Their combined polar rank is 2j |
| Every boundary on a prescribed walk | min(8,9−dim K) signs | K is the intersection over the walk |
| One frame of any prescribed eight from XI | 7 signs | Unrestricted private lookup, reversible for each seed |
| One frame of all nine from XI | 8 signs | The singular character matrix is invertible |

[The closed walk and fusion law](LOOP.md) give the precise join with Core CIX. At the end of 1,2,8,32,32,8,2,1 the charged distance from the start is zero and the pointed endpoint defect has dimension one. Retaining every reading raises the budget from five to eight signs. Both charts give that result. It depends on keeping the resident fixed while the panel changes.

## Follow one source through the proofs

1. [Two word histories](TWIN.md) start from the historical §4.1 closure, comparison and occurrence specimens. Four turns on each side give exactly equal signed 16-level gates in E and U and opposite E₈ integral lifts. All 4,480 compatible E orientations have length-eight pairs. An interior comparison on a protected bit distinguishes the promised pair while restoring the payload.
2. [Repeated contact](parity/README.md) builds Core XI's odd-register state. The same parity readings give the December noisy parity law and the quaternionic split variance. The minimum worst bias at half acceptance is 1/6 on the 61,440 flat real rays. The older Wyner optimizer at parameter 1/3 needs 1+2^(n−1) conditional components at odd n≥3. The parity filter needs one running sign.
3. [Charge and selection](PRICE.md) let the controller choose one of the two equal gates by q(b). Even one forwarded meter bit permits Bell bias 15/32 on the majority branch. [Exact tests](joined.py) follow 8,192 protected operator paths per chart. [The general criterion](PRICE.md#2-exact-criterion-for-any-accessible-record) specifies when a record channel can be harmless.
4. [Measuring the waste](READ.md) implements the query using a protected flag and an added coupling to each share. Weighted exact acquisition costs 24N worst and 20N mean turns in this local query menu. [The partial-information law](intake/SELECTION.md) relates adaptive prediction to the spectator dimension needed for a channel test.
5. [The panel theorem](PANELS.md) permits the transcript to survive. [The boundary theorem](LOOP.md) gives the resource cost of a changing panel and a separate sharp cost of monitoring actual occurrence.
6. [The product inequality](product/README.md) covers a selector on arbitrary exposed records after imperfect nominal mixing. For a positive substate G of mass g dominated by σ⊗τ, its trace distance from σ⊗G_R is at most g(1−g), with equality classified. This keeps its own accepted spectator. The extension combines [XI's coefficient](../matching/COEFFICIENT.md) with the [guarded crossing](../matching/WIRE.md) and quantifies the benefit of withholding recent discards. For hidden skew sectors one shared two-rebit helper of real concurrence C gives optimal local success (1+C)/2, even against unlimited copies under the specified real testing model.

## Evidence and limits

The original comparison tables, produced actors and native force judgments supply the finite cases. The host orders searches, counts fibres and checks independent integer matrices. The probabilistic and operator results require a signed installation, a particular contact law, independent preparation and the stated record access. A path receipt cannot certify an arbitrary replacement device or exclude a hidden extra wire. No physical run or unconditional derivation of these instruments is claimed.

In this directory within a checkout containing the pinned historical and peer commits, run

```sh
bash replay.sh /absolute/path/to/obelisk-lang
python3 -B atlas_check.py
```

The first command without an argument uses the [historical build script](../native/build.sh), which also builds the Swift checker and needs Cargo, Rust, Swift and the locked dependencies. Reproduction here used Python 3.12.14, NumPy 2.3.5, SymPy 1.14 and Lean 4.36.0. The first line of [the replay log](logs/replay.log) is the reader digest. The separate atlas test uses Python Playwright, Chromium at /usr/bin/chromium and Poppler. Open the HTML locally for interactive use.

[Native replay](replay.sh) runs 921 judgments including historical reissues twice per polarity and checks regenerated banks, integer certificates and graph output. [Dispatch](Dispatch.lean), [product](product/Product.lean) and [parity](parity/Parity.lean) give 26 Lean components. The general operator, finite geometry and all-rank circuit proofs are written arguments. [Independent branch controls](intake/README.md) identify exactly which external results were recalculated. The downloadable source tree omits Git history, which the source checks require.
