# 29.20 · Derive the reader from moving cases

Use the [shared construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/749973e6447c9ebb7b4337511f29acb87ca19909/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md). Take the ten supplied masks
$$
 24,\ 205,\ 242,\ 132,\ 96,\ 144,\ 72,\ 88,\ 152,\ 219 .
$$
Read grade $a$ against each by binary dot product. The resulting even ten-bit word has half weight $q(a)$ modulo two. Two words' intersection parity is $B(a,b)$. This is cancellation of each read and failure of cancellation on its Boolean product. It recovers the square and commutator of the ordered even word in anticommuting letters. Choosing that word algebra and choosing these cases remain inputs. The parity construction alone supplies no scalar phase reference.

Represent a case by the unique grade $x$ giving its read as $B(a,x)$ for every $a$. These are ten members of $E$. Realize each as $u+v$ of actual occupied grades, with 56 choices. Under the same simultaneous turn of $u,v$ its update is forced by all co-moving comparisons. The unordered ten-set moves accordingly. From this start [cells.py](cells.py) generates exactly 12,096 charts by eight turns, recomputes the two perpendicular five-sets in each and checks all 120 charged word weights, twenty of weight two and one hundred of weight six.

Two contracts now meet. A selected position gives a hidden nonzero even difference. A uniform draw within a chosen chart gives the counted read on that chart. We will prove the obstruction for both. The distribution of charts and the selection of a position are supplied separately. We do not deduce either from the existence of the atlas.

<!-- page -->

## 29.21 · A single 50-dimensional obstruction

On the 135 positions let $C$ and $R$ be as in 29.8. Let $L$ be the chart by position incidence matrix, $D$ the same table with opposite signs in the two five-sets, and $T_{xi}=\chi_i(x)$ on the 120 charged columns. Put $J_0=\mathbf1\mathbf1^\top$. Direct counting gives
$$
\begin{aligned}
 L^\top L &=832I+64J_0-8C,\\
 D^\top D &=960I-64J_0+120C,\\
 TT^\top &=128I-8J_0+16C .
\end{aligned}
$$
Each point occurs 896 times. Distinct points paired to one occur together 56 times in the same field, those paired to zero 64 times across fields. For the last equality sum the charged characters. These counts are regenerated from the ten masks.

On the constants, the $+4$ space and the $-8$ space the last operator has eigenvalues $72,192,0$. The second has $0,1440,0$. Therefore **the following spaces are identical**:
$$
 \ker T^\top
 =\ker D\cap\mathbf1^\perp
 =\operatorname{im}R,\qquad
 108R=36I-9C+4J_0.
$$
This is both the invisible signed perturbation of a distribution for every one-time charged read and the missing projector of the calibrated first release. The centered five-field contrasts determine the visible nonconstant part. In particular one can build the projector as $I-J_0/135-D^\top D/1440$. On the other hand $L^\top L$ is invertible and acts by 896 on the blind space. Actual whole-chart lotteries can realize its perturbations near uniform. This is a linear identity. It does not convert a classical read of a chart into coherent access to 135 coordinates.

<!-- page -->

## 29.22 · Smallest indistinguishable laws in every plus rank

Take any nonzero real difference $f$ of distributions on the nonzero singular positions with all charged means equal. Extend by zero. The full character transform $\widehat f$ vanishes on odd positions and at zero. On the remaining positions it equals $s f$. Indeed the restricted charged Gram is $(N/2)I-(s/2)(J_0-2C)$ by summing the odd characters. Thus the usual Fourier support bound is tight only at a special configuration here.

At an entry of maximum modulus $m$, $sm\le |\operatorname{supp} f|m$. In fact each sign needs at least $s/2$ positions. For any positive entry, $Cf=-(s/2)f$ bounds its value by $2/s$ times the negative mass. Sum over positives and interchange signs. At equality on both sides the two parts are constant and all opposite pairs compare to one, all within-part pairs to zero. This also suffices.

Here is the complete minimal form. Each side spans a totally singular space of dimension at most $r$. Having $2^{r-1}$ nonzero positions forces dimension $r$. In the first span, pairing to one against any member of the second picks exactly the first side. Hence the side is an affine half of the span. Its differences span an $(r-1)$-space perpendicular to the second span, so lie in both. The halves are the two complements of the common intersection. Conversely choose a totally singular $(r-1)$-space and the two maximal extensions in its hyperbolic plane quotient. Their complements meet every equality condition. Two exterior probability laws with these disjoint supports have to be uniform. For $s=16$ this is **eight against eight**, even with every possible charged detector. The minimum is for positions, without a claim of minimum chart count.

<!-- page -->

## 29.23 · Two instants of the very same question

Take the detector $B(1,x)$, permitted nondestructively at any cut. Implement by two current endpoint comparisons and one `other`. With any common prelude, no pair one elementary turn apart improves the marginal test on the blind space. The product of two signs reads the sum of the two pulled-back labels. That sum before transporting through the prelude is zero or the odd actor used. Full two-bit cell probabilities are affine combinations of the two means, their product mean and mass.

After actors 2 then 4 this sum is $1+T_2T_4(1)=6$, nonzero even. The following uniform sets have identical marginal laws and opposite parities, each result itself fair at both taps.
$$
\begin{aligned}
 + &:6,15,102,111,150,159,246,255\\
 - &:38,47,70,79,182,191,214,223 .
\end{aligned}
$$
All nonzero even labels are obtained from 6 by the shared turns. Thus just one gap pattern with arbitrary prelude removes the entire kernel. Each two-time law contributes at most one new number once all marginals are known. **Exactly 50** additional such scalar expectations are necessary and sufficient on arbitrary interior laws. A deterministic selection based on previous exact values cannot beat that count. Follow the uniform branch and perturb along the residual kernel. [cells.json](data/cells.json) gives 50 prelude words.

This is the within-run distinction of December 21. Redrawing the hidden grade from the same initial law independently for each tap destroys the product mean and leaves all these laws equal. The sign product here is XOR of bits. If a Boolean intersection is requested it costs one `change` and also determines the product mean with the marginals. Either operation requires a common identified sample. Even one changed endpoint between readings outside the stated moves need not respect the theorem.

<!-- page -->

## 29.24 · Six turns, even against adaptive full logging

Depth counts shared commands before or between readings. The instrument sees only the same fixed detector, on any subset of cuts including the initial cut. Repeated reads there are idempotent. For a fixed command word, all transcript probabilities are equivalent by binary Fourier inversion to expectations of all products of the selected signs. Even adaptive interrogation adds no linear information beyond this family. The probability of each leaf is the probability of its specified answers along its own fixed path. External randomized policies mix these probabilities, provided their randomness is independent of the hidden draw.

Let $U_{n,j}$ hold pulled-back labels of products of at most $j$ signs in at most $n$ turns. At depth zero take $\{0,1\}$ if $j>0$, otherwise $\{0\}$. For $j>0$ prepend one of the eight actors $i$. Take the union of
$$
 U_{n,j},\quad T_i U_{n,j},\quad 1+T_i U_{n,j-1}.
$$
For the full tape both child sets are unrestricted. This recurrence is exact by reading or skipping cut zero. Restrict the resulting character rows to the same 135 positions.

| Depth | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Two taps, rank | 2 | 8 | 26 | 63 | 113 | 131 | 135 |
| Full tape, rank | 2 | 8 | 26 | 69 | 122 | 133 | 135 |
| Full tape on blind space | 0 | 0 | 3 | 15 | 39 | 48 | 50 |

[Exact elimination](timebank.py) uses a nonzero prime minor for each lower bound and lifts every free column relation to checked integer zero for each upper bound. The ranks include normalization. The six-turn basis consists of mass, 84 individual means and 50 pair products. One experiment per expectation suffices **at the level of laws**. Finite noisy data do not determine arbitrary real probabilities exactly.

<!-- page -->

## 29.25 · A deadline witness at minimum support

Write two new eight-element uniform preparations, including their actual paired lifts in [Tape.obl](native/Tape.obl).
$$
\begin{aligned}
 + &:106,108,120,126,131,133,145,151\\
 - &:107,109,121,127,130,132,144,150 .
\end{aligned}
$$
Their unnormalized difference $t$ satisfies $Ct=-8t$. All 210 product labels through five turns have zero pairing with $t$. Even the most general five-turn policy therefore sees identical laws. At six issue
$$
                 8,\ 4,\ 64,\ 32,\ 4,\ 2.
$$
Read after turns **2 and 6**. The two pulled-back questions sum to 106. Each bit alone is fair. Their XOR is constantly zero on the first preparation and constantly one on the second. The one-bit intermediate record is sharp on this schedule without resupplying the first bit. No recording at all leaves only the final marginal. Command sequencing is supplied. Using different later commands to encode the first bit also retains a distinction somewhere.

**Whole-chart version.** For either witness take charts according to the signs of $Lt$. The entries are $+2,0,-2$ with counts $1792,8512,1792$. Uniformly choose one chart of the selected sign and then uniformly choose one of its ten positions. The resulting difference of position laws is $896t/35840=t/40$. Thus the exact same early obstruction holds even with the counted slot rule. The parity mean gap at the indicated time is $16/40=2/5$, giving total variation $1/5$ for the two-bit test and success $3/5$ under equal priors. This is also optimal with unlimited access to that one position because its two distributions already have total variation $1/5$. Seeing the chart directly changes the task. This distinguishes the counted lift from selecting particular positions.

<!-- page -->

## 29.26 · Charge the geometry only if it is live

Suppose instead that a hidden unordered chart moves with the endpoints, and a nondisturbing command reports whether actor 1 is local (weight two) on it. This comparison of counts is an additional interface. On a literal ten-position table the weight takes only 2 and 6, but obtaining that table still costs access. Restrict to simultaneous turns and allow that command before and after every stochastic answer. Supply every chart with every ordered write. There is **no** correlation promise here tying the chosen difference to a slot.

At depths zero through four the numbers of local questions obtainable by pullback are $1,4,16,38,72$. The numbers of distinct Boolean response rows are
$$
                 2,\quad15,\quad984,\quad11179,\quad12096.
$$
[cells.py](cells.py) compares complete packed rows. The two charts in [cells.json](data/cells.json) agree through three, separate by $128,8,1,2$. Thus four is sharp for pair separation. It is not the number of binary answers required to identify a chart.

Distinct charts require orthogonal supports at the same cut because some noiseless continuation separates them. On each chart the trace argument of 29.7 still applies. Therefore the one-answer and two-staged minima are precisely $12096$ times 120 and 255. Store a chart class, permute it and use the conditional construction independently. With three or more answers multiply 256 instead. With no locality release the entire chart can be dropped. Always transporting actor 1 as well would preserve its initial status and cost just a two-valued factor on the product domain. These changes isolate what actually makes the geometry memory. The similar number $12096\cdot256$ in the shared signed lift has a different meaning. Here the 256 refer to occupied differences, without a signed-history obligation.
