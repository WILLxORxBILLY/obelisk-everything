# Discovering a geometry that can be reused

**Papers · Correspondences 06**
[Audit of the shared proof](Audit.md) · [Interactive atlas](atlas.html) · [Proof and source ledger](Ledger.md) · [Replay instructions](Replay.md)

A receiver can discover and certify an unknown binary product in expected quadratic scalar queries if it independently knows how many whole contributions can reach it. It may admit **invalid** products, even ones passing every axis test. The decisive bound is on the rank of interaction *between* two candidate factors. Under unrestricted calibrated access there is a different optimal cost law with an explicit confidence term.

## Choose by what is actually established

Write $d=\binom{r-1}3$. A frame means an unordered orthonormal basis F for the known binary metric in which multiplication is coordinatewise AND. Each paid scalar is one evaluation of the invariant cubic. The receiving code is in [certify.py](certify.py).

| Evidence available | Task | Guarantee |
|---|---|---|
| Fixed symmetric trilinearity, diagonal and unit | Exact frame or refusal | d evaluations suffice and are necessary on every valid path |
| Same | Frame or refusal, one-sided error δ | Optimal expected order $\min\{d,r^2+\log(1/\delta)\}$ |
| Same | Quick reuse screening without fitting | Sharp 27/64 uniform rejection of a nonframe, with a stronger conditioned test |
| A genuine frame is promised | Discover the frame | Prior quadratic acquisition theorem |
| Counted sum of at most r+t whole binary cubes, fixed t | Discover or reject, including invalid inputs | Zero error, expected quadratic calls. A proposed frame admits a deterministic quadratic certificate |
| Only a floating-point learned representation or unbound readout | Certify source geometry or actors | Insufficient evidence |

**A · [Sharp rejection](Sharp.md).** The hyperplane argument removes the prior axis-pass restriction. Uniform map, vector and scalar rejection minima are 9/16, 27/64 and 27/128 in every rank at least five. At rank six, omitting forced passes gives 72/155 with at most six scalar queries per trial.

**D · [Confidence law](Confidence.md).** Restricting along a projection preserves child calibration even if the parent has mixed products. This controls the expected cost of generating a candidate on invalid sources. Fresh validation against that candidate then costs at most 56 calls for error $2^{-32}$. Packing all genuine accepting leaves proves the matching order.

**B · [Exact reduced certificate](Compiler.md).** If m whole terms produce a successful projection, each mixed matrix has rank at most $\lfloor(m-r)/2\rfloor$. A binary rank test suffices in every child. Two extra terms already admit false products. At rank 64 with two spare slots the balanced certificate used 26,688 calls including calibration, against 39,711 unrestricted calibrated coefficients. The reduced test costs more at small ranks.

**C · [Binding the numerical result](Receipt.md).** A second data bank and extra parity checks certify actual role parities under an explicit delivery contract. An active exchange defeats actor identification. [Native output](native.txt) shows both recovered frames, both rejected impostors and a redundant realization. The pinned stand-in interpreter executes declared circuits. Neither hardware attestation nor quadratic total physical traffic follows.

**[Learned reuse](Learned.md).** A guarded, trained CAN site consumes the chart recovered through the native interface. The control with an incorrect chart changes 2,688 of 4,096 products even when the local letters decode. The model did not discover the chart.

## Plates

Open atlas.html locally to change selectors, trial counts and delivery masks. Each view exports the current vector plate.

![Uniform and conditioned reuse testing](audit.svg)
![Mixed products after a successful projection](certificate.svg)
![Role receipt under four omitted deliveries](receipt.svg)

## Reproduction

Run `python3 -I replay.py` in this directory or in the extracted release. [Replay](Replay.md) gives the full external checks. [Exact census](tests.txt) · [Ten local Lean declarations](Audit.lean) · [Native specimen](Channel.obl) · [CPU results](cpu.txt) · [Research dependencies](dependencies.tsv)
