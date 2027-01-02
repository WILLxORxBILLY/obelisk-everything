# How much of a quadratic selection is visible?

[Peer census](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/PROOF.md#L13-L43) · [XI spread](../../matching/data/spread.json) · [Independent checks](examples.py)

An acceptance decision using a discarded record can change the law seen by a reader even though no delivered value was ever edited. Here is one sharp price for *detecting* that change. It also gives a construction for the worst exposure under the declared reading menu.

## Case bank and target

Use all binary labels x in dimension 2m, m≥1. Supply a quadratic bit q with nonsingular polar form B. Complement q if needed to put the majority at zero. Under the supplied **uniform** counting law let μ=2⁻ᵐ. A reader may ask any linear question, adaptively, on the same label. Known offsets are free. A second party can see x and retain just the cases with q(x)=0. Physically one can copy a classical label to the discard and carry the same label unchanged in the payload. The second party aborts on the complement. This needs neither access to the mask key nor any nonidentity term on a delivered carrier. It does require exposed label information.

The two questions are whether the reader can determine the selection bit on every case and how much the transcript law can change under this filter. The latter compares conditional and unconditional distributions of the transcript alone. If each transcript is encoded as a distinct orthogonal payload, trace distance is exactly the same variation. In the four-read example only sixteen such outputs are needed. No assertion about the fidelity of a particular physical apparatus follows.

## All-rank force law

The counts are 2^(2m−1) ± 2^(m−1). Indeed squaring the sign sum and translating one variable leaves only the zero shift by nondegeneracy. By symplectic basis choice and a translation absorbing the linear terms one may write q=u·v, with u,v each of width m. Majority fixes the additive constant.

* A fixed panel needs 2m independent comparisons. Each nonzero kernel shift changes q on half the cases because its derivative is a nonconstant affine bit.
* Adaptive depth m+1 is sufficient. Read u, then the single linear bit u·v unless u=0. Depth m is impossible. Every nonempty leaf of a linear decision tree of that depth is an affine set of size divisible by 2ᵐ. Neither answer count is divisible by 2ᵐ.

This gives the [J8 Arf label](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/PROOF.md#L19-L25) price 8 versus 5. The label's zero-diagonal quadratic and the charge on physical grade addresses can be different refinements. The result holds for either with its own affine centering.

## Exact adaptive variation

Over all depth-at-most-r linear readers the maximum total variation distance between unconditional transcripts and transcripts given acceptance is

    0                               r = 0
    2^(r−m−2)/(1+μ)                 1 ≤ r ≤ m
    (1−μ)/2                         r ≥ m+1.

Write h for the mean of (−1)^q in a transcript cell. The cell likelihood ratio is (1+h)/(1+μ), so variation is E|h−μ|/[2(1+μ)]. Deterministic full trees suffice. Pad short paths with new independent questions, since forgetting answers cannot increase variation. Randomized readers with independent seeds cannot exceed the deterministic maximum by conditioning on the seed.

**Cell rule.** On an affine space where B has rank 2t, h is zero or ±2⁻ᵗ. Indeed the radical contributes a zero average if the linear variation of q there is nonzero. Otherwise descend to the nonsingular quotient and use the sign sum. An independent linear split reduces t by at most one. If the question is nonzero on the radical, t stays fixed. If it kills the radical, the split cuts a hyperplane on the nonsingular quotient, reducing t by one. In that second case a preexisting radical variation persists on both children. With no such variation, their means are twice the parent mean and zero in some order by the cell rule and averaging.

**Upper bound.** For 1≤r≤m, at depth r−1 put H=2^(r−1−m). Then t≥m−r+1. At equality every previous split has reduced t. Thus each such parent has h=H or 0, since the initial sign mean is positive and every rank-reducing split doubles the mean or kills it. If its final split reduces t again, the child means are (2H,0) or (0,0). The mean absolute deviation from μ is H or μ. If t was larger, any rank-reducing final split instead has both child means of magnitude ≤H, and the nonzero child, if present, has absolute magnitude ≤H. Their mean absolute deviation is at most H/2+μ≤H for r≥2. This larger-t case never occurs at r=1.

For a rank-preserving last split the magnitudes are at most H. From a balanced parent the children are opposite, giving mean absolute deviation at most H. From a parent of nonzero mean both children have the same mean as the parent, by averaging and the cell rule. At equality t=m−r+1 this mean is H, otherwise it has magnitude ≤H/2. These cases again give at most H.

**Attainment.** Read u₁,…,uᵣ₋₁. On a nonzero prefix ask the dot product of that prefix with the matching v prefix. The two conditional means are ±H. On the zero prefix ask uᵣ, giving means 2H and 0. Every pair of children attains deviation H. At depth m+1 use the force law. The full bit is readable, attaining the variation of the uncompressed filtered law. No statistic can exceed that. The construction needs a programmable linear reader, up to r−1 bits of prefix storage and a final selection. Computing a dense linear response from raw bits costs O(m) binary operations with the basis available. The cost of installing that reader remains separate.

## Fixed panels at the same depth

With m=r=4 let K be the panel kernel and 2t the rank on K. Its radical has dimension a=4−2t. The sign mean on a random coset is nonzero with probability 2⁻ᵃ since the radical variation as the coset changes takes all a-bit values by nonsingularity. Its mean over cosets is μ=1/16, so the positive fraction is (2⁻ᵃ+μ·2ᵗ)/2. Summing the positive likelihood excess gives the following exact distances.

| Rank on K | Conditional variation |
|---:|---:|
| 0 | 15/272 |
| 2 | 21/272 |
| 4 | 15/136 |

All three occur by choosing subspaces from a symplectic basis. A dependent panel cannot improve on the best, since an independent extension preserves the old transcript. Each single XI terminal frame has a totally singular kernel for native charge and realizes the first row. An optimal adaptive tree reaches **4/17**. Exposing all labels gives **15/32**. These differences show exactly why a small bias in one family of measurements need not control the selection bias under further allowed comparisons.

## The same filter on the calibrated higher-order source

Now use the [parity construction](../parity/README.md) at any positive horizon N. Its signed matrices are J_b=ZⁱXʲ, b=(j,i) of length 2m, d=2ᵐ. The original contract has d=16. Other powers of two here refer to the corresponding mathematical family with uniform independent addresses. After the N contacts, the net address b is uniform. The waste sectors Π_b are orthogonal. Each strict subset of the 2N shares is independent of the payload and spectator. On the payload and untouched spectator, the conditional action given b is conjugation by J_b on the payload.

Choose the full-access filter accepting exactly q(b)=i·j=0. This has probability (d+1)/(2d). It selects exactly the symmetric matrices because J_bᵀ=(−1)^q(b) J_b. It can be implemented by decoding every waste pair and accumulating the 2m-bit XOR of the labels before the quadratic test. With repeatable joint comparisons on the same shares it also takes only m+1 adaptive linear questions about b, guaranteed by the force law. All even tensor powers commute. Separate destructive measurements on the shares can spoil a later question and are insufficient justification for the second implementation. There is no direct access to b as an external classical input here.

**Sharp spectator law.** The accepted action is the symmetric Werner–Holevo channel

    Φ₊(X) = (tr(X) I + Xᵀ)/(d+1).

For k spectator levels, 1≤k≤d, the worst trace distance from nominal replacement D(X)=tr(X) I/d is exactly

    max_ρ T((Φ₊⊗id)(ρ), (D⊗id)(ρ)) = (k+1)(d−1) / [2d(d+1)].

Exchange acceptance and rejection to obtain Φ₋(X)=(tr(X)I−Xᵀ)/(d−1). The distance between the two conditioned channels under the same k-level test is (k+1)/(d+1). These are the standard transpose-depolarizing channels. The contribution here is their exact realization by the Arf-type majority filter on the exposed contact history, linked to the different linear reading costs. No general priority claim on channel discrimination is intended.

**Proof.** In vectorized matrix notation the normalized J_b/√d form an orthonormal basis. Its symmetric part sums in rank-one projectors to (I+F)/2, F the swap. Multiplying by d and dividing by d(d+1)/2 gives the unnormalized-input Choi matrix of the accepted average, (I+F)/(d+1). The skew part gives (I−F)/(d−1). This proves both formulas. The unconditioned channel is their weighted average with weights (d±1)/(2d).

Convexity reduces the maximum to pure inputs. By the covariance of transpose under input unitaries and their conjugates on output, take Schmidt form ∑ᵢ √λᵢ |ii⟩, padding with zero coefficients to k. Write Λ for the diagonal matrix of λ. Up to the divisor d+1, the output difference is

    (I⊗√Λ) (Fₖ−I/d) (I⊗√Λ),

where Fₖ swaps on the k by k block and vanishes elsewhere. The positive part of the middle operator is (1−1/d)P_sym on that block. Replacing the middle by its positive part gives a positive upper bound, so the positive trace of the difference is at most

    (1−1/d) tr[P_sym(I⊗Λ)] / (d+1) = (1−1/d)(k+1) / [2(d+1)].

This uses tr Λ=1. The difference has trace zero. Uniform Schmidt weights make the sandwich scalar and attain the bound. Dividing by the skew weight gives the two-channel distance. Full rank k=d is necessary to obtain orthogonal conditional outputs in this discrimination problem.

At d=16 the one-level answer **15/272** equals exactly the loss of the totally singular four-question panels. Indeed the input |0⟩ gives the orthogonal payload label j, a fixed singular projection. At k=16 the Bell input gives all 256 labels as orthogonal rays and distance **15/32**, attaining the full variation. A further adaptive linear readout on the Bell labels at depth four attains **4/17**. This last restriction on *readout of the delivered state* differs from [the parity section's limit](../parity/README.md) on *which waste sectors the selector can read*. The alphabet of the selector, the dimension of the spectator, and the permitted final questions each change what is certified.

## Equal success under two observation contracts

One can also ask a binary prediction question *before conditioning*. Predict whether the waste filter will keep or reject. In this audit the reader sees the payload of whichever branch occurs, before any erasure or abort signal. An observed success alone supplies no such trial.

1. With a d-level spectator and an initially maximally entangled pair, the orthogonal output rays carry b. Restrict the reader to r adaptive linear questions about that address. For 1≤r≤m+1, the optimal prediction probability is **1/2 + 2^(r−1)/(2d)**. In each transcript cell choose the more likely answer. The resulting success is (1+E|h|)/2. On each pair of leaves the preceding cell argument gives mean absolute h at most H. Indeed a rank drop puts all the parent mean in one child and a rank-preserving split gives child magnitudes at most H. The displayed adaptive tree attains H on average. At m+1 the bit is known exactly.
2. With a k-level spectator, arbitrary preparation and arbitrary binary output test, optimal prediction probability is **1/2 + k/(2d)**. See [Puzzuoli and Watrous, equations 18 and 32–33](https://arxiv.org/abs/1604.08197) for the channels and this result with exactly the present priors. The prior-weighted difference of the two channels is transpose divided by d. The trace norm of the partial transpose on a pure input with Schmidt probabilities λ is (∑√λᵢ)² by diagonalizing each two-index block. This is at most k with equality for the uniform k-frame. Convexity covers mixed inputs, and the optimal two-outcome test takes the positive spectral part.

Thus the two predictions have exactly equal optimal success at **k=2^(r−1)**. At d=16 the five points are 17/32, 9/16, 5/8, 3/4, 1. Only the scores coincide. The first menu already pays for a full spectator and restricts the questions. The second prices the spectator and grants the optimal measurement. This equality does not identify their devices, their trace distances after selection, or the work required to produce their records.
