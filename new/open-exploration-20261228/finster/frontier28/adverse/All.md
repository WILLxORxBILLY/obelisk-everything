# 185A · Nonorthogonal mixed stars, two-sided splitting and a charged wedge reserve

[Main transfer](README.md) · [Matching and PSD proof 175](../../coherence27/balanced/README.md) · [Exact check](all.py) · [Type table](all.log)

## Result

At the crossing allow the **whole 222-ray system** of 175 as the signed directions, all six stars together. Take the labels, arbitrary dependence, radius range $1\le r^2\le5/2$, split moments (1) and notation of 185. Add just the restriction $x\le1/100$, where $x=E p_+^2/(1+r)^2$. This ceiling is on the conditional second moment. Individual splits can still reach singularity. Then, on the trace-square law of shapes,
$$
 L-.94\ \ge\ \frac{E x}{400} + \frac{1}{100}E[r^2t^2\,1_{z>0}],
 \qquad z=|U\wedge V|^2 ,
$$
where U,V in the wedge stand for the simple unit bivectors of the sign involutions. Thus $S+(7/172)T\ge47/2752$. The only equality laws in this frame are the six W and twelve D populations. The statement permits a common unitary conjugation. The [other split transfer](../trace/README.md) uses different radii and spectral assumptions.

## The missing cross interaction

Choose a chart for each shared axis by taking its smaller endpoint. Let $\delta$ be the signed angular shift of the pairwise transport in 175, so the transported dot is $m+\delta$. With $f(v)=[(1+rtv)^2-u]_+$ set
$$
 C_{\rm tr}=.14u+E_{\rm match} f(m+\delta).
$$
By §§2–4 of 175 **the integrated transported price itself** is at least $.94$ under any reweighting of the iid law on these balanced directions and radii. Indeed their radial lower kernel uses only the transported dot and is PSD after averaging. The wedge surplus in 175 is extra and is not needed for that lower bound. There is no shared random matching of all charts.

For $z=0$ the pair has scalar anticommutator and $C_{\rm tr}=C_0$. Thus (3) of 185 holds with no change, including pairs in different charts. For $z>0$ we will show the same inequality with $C_{\rm tr}$ instead of $C_0$ and an additional $.01r^2t^2$ on the right. Integrate and tilt the balanced law by $(1+.52x)/N$ as in 185. The result follows. At equality there is no splitting and no nonzero wedge on sampled pairs. The actual and transported prices now agree, so the equality classification of 175 applies. Restoring physical trace uses the same positive-trace argument.

### Step 1. Reserve at zero splitting

The balanced second product trace is
$$
 P_0=2(h^2+r^2t^2 z)-u
$$
by the two block cosines $m\pm\sqrt z$. The signed matching shift has zero mean and second moment $z/3$ by expanding the two skew swap contributions. Each residual unordered pair enters the matching with probability $1/3$ and the residual squared minors sum to z. Hence
$$
 \frac{P_0/2-.36u-C_{\rm tr}}{r^2t^2}
 =\frac23 z - E_{\rm match}\frac{[u-(1+rt(m+\delta))^2]_+}{r^2t^2}.
$$
The subtraction is at most $.36$ times the probability the transported dot lies in $(-1,.2)$. Indeed $u/(r^2t^2)\le.36$ and $1/(rt)\ge.4$. The hinge cannot be closed at dot $-1$ with positive subtraction since $(1-rt)^2-u=(r-t)^2$.

| z | m | Shift distribution | Lower reserve |
|---:|---:|---|---:|
| $12/25$ | $\pm1/5$ | $\pm2/5$ fairly | $7/50$ |
| $3/5$ | $0$ | $\pm1/\sqrt5$ fairly | $11/50$ |
| $16/25$ | $-1/5$ | $\pm4/5$ each with $1/6$, else zero | $14/75$ |
| $16/25$ | $1/5$ | same | $11/30$ |
| $1$ | $0$ | $\pm1$ each with $1/6$, else zero | $32/75$ |

The exact [reader](all.py) constructs all 222 rays and checks every unordered pair against the twelve signed perfect matchings for different charts. All comparisons with the thresholds use signed integer numerators and known squared denominators. The worst reserve is $.14$.

### Step 2. Cost of splitting and tilting

Write $P=E\tau(XYXY)$ and $\ell=.01001$, $e=1/16384$. The split operators divided by $a=1+r,b=1+t$ have conditional second moments in squared operator norm at most $\ell$ by 185, normalized conditional means of operator norm at most $e/10$, and normalized second moments in squared trace norm $\tau Z^2/a^2$ at most $\ell/2$ (and likewise for the second label). The two normalized unsplit shapes have operator norm one. By expanding the four factors and using independence,
$$
 |P-P_0|/(a^2b^2)\le4e/10+4e^2/100+\ell+4e\ell/10+\ell^2=:q.
$$
These are respectively the four linear terms, four terms with one split from each site, two terms with both splits on the same site, four cubic terms and one quartic term. Use trace Cauchy for the two terms on the same site and operator norms for the rest.

Since $a^2 b^2\le16r^2t^2$, the first bound of (4) in 185 now charges the normalized error $8q+.36G/(r^2t^2)$ with $G/(r^2t^2)\le.36(.705/50+.01/10000)$. The reweighting costs at most $4[(1+.52/100)^2-1]$ in these units because $C_{\rm tr}\le(1+rt)^2\le4r^2t^2$. Together these errors cost at most $40833685641697/327680000000000<.125$. The remaining reserve exceeds $.01+(x+y)/800$, which proves the claim since $r^2t^2\ge1$.

Run **python3 -B all.py** in this directory and compare with **all.log**. The finite enumeration is for a proof integral, not a physical protocol. No independence assumption beyond sampling from the one common law is needed for the actual matrices.
