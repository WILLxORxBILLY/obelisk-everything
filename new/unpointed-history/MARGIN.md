# Exact cost of letting another actor through

Keep translation equivariance and the pointwise option of zero or one effective turn. Measure violations by the number L of **unordered originally positive comparisons** rendered silent. Newly created contacts are unrestricted. Count across the algebraic domain, without observing a past or supplying an endpoint.

For the odd d-cube, d≥3, write n=2^d for ports and N=2^n for profiles including zero. Then every map other than identity and T_c satisfies

    L ≥ n(N/4 − d).

This bound is attained even with all port symmetries, using actors different from c. On the historical cube it is **488 of 16,320**. Erasing any 487 positive tests leaves both exact solutions and no others. There is a specific set of 488 erasures admitting other actors. This does not mean every 488 erasures suffice, or that measuring those tests is free.

## Proof

As in [the translation argument](README.md), every state fixed by a nontrivial translation must stay. All other states have orbits of size n. Nonzero odd masks are necessarily in free orbits. Split the moving possibilities into displacements 0, c, or exceptional displacements a outside {0,c}. Let k count exceptional inputs. Among the nonexceptional odd inputs let q be the smaller count of the two ordinary displacements. Fix the reference map I or T_c agreeing with the majority. Exactly l=k+q states disagree with the reference. The three counts are multiples of n.

**Small deviations.** For any disagreeing x the two forms on y given by comparison of x with y and of F(x) with the reference image of y are independent. Indeed the reference is an invertible isometry and the two nonzero profiles differ. Thus exactly N/4 candidates y would give a lost positive test if their reference image were retained. At least N/4−l+1 remain, since y=x cannot be among the candidates. Each resulting loss has only one disagreeing endpoint. Hence L≥l(N/4−l+1).

When l=n the disagreement is a single free translation orbit. Each x meets at most d states of its orbit. In fact B(x,t x) is zero unless t is a unit translation and x has odd weight. To see this, expand in port indicators. For each unit shift e the sum of x(v)x(v+t+e) over v cancels in pairs unless t=e. At t=e the sum is the parity of x. Consequently L≥n(N/4−d) in this case.

**Large deviations.** Two disjoint loss counts will suffice.

1. For each exceptional x choose a translation moving its displacement a. Such a translation exists because only 0,c are fixed by all. The fixed space W of that translation has dimension n/2, is totally silent and equals its perpendicular. Neither a nor x belongs to W. At least 2^(n/2−2) members of W meet both, since the two nonzero linear forms on W are equal or independent. These are stationary even inputs. Each comparison with x is lost.
2. On the N/2 odd masks the hot adjacency matrix M has degree N/4. Put S=J−2M with J all ones. Direct character cancellation gives S²=(N/2)(I−P), where P exchanges x with x+c. Indeed the inner sum over odd z of (−1)^B(x+y,z) is zero unless x+y=0 or c, yielding N/2 or −N/2 respectively. Thus M has norm at most √N/2 on vectors perpendicular to constants. For the q minority vertices, subtract their mean from the indicator and apply this bound to the quadratic form of (N/4)I−M. At least (N/4−√N/2) q(1−2q/N) edges cross the cut. At most qk reach exceptional vertices. Every remaining crossing joins ordinary odd states with opposite displacement choices, so it is lost.

For n≥32 suppose L<nN/4. The first count forces k<n√N≤N/64. If q≥N/16, the second count alone is at least q(N/8−√N/4−k)>qN/16≥N²/256>nN/4. Hence q<N/16. Now l<N/8, and if l≥2n the small-deviation bound exceeds nN/4. This leaves only l=0 or n.

For n=8 a direct [finite calculation](margin.py) improves the first count to at least 16 per exceptional input by taking the union of all 71 stationary states. The exact histogram over 23,424 allowed state and exceptional displacement pairs is 8,640 with 16 losses, 14,080 with 20, 576 with 24 and 128 with 36. Thus k≥32 costs at least 512. For k=0,8,16,24 and q=0,8,…,64 with l≥16, the minimum of

    max{ l(65−l), 16k + max(0, 7q(128−q)/16 − qk) }

is 640, by substitution. The second term adds disjoint loss sets, since the first count has an exceptional and a fixed even endpoint. [Integer table and witnesses](data/margin.json).

## Attainment

Let A be the port adjacency matrix. Change just the n unit masks e to Ae. They are hot neighbours of e since A²=I. This uses the varying actors e+Ae, distinct from c for d≥3. All symmetries are respected. Within the port set all comparisons are preserved by A. Relative to identity each changed input loses N/4 potential contacts, of which exactly the d port neighbours are rescued by moving those ports too, since B(Ae,f)=0 for f≠e a port. This is exact equality. An alternative witness changes just the ports by T_c. [Other actors](data/LossOther.obl) · [Partial application](data/LossPartial.obl). The evaluator checks the entire post-response comparison table on both witnesses. The direct activated-row scan costs O(N²) comparisons, and the small-rank independent matrix-square check is cubic in the odd bank size.
