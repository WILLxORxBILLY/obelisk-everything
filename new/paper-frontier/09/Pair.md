# Mixed pairs and simultaneous sharpness

The repeated-support test involves different rows as well as different orientations. Write $P(x)=\sqrt{D((a+b)c,(a+b)c,a^2+b^2)}$ for the candidate from [Global](Global.md). For any two normalized band rows x and y on the same support, let h be the three permanental cofactors. We prove
$$
 D(h)\le P(x)P(y).
$$
If the small slots differ, h is dominated by a permutation of $(12,12,10)$. The dual plane at $(3,3,2)/8$ gives $D(h)<19$ by sixth powers, as checked by [Global.fixed](Transport.lean). This is strictly below $4.418^2$. For the original fixture with coincident small slots equality follows from identical large weights. The rest of this proof establishes the additional neighborhood claim.

## Aligned small slots

Rescale each row to make the mean of the two larger weights one. Allow either sign of s and t and write
$$
 x=(1+s,1-s,c),\qquad y=(1-t,1+t,d).
$$
Then $|s|,|t|\le1/3999<0.001$ and $0.333\le c,d\le0.334$ by the band bounds. Up to a swap of its first two entries the cofactor vector is
$$
 h=2(m+\ell,m-\ell,z),\quad m=(c+d)/2,\quad \ell=(ct-ds)/2,\quad z=1+st.
$$
The candidates squared are $2D(c,c,1+s^2)$ and $2D(d,d,1+t^2)$. We use natural logs.

For positive h write $G(h)=\log D(h)$. The maximizing q obeys
$q_i^2/(1-q_i)=C h_i^6$ with $C>0$ fixed by normalization, by [08](../08/Fixture.md). Thus q is smooth by implicit differentiation, and $G'=\sum q_i w_i$ along an affine line with $w_i=h_i'/h_i$. Differentiation gives
$$
 q_i'=q_i\gamma_i(w_i-\bar w),\quad
 \gamma_i=\frac6{2+q_i/(1-q_i)}\le3,\quad
 \bar w=\frac{\sum q_i\gamma_i w_i}{\sum q_i\gamma_i}.
$$
Consequently
$$
 G''=\sum q_i\gamma_i(w_i-\bar w)^2-\sum q_i w_i^2
 \le 2\sum q_i w_i^2 .
$$
For a triple $e^{B_i}\ge\sqrt{q_i}$ because $(q_i+q_j)(q_i+q_k)\ge q_i$. Hence $q_i/h_i^2\le1/D^2$. On the splitting line $(m+l,m-l,z)$ we have $D\ge z\ge0.999$. By symmetry at zero and integration,
$$
 G(m+\ell,m-\ell,z)-G(m,m,z)\le 2.1\ell^2
 \le 0.118(s-t)^2+0.000002(c-d)^2.
$$
Use $ct-ds=c(t-s)+s(c-d)$ and $(a+b)^2\le2(a^2+b^2)$.

## The price of misalignment

Let $f(w)=G(w,w,1)$. At $0.33\le w\le0.34$ write the maximizing probabilities as $(q,q,1-2q)$. The scalar root equation gives $0.07<q<0.09$ by evaluating the endpoints. Differentiation gives
$$
 f'=2q/w,\qquad
 f''=\frac{2q}{w^2}\left(\frac6{3+4q/(1-2q)+q/(1-q)}-1\right).
$$
In particular $0<f'<0.55$, $f''>0.7$. At fixed m, the derivative of $G(m,m,z)$ in z is $(1-2q)/z>0.8$ throughout the required range, where $w=m/z$. Replacing $z=1+st$ by $1+((s+t)/2)^2$ therefore gains at least $0.2(s-t)^2$.

Set $F(c,s)=\log Z+f(c/Z)$ with $Z=1+s^2$. On any line of velocity $(a,b)$ in the rectangle put $w=c/Z$, $l=2sb$, $A=a-wl$. The second derivative is
$$
 \frac{f''A^2-2f'Al-l^2}{Z^2}+\frac{2(1-wf')b^2}{Z}.
$$
Here $w$ stays in the indicated range. Use $1.1|Al|\le0.2A^2+2l^2$, $A^2\ge a^2/2-w^2l^2$ and $|l|\le0.002|b|$. The result exceeds $0.2a^2+1.5b^2$ for a nonzero velocity. The midpoint gap is therefore at least $0.025(c-d)^2+0.1875(s-t)^2$. This and the gain in z pay the entire splitting loss. Exponentiation proves the desired inequality, strictly unless $c=d$ and $s=t$ in the chosen ordering. Thus the optimal two-mark witness exchanges the two large entries, even when they differ.

This curvature argument is a local one. It relies on numerical bounds stated as rational inequalities on the specified rectangle. It makes no global log-convexity claim for D.
