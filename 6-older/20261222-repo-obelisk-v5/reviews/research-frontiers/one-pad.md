# What one gated pad tells the receiver about a write

On all seven connected five-endpoint hosts, the single receiver predicted the power of a held-out write at every one of five ticks. The gate distinguished the native pair contact from every complete positive triple incidence coupled directly by the same reciprocal midpoint law. A fixed signed mixer between a triple source and the contact reproduces the entire pair walk, including the gated trial. This locates the ambiguity upstream of a specific physical operation. The disconnected host stayed dark.

## Frozen experiment

The base was `48e62f5` on the blind-pairing worktree. Use ten equal, unit-energy button launches, an instantaneous contact, four write ticks, full exterior reset, and the five postreset readings at sector 1 cell (0,1). Halve sector 0 pad 0 once, between first contact and first scattering, then restore it. Both hypotheses use the same gate. This assumes access to the physical pad during the write. The model supplies that access.

Shuffle the lexicographic pairs with Python seed 20261204. Supply all ten ungated columns and the first nine gated columns. Withhold the last gated column, which the scorer identifies as pair (2,3), complementary triple (0,1,4), with zero-based endpoint indices. In the forecast function the buttons have anonymous positions. It fits each incidence class over every assignment and a free common signed five-tick response. It minimizes the nine-write sum of squared amplitude residuals and preserves all distinct minimizing predictions. The bare triple fit receives the measured baseline of the withheld write on the same terms as the pair fit. The mixed triple uses the exact contact identity below. No held-out gated sample enters the forecast function.

The rational forecast file was sealed before its scoring run. Its SHA-256 is `082ecbfbeafea03fb053b6795266435c97610b79acf2e464784ae42d09c69dd0`. The subsequent power-only replay tests the same forecast under weaker phase access. An independent reviewer assembled the Cayley contact separately, reproduced the cone and flat returns and training-fit errors, and audited the row-space and mixer arguments.

## What the receiver saw

For incidence matrix B, the first interior state from exterior launch e and zero interior is (I + BBᵀ/4)⁻¹Be. For equal-arm pairs the physical pad amplitude is 10/21 on the four incident launches and −2/21 on the other six. For complementary unit triples it is −18/77 on the former four and 26/77 on the latter six. The half gate subtracts half this scalar times one fixed pad basis vector. Everything subsequently applied, including reset, is linear and common across writes. On each host every incremental trace is therefore one impulse response times the appropriate signed scalar.

| Host | Maximum held-out power error of fitted unit triple | Minimum reference power over both settings | Conditional signed increment gap for weighted direct triples |
|---|---:|---:|---:|
| Cone3D | 2.06305e−4 | 2.03282e−5 | 2.40131e−3 |
| Cone3DExactArea | 4.19416e−5 | 1.71894e−5 | 9.30065e−4 |
| MatchedCylinder | 7.02766e−9 | 3.58928e−9 | 4.38134e−5 |
| FlatMeridian | 1.06730e−9 | 3.31297e−10 | 6.66211e−6 |
| OrderedTable | 7.73186e−9 | 3.89591e−9 | 1.03210e−5 |
| OrderedTableHalfDiagonal | 1.06730e−9 | 3.31297e−10 | 6.66211e−6 |
| WeightedTable | 6.41002e−11 | 1.65756e−11 | 9.66550e−7 |
| MonotoneNull | 0 | 0 | 0 |

Power is in units of launch energy. The first column is the largest absolute discrepancy over the five withheld power bins, for the triple's best signed-amplitude training fit. It is specific to that fitting rule. Also simulating the bare triple directly, with the identical readout and no baseline or impulse fit, gives errors of 9.05272e−5 on Cone3D and 5.09927e−10 on FlatMeridian. The pair and mixed triple both give exactly zero error in every bin on every host.

## Why arbitrary positive direct triple couplings still fail

Let B₂ be the native pair incidence. On a connected host the ten signed baseline columns span five dimensions. For any candidate incidence B in the instantaneous sector-0 midpoint contact, an exterior input in ker B stays exterior until reset, when it is erased. Hence the baseline response row space is contained in row(B). Any five-endpoint candidate matching the full baseline has row(B) = row(B₂). This argument needs all ten baseline columns, calibrated equal launch amplitudes, and button-independent downstream evolution.

Each row of a complete positive triple incidence vanishes on exactly four buttons. Expressing it as hᵀB₂, its entries are hᵢ+hⱼ. Nonnegative h can have only a triangular number of zero pairs. Two negative h entries make their pair negative. One negative entry forces the others positive and all four zeros to form its star. This fixes every other h entry as its opposite. Independence supplies all five stars. After a row permutation the only candidates are B = G B₃, where B₃ is complementary triple incidence and G is any strictly positive diagonal matrix.

For B = G B₃, use B₃B₃ᵀ = 3I + 3J. The row for physical pad l after first contact, expressed on the five triple coordinates, is a positive multiple of e_lᵀ − hᵀ. Inverting the diagonal plus rank-one matrix gives hᵢ = tᵢ/(1+Σtⱼ), where tᵢ = 3gᵢ²/(4+3gᵢ²). Its one positive and four negative coefficients have positive sum. The measured pair pad on the same complementary triple coordinates is (−26,10,10,10,10)/63. It has four positive coefficients, one negative coefficient, and positive sum. No signed scalar or permutation identifies these rows. The nine training triples still span five dimensions. At a tick with a nonzero gate response this discrepancy is observable through the single receiver. The native downstream response may be fitted separately on each host.

The last table column quantifies this argument **conditional on the exactly calibrated baseline row space and equal gains**. Let F be the nine-by-five complementary incidence of the training buttons, L = (FᵀF)⁻¹Fᵀ and v the nine signed increments at a tick. Orient Lv so that its sum is positive. An error e in the maximum norm of v perturbs coordinate i by at most e times the absolute row sum of Lᵢ and the sum by at most e times the absolute row sum of 1ᵀL. The first loss of a required sign or of positive sum gives a lower bound on the distance to the direct triple class. The table reports the strongest tick. Half that gap separates deterministic error balls in signed increments. Estimating the baseline geometry, calibrating gains, and converting power uncertainty to signed-increment error have additional costs.

## Acquisition from powers

A second replay takes one fixed reference, the first anonymous button, in each setting. It generates each in-phase double as its own coherent input to the walk and divides its power by two for unit energy. Singles and reference doubles determine each real tick row up to its own sign. The predictor enumerates those signs using only nine gated writes and returns unique held-out powers on each connected host. The schedule uses 19 ungated configurations, 17 gated training configurations, and one gated single for scoring. Every connected reference is bright at all required ticks. These are exact simulated configurations. Detector noise, repeat counts, and hardware alignment have yet to be measured.

The weighted direct-triple exclusion also survives independent tick signs in the two settings. Write the nine-button baseline tick row as b and the gated row as b + u r, where r is the fixed pair pad row and u the tick response. A candidate must supply a common row r′ for its increments. At an active tick equal relative sign would force r′ proportional to r. Opposite relative sign forces b into span(r,r′). On each connected host the baseline rows restricted to active ticks and nine training buttons have rank five. They cannot all lie in this two-dimensional space.

## Exact upstream obstruction

Put M = J/3 − I between a complementary triple source and the native physical contact. For a triple indicator x complementary to pair p, Mx = 1 − x is exactly the indicator of p. Consequently MB₃ = B₂ on all ten buttons. Use the transpose coupling on the reciprocal path. The entire skew coupling and hence its lossless midpoint contact are identical. Every subsequent gate, return and coherent power measurement coincides on these two realizations. M is fixed across all buttons, hosts, and settings. Its singular values are 1 on the four difference directions and 2/3 on the constant direction. This realization grants signed mixing upstream of the gated pad and makes no claim that a three-pad direct contact fits. Distinguishing that upstream factorization requires evidence or a control on the source side of the mixer.

## Replay

Run from the research worktree with an unused temporary output path.

```sh
scratch_dir=$(mktemp -d)
python3 reviews/research-frontiers/one_pad.py forecast "$scratch_dir/forecast.json"
python3 reviews/research-frontiers/one_pad.py score "$scratch_dir/forecast.json"
python3 reviews/research-frontiers/one_pad_power.py
```
