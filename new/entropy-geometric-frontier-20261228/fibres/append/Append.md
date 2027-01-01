# When the rank really certifies the crossing

## One grammar, two projections

Use the [peer fixed-quota language](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/FORWARD-BACKWARD-RANK-DEFECT-20270101.md) with two paid hits of A through D each and the stationary E issue after hit four. All comparisons, refusals and exact suffix legality are preserved. Let $v$ record multiplicities including E, $h$ an attained prefix, $w$ a legal suffix and $a_h$ its prefix inversion sign. For the legal concatenations in one profile the terminal sign is $a_h b_w$. Indeed, inversions across the join count ordered letter pairs from the two complementary histograms, so this factor can be absorbed into $b_w$. The completed word is the case in the terminal experiment. The live prefix is the case in the current-charge experiment.

The [peer replay](peer.cjs) and [new checks](append.py) give 44 terminals and a 231 by 231 legal completion matrix $H$, with illegal entries zero. Each suffix column is the prefix sign restricted to one profile up to sign. Thus the 60 disjoint rank-one blocks have unsigned and signed column spaces related by sign multiplication $T$. For any positive counts on the distinct prefixes take the weighted conditional projector $P$ on profiles. The signed projector is $TPT$, hence the compression residual is $P(I-TPT)P$. One count per distinct prefix gives 35 eigenvalues zero, 6 equal to one and 19 strictly intermediate on the 60 profile directions. The trace is $618769/27225$ and the reading on the constant unit vector is $29236/38115$. The 25 mixed profiles contribute exactly 25 new directions to the union of the two spans.

Raw scalar suffix totals have rank 60. Adding total stock raises it to 61 since a mixed cell prevents synthesizing the unit. Squaring a suffix column gives the profile indicator. A pure cell already supplies that indicator, and the 25 mixed indicators have only their sum known from stock and pure cells. Thus **24 additional independent square totals** suffice and are necessary. There are 85 distinct signed rows and 146 hidden linear population directions survive every such product. A categorical reading including refusal gives the square at once, so categorical first-order rank is already 85. Products concern the same prefix. Products of totals do not isolate it.

## The incoming edge identity

Select any finite counts on histories at a target profile $t$. Use the formal weighted vector representation with orthonormal history axes. Let $p$ be the vector of square roots of within-profile shares and $s=Tp$. Incoming edges $e$ partition the histories by their last issue, with shares $q_e$. Let $s_e$ be the restriction of $s$ to the edge normalized to length one, and $m_e$ the mean sign there. Zero-mass edges are omitted. Squared losses against $s$ and $p$ respectively are
$$
 D_{s,e}=1-q_e,\qquad D_{0,e}=1-q_e m_e^2.
$$
These follow from overlaps $\sqrt{q_e}$ and $\sqrt{q_e}m_e$. With $m_t=\sum_e q_e m_e$, the exact signed F09 identity is
$$
 1-m_t^2=\sum_e (D_{0,e}-D_{s,e})+
                 \sum_e q_e(m_e-m_t)^2 .
$$
The two terms are residual within the incoming edges and loss on disclosing the edge. The analogous entropy split is the average incoming sign entropy plus the mutual information with the last issue. Balance before disclosing the issue requires $\sum q_e m_e=0$. Balance after disclosure requires every $m_e=0$. For one count per distinct prefix, $q_e=n_v/n_t$ from predecessor $v$, so the first loss recovers the peer append defect exactly. Among 85 edges 37 have zero defect and two reach $10/11$.

Under a completion-count law, an ordinary unconditioned append need not deliver $s_e$. Let $\alpha$ denote the source profile distribution on prefixes and $\beta$ its conditional distribution given this actual next issue. A profile-dependent sign multiplier transports source inversion sign. The squared loss to the target signed direction for append on the whole source is
$$
 1-q_e B^2,\qquad B=\sum_h\sqrt{\alpha_h\beta_h}.
$$
This assumes the issue is admissible on the entire source profile, as verified here. Substitution gives the overlap up to sign. The excess over $D_{s,e}$ vanishes exactly when $\alpha=\beta$ by equality in Cauchy-Schwarz. The [data](data.json) give both mean losses over incoming edges at each cut and an exact test, the weighted mean of $\sum_h(\beta_h-\alpha_h)^2/\alpha_h$. This last number witnesses mismatch and need not equal the excess itself.

For a declared terminal inventory let $N_{hw}$ count the completions in a profile. With zero rows and columns dropped, its rank is one precisely for conditional independence of past and full future given that profile. Summing ranks over profiles gives the rank of the count-weighted signed completion matrix by disjoint supports and sign factorization. Rank one per block at every cut is equivalent to zero append mismatch on every attained edge. In one direction marginalize the suffix. In the other multiply successive next-issue conditionals, since the next profile is determined by the current profile and issue. This claim uses the counted forward law. In the 44-word panel with one credit per completion, the sum of ranks is 60. In the attached 16-route panel with equal credits it is 20. With the original 512 phase counts on those very routes it is 28.

## A rank test with a specified sign

Let $B$ now denote the matrix grouping rows by prefix sign within a profile. At a cut, the signed future record $Q$ retains profile and prefix sign. Reversible history $P_{\rm hist}$ retains the actual prefix. For terminal conditional sign entropy to equal one in this profile the exact tests at the three resolutions are respectively
$$
 a^\top N b=0,\qquad BN b=0,\qquad N b=0 .
$$
These are the discrepancies for profile, $Q$ and exact prefix, using invertibility of the retained sign multiplier in the latter two. The same tests characterize unit conditional variance. For any required family of suffix contrasts spanning $\ker(BN)$, their simultaneous cancellation on every prefix is equivalent to
$$
 \operatorname{rank}N=\operatorname{rank}(BN).
$$
Indeed $\ker N\subseteq\ker(BN)$ and the missing rank is exactly the dimension of $N(\ker(BN))$. For a specified smaller family only its image matters. Equality of ranks then suffices but can be excessive.

At cut four in the [actual outward-only menu](../../service/Phase.md) use row order ABCD, ADCB, CBAD, CDAB and column order BADC, BCDA, DABC, DCBA after E. Then
$$
 N=\begin{pmatrix}
 30&26&34&38\\36&32&28&32\\34&38&30&26\\28&32&36&32
 \end{pmatrix},\qquad
 BN=\begin{pmatrix}58&58&70&70\\70&70&58&58\end{pmatrix}.
$$
The menu lets each phase keep its command or flip both outward choice bits before issue, retaining the return and terminal sign. Thus $BN$ is fixed even if rows change. Its kernel is spanned by $u=(1,-1,0,0)^\top$ and $v=(0,0,1,-1)^\top$. At cuts four and five the signed contrast is $u-v$. At six the first return letter has separated these blocks. Simultaneous fair exact-prefix cells at six require **both** $Nu=Nv=0$. This is equivalent to rank two at cut four, and also to total rank two at six. Each two-column block must have rank one, which forces identical columns by the fixed equal column sums. The criterion works for all menu assignments. With the calibrated inactive names it is exactly the test for $r^2=16/21$ at six. The [seven previous designs](append.log) include both successes and failures.

For a quantitative version let $n_i,m_j$ be row and column sums and $Z=\sum n_i$. The matrix with entries $N_{ij}/\sqrt{n_i m_j}$ has the unit direction of the margins as a singular pair. Its remaining squared singular values sum to $\sum_{ij}N_{ij}^2/(n_i m_j)-1$, the Pearson divergence from the product of margins. In a two-column block with equal column sums this is exactly
$$
 \frac1Z\sum_i\frac{(N_{i1}-N_{i2})^2}{n_i}=1-U(P_{\rm hist}).
$$
The two attained blocks at six each give $169/42840$. The same number measures Pearson mismatch for the next issue into seven. The reversible-prefix entropy then drops to zero because the remaining path is fixed. At four the total Pearson divergence is instead $7/512$, and its orientation relative to $b$ matters.

## An isospectral control on the same 512 signs

Exchange the last two **multiplicity columns** in the displayed $N$. Realize the new counts by transferring four occurrences in each of four transfers between opposite rows of the same inversion sign within the same return column. The [two route arrays](data.json) witness all 512 original answers individually. Exactly 16 changes are needed to produce that table, by half the entrywise absolute difference. They are also minimal for prefix fairness at four with this menu. The four signed discrepancies have total absolute value 32 and one reassignment can remove at most two.

At every cut the two laws have identical profile and profile-edge masses, current inversion counts by profile, weighted ranks, and spectra of normalized completion blocks as multisets. Through cut two there is only one row per block. At cuts three through five the two columns permute. At six they permute within one block. Thereafter there is just one column per block. The mean unconditioned append loss also agrees. Through five the relevant history weights agree. At six they still agree because the two D columns sum to the same vector. At seven the two next-letter posterior vectors are exchanged with equal edge weights, and later each next issue is fixed by profile. Raw unnormalized Gram spectra can differ at eight, as the exact characteristic-polynomial check confirms.

Yet $Nb$ changes from $(8,8,-8,-8)^\top$ to zero. At cuts four and five the signed record is fair for both while the reversible prefix moves from $U=255/256$ to $1$. At two and three even the signed record distinguishes the experiments by conditional bias. At six both keep the same nonzero gap. Thus rank detects the peak when all missing contrasts are tested, while even the entire normalized spectrum can miss the peak for an individual sign. No exposure schedule or physical right to change the issued words follows from this calculation.

Run `bash verify.sh` in this directory for the peer replay, exact recount and controls. In the source checkout add `--full` for [pinned objects](pins.txt).
