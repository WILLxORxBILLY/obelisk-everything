# Eight endpoints keep the star strength at every horizon

The [complete-graph certificate](../endpoint/Endpoint.md) fixes the answer once the full seven-edge star can be reached. A single list of seven signed permutations also closes the shorter horizons. Consequently the six-endpoint loss at budget six disappears entirely for eight endpoints.

Number the eight basis vectors by $y=0,\ldots,7$ in three binary digits. Use the ordinary binary dot product and set

$$
(z_1,\ldots,z_7)=(1,3,6,7,4,5,2),\qquad
M_u e_y=(-1)^{z_u\cdot y}e_{y\oplus u}.
$$

Direct substitution gives $z_u\cdot u=1$ and $z_u\cdot v+z_v\cdot u=1$ for distinct $u,v$. Each $M_u$ is therefore an orthogonal signed permutation squaring to $-I$. They anticommute pairwise. For any $1\le t\le7$ the real matrix

$$Q_t=\frac1{\sqrt t}\sum_{u=1}^t M_u$$

is skew and satisfies $Q_t^2=-I$. The supports are disjoint. Its entries on $(x,y)$ have magnitude $1/\sqrt t$ exactly when $1\le x\oplus y\le t$.

Take $t=\min(k+1,7)$. A required pair $i<j$ satisfies $i+j-3\le k$. In zero-based coordinates $x=i-1$, $y=j-1$, we have

$$1\le x\oplus y\le \min(7,x+y)\le t.$$

Thus every requested entry is present. After a vertex sign switch if required, the [sector construction](../endpoint/Endpoint.md) produces one seed and 64 classical outcomes attaining this common strength. The $t$ available edges at the first endpoint force the matching upper bound. This proves

$$\boxed{b(E_k)=1/\sqrt{\min(k+1,7)}\qquad(N=8).}$$

For every larger even $N$, the same conclusion holds through $k=6$, since the requested endpoints then lie in the first eight. Extend $Q_t$ by orthogonal skew blocks of size two before selecting the parity. The 64-outcome count above concerns $N=8$.

Run **python3 check_eight.py** for the [integer verification](eight.log) of all matrix identities and every distinct horizon.
