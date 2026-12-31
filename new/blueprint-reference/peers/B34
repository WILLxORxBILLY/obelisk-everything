# 34 · Learning a law and its reader

[Costs, lower proofs and policy](internal/game/README.md) · [Mixed opening](internal/mixed/README.md) · [Direct extension](internal/lift/all.py) · [Star trials](internal/stars.json) · [Joint processor](REPORT-35.md)

## 1 · One promise, three questions

Let $n=2t\ge4$, $N=\binom n2$, $M=N+n$, $m=N-t$. An unknown alternating nondegenerate binary law $B$ and a compatible **plus** quadratic refinement $Q$ are fixed during acquisition. The model discloses the coordinate addition. It grants two kinds of labelled, repeatable, authenticated one-bit request, $B(u,v)$ and $Q(z)$. Even a miss costs one. A response of zero is readable. Silence without a read is not a response. Neither a law coordinate nor a chart convention is known for free.

Write $q_i=Q(e_i)$, $h_{ij}=B(e_i,e_j)$. The full chart is
\[
 Q(x)=q\cdot x+\sum_{i<j}h_{ij}x_i x_j .
\]
The polar law alone cannot determine any one of the nonconstant role probes. If all permitted observations and transitions factor through $B$ and chart-independent data, induction gives exactly the same ensuing control in every chart over it. A calibrated reference, certified role channel, or actual fresh preparation changes the experiment. Without one there is no joint acquisition at any finite price.

| Experiment | Rank 4 | Rank 6 |
|---|---:|---:|
| Admissible pairs | 280 | 499,968 |
| Minimum reusable pair bits | 9 | 19 |
| Fixed signed questions | 10 | 21 |
| Adaptive signed questions | **9** | **20** |
| Adaptive polar proof, unknown law alone | **8** | **24** |
| Finish polar proof before first role probe, then acquire chart | **12** | **30** |
| Interleaved, positive polar sublist alone must force $B$ | **11** | **24 to 28** |
| Signed repair after one complete fresh star | **2** | **4** |
| Repair by actual positive polar probes after that star | **4** | **8** |

In the last row the star remains available and the further positive equations must suffice without any additional role replies. A star is a much stronger observation than a single measured positive. Acquisition of the star is not included in those two conditional rows. The interval in the seventh row is a real open gap. The exact interleaved signed answer in the fourth row does not resolve it.

**The evidence test.** For any delivered list keep the coefficient arrays satisfying the actual equations and the prior. This set must be nonempty and constant on the requested answer. Each signed equation is linear in $(h,q)$, followed by the joint promise filter. For a deterministic policy and its **whole** labelled signed list these are exactly the worlds reaching the same leaf, since the next request follows from the preceding answers. This proves the equivalence of learning and certifying with that delivery. A selected sublist can have more rivals. Under the separate positive requirement recheck the positive polar sublist on the entire polar population with no chart labels and no interpretation of the policy. Only after that test may the genuine role replies determine $Q$. A comparison inferred by polarization does not authenticate having conducted that comparison.

## 2 · A 19-bit stored result that takes 20 reads

Let $L=2^N\prod_{i=1}^t(1-2^{1-2i})$ be the number of polar forms. Each admits $C=(2^n+2^t)/2$ plus refinements and each fixed nonzero role request returns fresh, $Q(z)=0$, on exactly $F=(2^n+2^{t+1})/4$ of them. For the latter count use the transitivity of form-preserving changes of variables on nonzero vectors and double count the $C(C-1)$ fresh incidences. [Origin 31](internal/peer/Origin31.md) · [Origin 32](internal/peer/Origin32.md).

**First-role bound.** In any height-$d$ tree follow a larger surviving polar population until the first role request, say after $k$ scalar comparisons. Every remaining law still has its entire chart fibre. Take the fresh answer. At least $FL/2^k$ pairs survive into at most $2^{d-k-1}$ leaves, so
\[
                    2^d\ \ge\ 2FL .
\]
At rank six the right side is 555,520, greater than $2^{19}$. The ordinary population count misses this obstruction. It holds even when the time and address of the first role request vary with the transcript. [Lean](internal/game/Split.lean).

For attainment take $N-1$ adaptive polar readings and the $n$ actual axis role readings. [33](REPORT-33.md) uses the shifted elimination prefix, which has a fixed physical trace of slot pairs and adaptive **operands**. Alternatively read all but the dependent last-column entry as in [30 §3](REPORT-30.md#3--signed-learning). With arbitrary role addresses this latter procedure can replace each $B(e_i,e_j)$ by $Q(e_i+e_j)$ corrected by the two axis readings. Thus 9 and 20 are also sharp for **joint** evidence if negative polar receipts cannot be delivered but both signed role values may be. This last method supplies no separate positive law certificate.

Fixed signed lists require all $M$ probes. Every nonzero polar difference occurs between two allowed laws by 30. Each law has strictly more than half the possible $q$ vectors, so translating one chart set by any prescribed difference leaves a common vector. The zero polar difference works by the same argument. Thus every nonzero kernel vector of a fixed question matrix yields a collision. The $M$ coefficients can be measured directly. At rank two the polar law is given by the promise and two role probes suffice. For $n\ge8$ the general adaptive bounds here are $M-2$ through $M-1$ with the additional first-role inequality. We do not assert the upper endpoint is always necessary.

## 3 · Interleaving can strictly lower the price of separate proof

At rank four, make every positive polar comparison free in a relaxation, retain unit cost on each miss and role reply, and require only identification. On a set $S$ of worlds the exact relaxed recursion has zero cost at a singleton. At a nonconstant test take the larger of the two child values plus their respective edge prices, then minimize over tests. Use only proper splits. A deterministic test cannot reduce the remaining identification price. This yields a finite recursion even with free edges. Both [280-world Python search](internal/game/policy.py) and [independent C++ lower check](internal/game/lower.cpp) give a worst branch costing at least seven. The [formal deduction](internal/game/Price.lean) separates the finite potential from its application. Each fully compliant branch additionally has at least four actual positive polar receipts. This proves eleven. [The witness](internal/game/policy.json) meets it with four positive polar contacts on every branch. All 280 evidence intersections, the actual eleven-stage turn implementation and the two replays are described [here](internal/game/README.md). The controller needs six role addresses. Axis access alone does not by itself validate this policy.

**Rank six, direct pivot roles.** The following extension works on all 499,968 inputs with arbitrary role addresses.

1. Choose $a=e_1$ and test the other axes in order to the first actual hitting $c$. Read both pivot rows on the four remaining axes, reusing prior misses. This takes precisely nine polar calls, including an actual pivot success. Compute the four projected addresses $w'=w+B(a,w)c+B(c,w)a$.
2. Obtain $Q(a),Q(c)$. On the residual four-frame the chart is minus iff both replies are one. This follows by multiplying the two Gauss signs of the orthogonal summands. The plus-only promise cannot be silently reapplied to the complement.
3. Run the corresponding [plus](internal/game/policy.json) or [minus](internal/lift/minus.json) four-plane tree. Both use at most eleven probes and produce four true positive polar receipts. Every local address is mapped back through the computed frame before the actual interrogation.
4. Request seven further positive comparisons. The [finite extension certificate](internal/lift/patches.json) lists choices for each of the 56 sign and four-receipt cases. Its keys use only measured data. In coordinates ordered residual frame, $a,c$, intersect the pivot hit, the four **actual** hits and these seven rows against all 13,888 nonsingular laws. [The checker](internal/lift/all.py) requires precisely the intended block diagonal law each time. Transport by the invertible frame proves the result in original coordinates. No prior knowledge of the cross terms is granted to the verifier. The two pivot role labels and residual role labels then settle the chart.

Hence $9+2+11+7=29$. The extra seven were found by a deterministic seeded search and are verified without trusting the search. [Complete composition check and sample transcripts](internal/lift/result.json) give 138,880 worst branches, with four to six role reads over the whole population. These counts are for this scalar strategy. This is sharp with this opening. No 29-contact native network is claimed. The native rank-six program separately demonstrates the stronger staging restriction, with 24 polar calls followed by six roles.

**Rank six, the mixed pivot saves another call.** Keep the same nine scalar calls and $Q(a)$, then ask $Q(c+w)$ where $w$ is the first projected residual axis. If $t_0=Q(a)$, $\beta=Q(c+w)$ and $R$ is the residual chart, work with $S=R+t_0 B(w,-)$. The sign bit of $S$ is exactly $t_0\beta$. The mixed reply lets the controller obtain either $S(z)$ or $S(z)+S(w)$ from one genuine role question. Two verified ten-step trees use this to save one call. With seven further positive hits the total is $9+2+10+7=28$. The [full proof and matching conditional lower bounds](internal/mixed/README.md) show that **28 is sharp given the first nine scalar calls and $Q(a)$**, even with arbitrary continuation. Insisting on both direct pivot roles costs exactly 29. [Original-coordinate replay](internal/mixed/verify.py) checks all 499,968 pairs and deletes each delivered hit individually. This improves the general upper bound to 28. It is a scalar policy with no claimed 28-contact native implementation.

For the unrestricted stronger lower bound, [exact Boolean transform](internal/game/parity.py) gives degree nine for the promise indicator on 21 bits. The top-degree terms are all polar. Take a miss whenever feasible and any feasible reply to each role request. Inductively all successes on this path are already forced by earlier misses and role replies. Fewer than twelve such affine filters leave degree below 21, hence an even number of survivors. Identification needs at least twelve filters on some branch in addition to twelve positive encounters. At equality the role addresses must span all six coordinates, since the leading term otherwise misses one axis variable after changing the linear coefficient basis. This explains the 24 lower bound and its limitation.

## 4 · The star changes both the price and the uncertainty

[Origin 34](internal/peer/Origin34.md) gives a particularly clean residual experiment. A complete **authenticated** fresh star for $z$ supplies the values on $b(x)=B(z,x)=1$ and forces $b$. Put $H=\ker b$. All rivals differ by
\[
 Q_h(x)=Q(x)+(1+b(x))h(x),\qquad B_h=B+b\wedge h,
\]
where $h(z)=0$ modulo the span of $b$. The unknown is a linear functional on the $(n-2)$-dimensional $H/\langle z\rangle$. An arbitrary compatible base in that display is a proof coordinate. A controller can compute $b$ from the first makers and choose a quotient basis by elimination. It needs no chart to do so.

Let $d=n-2$. Choose $a$ with $b(a)=1$ and quotient representatives $x_i$. The $d$ ordinary readings $B(a,x_i)$ distinguish all $2^d$ alternatives. If a reading is zero, $B(a,x_i+z)=1$. To deliver actual positive polar equations, request this second comparison in that case. The positive addresses themselves specify a full-rank set of affine constraints. At most $2d$ requests suffice.

This is sharp **even interleaving additional signed role probes**, when the original star and the new positive polar receipts must suffice alone. Every allowed question is affine in $h$. Answer zero on each nonconstant polar query and take any feasible role reply. All hits are forced by earlier misses and roles. Those latter constraints alone must have rank $d$, and the delivered positive list independently needs rank $d$. The two charges occur on the same path. A fixed list can ask both probes for each $x_i$ at the same worst price. A second complete star at any other mark removes the entire ambiguity. [Exact residual tests](internal/stars.py) enumerate every first-star rival and every other possible root on the paired fixtures, alongside [the original active loop](internal/peer/Stars.obl). At the standard mark in rank six the complete star needs ten unordered genuine pairs for one star. Its existence is a premise, never a completion signal.

A receipt of a known chart value, a matching positive event, and the fact that every enabled encounter occurred remain separate predicates. Deleting an unobservable parent cell preserves every measurement above. [Origin 27](receipt/peer/Origin27.md) already supplies this countermodel.


### A third repair price when the event itself matters

There is a different, sharper price if the delivery is **genuinely fresh maker pairs**, as in Origin 34. Require a minimum list of $d/2$ successful productions, each with authenticated freshness of both makers. Permit ordinary signed queries for acquisition and a separate blind additive production of two addressed inputs. The production is charged and returns no additional observations. It must be valid in every remaining world at issue time. Give the controller access to the required original addresses and the fixed boundary data.

Under this contract the exact extra price is $d$ scalar calls **plus** $d/2$ productions. At termination the issued list determines the world. It is a function of the scalar transcript, so at least $d$ binary replies are necessary on some branch. A single successful production restricts at most two quotient directions, giving the separate production bound. For attainment, the induced symplectic form on $H/\langle z\rangle$ is already fixed by the star because $b\wedge h$ vanishes on $H$. Compute a paired basis there and lift it to any $d$ representatives. Ask each role, adding $z$ to the address exactly on a one. The corrected label is known by $Q(z)=1$ and $b(x)=0$. Within $H$ these corrections preserve all pairings. Actually produce the $d/2$ resulting pairs. Their fresh input labels span the quotient. In rank six this costs four signed contacts and two productions. If a receipt must include *directly measured* zero role facts on the exact two issued addresses, the worst price rises to $2d$ scalar contacts plus $d/2$ productions. An adversary chooses one on each nonconstant role and any feasible polar reply. Every direct zero already follows from the other replies. The latter must have rank $d$ to identify the world, while the required zero receipts cost $d$ more. Reprobe corrected addresses for attainment. This gives two distinct prices for the same eventual maker list. Neither experiment identifies arbitrary historical participants.
