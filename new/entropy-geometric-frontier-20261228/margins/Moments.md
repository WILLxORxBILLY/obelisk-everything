# The two balances have five independent coordinates

## A return identity before any probability law

Index a finite set by positions with a permutation advancing one stride. Write $y_i$ for the sign $i$ strides later. In the packet this stride is two raw steps. Summation credits every position once, with no independence assumption. For a six-bit mask $a$ in **time order**, $[a]$ sums the product of signs at its set bits, oldest at bit zero. Thus $[a]=[2a]$ whenever $0<a<32$. The [native wiring](native/Native.md) permutes these bits. Sign mask 51 there becomes 45 here.

Use $\sigma=y_0y_2y_3y_5$, with negative read as bit one. The two bits of cut Q read $y_0y_2,y_5$ and those of rim R read $y_0y_4,y_1y_5$. Write $q,r$ for their respective four vectors of signed counts in label order 0 through 3. Let
$$
 (S,P,J,M,T,B)=([45],[5],[13],[1],[15],[17]).
$$
Apply the four character rows in order constant, first bit, second bit, product. Multiplication by the sign gives masks $(45,40,13,8)$ on Q and $(45,60,15,30)$ on R. Shifting products inside sums and using the integer Hadamard identity gives
$$
 Hq=(S,P,J,M),\quad Hr=(S,T,T,T),\quad
 4(\|q\|^2+\|r\|^2)=2S^2+P^2+J^2+M^2+3T^2.
$$
Hence both vanish exactly when the first **five** totals vanish. With $b_i=y_i y_{i+2}$, $P$ is its sum and $T,B,S$ are its unnormalized autocorrelations at strides one, two and three. The two unsigned rim coordinates each have total $B$. This is the extra condition for the directional centre. In particular a centred picture alone cannot certify either marginal.

These five constraints are independent even with the centre fixed, in the sense of linear tests on unrestricted cyclic stocks. [Six separate perturbations](lean/Cases.lean) work already at length 20. More generally, on six-tap stocks the shifts above are exactly flow conservation. Fourier inversion on five bits equates prefix and suffix stocks precisely when every character total agrees. Prescribe one small rational coefficient per shift class, starting from positive constant stock. Invert and clear denominators. The resulting positive integer circulation admits a single Euler tour by connectivity. Thus the five coordinates vary in a full rational neighbourhood at normalized scale. This prices linear equations, not arbitrary encodings of bounded data or nonlinear tests. Equal coverage of every consecutive seven-raw-bit block kills $P,J,M,T,B$ together. Only $S$ survives, and every charge is then $S/4$.

## One more comparison after the public pair

Joint **unsigned** Q,R stock determines $P,M$ and $J$. For the last, the product of both Q signs and the first R sign has mask 52, a shift of 13. Thus adding the scalar answer total already determines every signed cut cell. The missing rim statistic is precisely $T$. One stride later the next first cut comparison $b_1$ supplies $T=\sum b_0 b_1$. It even determines $\sigma=b_0 b_1(y_1 y_5)$ pointwise. The latter formula requires alignment, without any counting assumption. [The matched pair](lean/Match.lean) exhibits the missing bit and missing statistic. All static functions of the unsigned pair have matching sums on these 24-step streams, while the rim vector changes from zero to $(6,-2,-2,-2)$.

There is a sharp version on the original 512 budget. Keep every one of the 64 six-tap contexts present, the whole unsigned joint histogram, every one-, two- and three-tap table and the inventory of complete nine-call words. The latter fixes the whole four-tap histogram at mask 45, including $S=0$. Retain literal spacing, allowing a new stream. Then Q always cancels and the **exact** possibilities are
$$
 r=(3T,-T,-T,-T)/4,\qquad T=-128,-112,\ldots,112,128 .
$$
Indeed expand the four-factor product as a product of $1-2u_i$ on bits $u_i$. All terms below degree four are fixed, so the difference from zero is a multiple of 16. At rim label 1 the stock is 48 and each sign needs at least eight occurrences, since three independent linear bits specify label and sign on six taps. This gives $|T|\le128$.

Even fixing the parity of **every** local word leaves exactly the multiples of 32 from $-96$ to $96$. The quartic difference now has an extra factor of two. At rim label 1 the eight negative word multiplicities in the original are a permutation of $(2,7,1,3,6,1,2,2)$ and the positives of $(4,1,3,4,7,1,3,1)$. Positive stock of fixed parity requires at least twelve negatives and ten positives. Thus $|T|\le112$, rounded down to 96. [Integer differences](moves.csv) for every allowed value are independently checked by [reconstructing two closed 256-position trails](panel.py), interleaving them and recounting directly. All labels and taps are checked on the resulting [streams](panel.json). These controls preserve the indicated tables. They need not cover all nine-bit windows. No new stream replaces the archive.

The minimum number of replaced six-tap occurrences for a nonzero change is 12, or 24 with parities fixed. Each replacement changes the sum of absolute rim discrepancies by at most two, giving $3|T|/4$. The first nonzero examples attain both bounds. This is distance between histograms. It does not price bit edits, actuator steps or source access.

## From integer charge to the December fold

Only now take the declared finite counting law. For any label with stock $n_i>0$ and signed total $w_i$, set $m_i=w_i/n_i$. With $N=\sum n_i$, the F09 operation in the counting representation multiplies by $\sigma$ and averages within fibres. On record functions its compression is multiplication by $m_i$. The lost part is multiplication by $\sigma-m_i$. Thus $D=PT_{\sigma}(I-P)T_{\sigma}P=L^*L$ has diagonal $1-m_i^2$ on that subspace. Here $P$ denotes conditional projection, independent of the earlier pair sum. The quarter-turn condition in the actual sign plane is zero inner product of a normalized fibre indicator with its signed image, exactly $m_i=0$. This invokes the supplied chart for the reading only.

With $g(x)=h_2((1+x)/2)$, the means are
$$
 U=1-\sum_i w_i^2/(N n_i),\qquad C=\sum_i n_i g(m_i)/N.
$$
Each equals one precisely at zero charge on every attained cell. In the fixed-table family
$$
 U_R=1-\frac{T^2}{16\cdot512}\left(\frac{10}{208}+\frac2{48}\right).
$$
At $|T|=128$ this gives $32/39$ while $U_Q=1$. Exact entropy brackets follow from comparing integer powers of $\prod n_i^{n_i}/\prod n_{i,\pm}^{n_{i,\pm}}$ to powers of two, with zero counts omitted. They represent arithmetic resolution only. The archive cancels each marginal yet fails on the joint label. Sharing a record changes the reading.

Keep 269 positive and 17 negative flats at weight 512, and use the same panel on all eight active names with total weight 512 each, labels read within names. Then
$$
 d=\left|6/7+4S/(147N)\right|,\quad U_* = 4U/147,\quad r^2=d^2+U_*.
$$
Here $r$ is the historical radius. The fold sends annulus area $\pi(r^2-d^2)$ to a disc of radius $\sqrt{U_*}$. At $S=0$, $3r^4-64U_*$ decreases strictly to zero at $U=1$, giving the [counted crossing](../cycles/Packet.md) $16/21$ for $k=4/\sqrt3$. A changed $S$ changes the depth too. Spectral $g(r)$, axial $g(d)$, conditional entropy and joint entropy including the record remain distinct. The continuous maximum of spectral plus conditional requires $d=0$, $r^2=1/2$ and $|m_i|=1/\sqrt2$ throughout, by strict concavity of $g(\sqrt x)$ applied twice. Finite integer counts preclude this irrational magnitude. The [historical reconstruction](Replay.md) motivates the question. It supplies no occurrence rule.
