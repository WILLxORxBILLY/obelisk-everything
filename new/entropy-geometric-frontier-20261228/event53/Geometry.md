# A receipt that changes the geometry only in retrospect

## The joint experiment

Keep the [actual 4,382 rows](../marked/packet.csv), [512 ordered phases](../cycle/winner.txt), 269 positive and 17 negative inactive flats with 512 units each, and eight active names of 512 unit words each. Use the same [declared preparation](../attach52/Geometry.md) of one stationary trial per active word, selecting which comes first in the two genuine exchanges by $s_i,s_{i+k}$. A one orders u first. Put
$$
 X=(-1)^{s_i},\qquad Y=(-1)^{s_{i+k}},\qquad
 T=(-1)^{s_i+s_{i+4}+s_{i+6}+s_{i+10}} .
$$
X is the original sign, T the four-slide sign by [mask 51](../marked/Bridge.md). This comparison of histories **supplies** the selector, phase addresses and counting. It neither derives an occurrence law nor grants control over actual consumption.

Replay either of the two permission implementations on the four orders. Each state determines exactly the completed subset. Swapping adjacent calls changes this subset only between the two calls. At cut 12 the entire state encodes just X among the two choices. At 15 it encodes just Y. At every other cut it is identical across the four. The [trace](phase.json) verifies all 37 states per path and every grade. This conclusion concerns the permission state and logical monitor. Keeping the selector or a transcript as well would enlarge the observation.

## Exact temporal loss

Condition on an active name. All three signs are balanced and $E(TX)=0$ by [direct enumeration](phase.py). Let $a=E(XY), b=E(TY), c=E(TXY)$. For $k\ne0$ all four pairs occur. For a retained observation Z let $\lambda(Z)=E[E(T\mid Z)^2]$. Thus $\lambda(X)=0$ and $\lambda(Y)=b^2$. The joint loss is
$$
 \lambda(X,Y)=\frac{b^2+c^2}{1-a^2}
             = b^2+\frac{c^2+a^2 b^2}{1-a^2}.
$$
Indeed the mass of the cell $(x,y)$ is $(1+axy)/4$ and its charge $(by+cxy)/4$. Divide the squared charge by the mass and sum. Equivalently the extra term is $E[(E(T\mid X,Y)-E(T\mid Y))^2]$. The formula holds for every balanced triple with the given orthogonality and $|a|<1$. When $|a|=1$, Y equals X up to sign and both losses vanish.

Thus every single cut preserves the centre exactly when $b=0$, while all cuts together preserve it precisely when $b=c=0$. **Sixty-one nonzero lags** have perfect cancellation at every single cut and fail after retaining two cuts. At lag 26 each cell has 128 phases. The charges in replay order are $-10,10,10,-10$. The joint loss is $25/4096$ while every individual loss vanishes. This ambiguity needs exactly two binary instants within this protocol. One retained parity XY already captures the entire loss at 26. Reconstructing the two choices themselves takes four states. Lag 3 has the same four equal counts and zero joint loss. Lag 4 has a single-cut loss $1/256$. Exactly seven nonzero lags preserve the crossing jointly. For the original sign X, cut 12 is already complete disclosure. If one state must generate all successive X bits with no new input, nine bits distinguish all 512 phases.

## The December 21 interpretation

Take P to be conditional expectation on name and retained observation with the declared counting inner product, T also sign multiplication. The [F09 residual](../marked/Geometry.md) is $D=PT(I-P)TP=L^*L$ with $L=(I-P)TP$. On visible functions it multiplies by $1-\mu^2$ on each cell of sign mean $\mu$. On a mixed cell, zero charge gives perpendicularity and a quarter turn for $(2P-I)T$ on the plane of the constant and the sign. Thus at lag 26 a recorder can lose the active quarter turns despite perfect [05:47 cancellation](../marked/Arc.md) at every isolated cut. The actual service can reuse its current state and forget earlier cuts. Exact history retention changes the question.

On all eight active names together
$$
 d=6/7,\quad U=(4/147)(1-\lambda),\qquad r^2=d^2+U .
$$
The feet are $(d,1-d)$ and $(r,1-r)$, the squared folded distance is U, and the sphere and unit cylinder have area element $|dd|\,d\theta$. The crossing $64U=3r^4$ holds precisely at $\lambda=0$, by strict increase of the difference on this interval. Thus $r^2=16/21$ at each isolated cut of lag 26 and $38221/50176$ on the retained pair.

Write $g(x)=h_2((1+x)/2)$. Axial entropy $g(d)$ is unchanged. Spectral $g(r)$ increases with loss, conditional $E g(\mu)$ is maximal at zero loss under these refinements, and joint entropy adds the record entropy to the conditional one. In the continuous closure, $E\mu^2=1+d^2-r^2$. Strict concavity of $g(\sqrt t)$, by the power series of binary entropy, gives the sum bound $2g(\sqrt{(1+d^2)/2})$. Its global maximum has $d=0,r^2=1/2,|\mu|=1/\sqrt2$ with balanced orientations. The counted crossing and physical stock return solve different equations from this continuous maximum. None selects a history.
