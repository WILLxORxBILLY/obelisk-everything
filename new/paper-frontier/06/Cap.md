# N2b · Sharp constant under an entry cap

Continue [N2](Stability.md) with $k\ge3$. The proof also works for $k=2$ **if** a cap $1/2$ is imposed. In that case use Lemma 8.2 to select the two entries. The cap removes all internal tilts at zero leakage.

## A dimension-independent first variation

Fix a retained row, write $m=1/k$ and let $\delta$ be the mass outside its chosen $k$-set. Every large entry has shortfall at most $\delta$, since the shortfalls sum to $\delta$. Write $A$ for the normalized internal row and $U$ for the uniform vector on the set. Let $R$ be Nguyen's optimized row factor. Then
$$\log R(a)=\log R(U)-\delta+O_k(\delta^{1+1/k}).$$
The error is uniform even with arbitrarily many small entries.

**Proof.** First $\log R(A)=\log R(U)+O_k(\delta^2)$. Indeed $\|A-U\|_1=O_k(\delta)$. Evaluating at $U$ costs $O_k(\delta^2)$ by Taylor expansion with zero linear term. Conversely by [Nguyen Lemma 2.2 and (2.4)](https://arxiv.org/pdf/2612.40351v1#page=6), $\Lambda-H/2$ is concave and symmetric, so $\Lambda(q)\le\Lambda(U)-D(q\Vert U)/2$. The extra linear term $(q-U)\cdot\log(A/U)$ is at most $O_k(\delta)\|q-U\|_1$. Absorb it with Pinsker.

For $0<\delta<1/2$ write $a=((1-\delta)A,\delta b)$ and trial marginal $p=((1-y)q,yw)$. In the Bernoulli integral for $L$ concavity of $-x\log x$ gives a special bonus whenever the internal subset is empty. Then the tail contributes $yw(S_t)\log(1/y)$ beyond the convex combination. Its mean on this event, weighted by the event probability, is $(1-t)^k yt\log(1/y)$. Therefore
$$L(p)\ge (1-y)L(q)+y L(w)+\frac{y\log(1/y)}{k+1}.$$
Since $\log R(b)\le0$ from $\Lambda\le H$, put $C=\log R(A)+\log(1-\delta)$ to obtain
$$\Phi_a(p)\le C+y(1-C+\log\delta)+\frac{k}{k+1}y\log(1/y).$$
The increment maximized even over all $y>0$ is $O_k(\delta^{1+1/k})$ by differentiation, since $C$ stays bounded. Taking $y=0$ gives $C$. This proves the expansion, including $\delta=0$ by direct evaluation.

## Matching leading terms

Taylor expansion of $\sum f(a_j)$ around the flat row gives a change of $\log(1-m)\delta+O_k(\delta^2)$ since $f'(0)-f'(m)=\log(1-m)$ and the tail square sum is at most $\delta^2$. Thus
$$d_i\ge c_k\delta-O_k(\delta^{1+1/k}),\qquad c_k=1+\log(1-m)>0.$$
A retained block failing threshold $t$ has at least one row with $\delta>t$. For total block cost $O(t)$ these leakages tend uniformly to zero by the selection estimates. Blocks costing more than $2t$ already suffice. Hence each failure costs at least $(c_k-o(1))t$. Adding $O_k(D)$ missing blocks proves the upper common tolerance $\sqrt{\epsilon/c_k}(1+o(1))$.

For a matching example start with flat disjoint blocks. Pair up just over $tn$ **individual** blocks, choosing the count even. In each selected block reduce entry $(1,1)$ by $h>t$ and send $h$ to the first column of its partner from that same first row. This preserves both margins and the cap. Relative to two intact blocks the permanent factor is exactly
$$(1-h)^2+h^2.$$
Indeed zero cross edges contribute the first term by linearity in each modified row. Both crosses contribute the second since the flat first minor equals the flat permanent. One cross is impossible. Thus the deficit per affected block is
$$f(m-h)-f(m)+f(h)-\tfrac12\log((1-h)^2+h^2)=c_k h+O_k(h^2).$$
For small $t$ and $h$ close to $t$, outside entries never qualify, so each affected block is lost. Take $t$ any fixed relative fraction below $\sqrt{\epsilon/c_k}$, then $h/t$ close enough to one and $n$ sufficiently large. This defeats tolerance $t$. The same sharp leading constant holds with double stochasticity imposed. The cap at $k=2$ changes even the exponent of the **uncapped** theorem.
