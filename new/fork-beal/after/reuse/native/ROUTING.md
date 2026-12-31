# Checking an anonymous return by its aggregate

[Report 17](../REPORT.md) · [Native replay](README.md) · [Finite data](route.json) · [All-frame construction](routing.py)

## N1. Operational hypothesis

Use [Dynamics §1–§3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) with a separated binary space of even dimension $n\ge4$, nondegenerate alternating pairing $B$, actual independent factors $F=(v_1,\ldots,v_n)$ and disclosed full operator $L=FF^t B$. Set $g=(LB^{-1})^{-1}$ in these coordinates. Thus $g(v_i,v_j)=[i=j]$ and $B(v,w)=g(v,Lw)$. Take $u$ to be the unique representer of $g(v,v)=g(v,u)$ for all $v$, computable with linear equations. It is the sum of the basis, independent of the realization. Put $x=L^{-1}u$. Every resident sees $B(v_i,x)=1$. Both $x$ and $u$ are nonzero and even for $g$, since $g(x,u)=B(x,x)=0$ and $n$ is even.

**Contract tested.** A first visit covers every actual resident once. Each signal $y$ runs through $T_{v_i}$ then $T_x$ and returns through $T_{v_{p(i)}}$ or no turn. Here $T_a z=z+B(a,z)a$. Each first lane has at most one return, allowing skips, aliases and many-to-one routing. The same unknown partial function $p$ serves every launch. Expose just the full XOR of final differences from $y$, against a trusted calibration of $B,L$. Permutations of the whole lane order have no meaning. Demand $p(i)=i$ everywhere. No hidden address, lane output, time tag or elementary mark is supplied to the tester. Reads finish and represent these actual chains. This is a conditional installation model. It does not assert that native syntax enforces the first visits, the receiver set, honest summation, continued service or custody.

## N2. Exact criterion for the fixed all-hit challenge

For launches $y_1,\ldots,y_t$ let $q_i=(B(v_i,y_j))_j$, $c=(B(x,y_j))_j$. The correct raw sum for a single launch is
$$
 R_*(x,y)=Ly+B(u,y)x+B(x,y)u.
$$

**Theorem.** Equality to this public answer on all tests forces identity routing exactly when

* $c\ne 0$,
* each equal-signature class induces a clique of contacts $B(v_i,v_j)=1$ between different members,
* the zero signature occurs at most once.

For one launch write $q_i,c$ for its bits. The first two turns add $q_i v_i+(c+q_i)x$. Summed over the first visits this is $Ly+B(u,y)x$. A return from $i$ to $j$ adds
$$
 (q_j+c+q_i+q_i B(v_i,v_j))v_j.
$$
For correct routing this is $c v_i$. Hence in an accepted transcript each resident must receive the return coefficient word $c$. If $c=0$, dropping all returns passes. Otherwise there is no empty row, so the $n$ possible returns give a permutation. A noncontact edge in that permutation preserves the signature. A contact edge lands at zero. Every cycle containing a contact edge therefore consists solely of zeros, since subsequent edges preserve zero. A nontrivial cycle with only noncontacts requires two equal signatures away from a contact. Both violate the conditions. Conversely two zeros or equal signatures on a noncontact permit their transposition. These obstructions already work against an adaptive tester if its honest path has such signatures. Correct replies on that path depend only on $B,L$ and public choices, so adaptivity cannot lower the worst-case number of launches in this model.

A restricted known frame family needs the condition on every member. A particular physical frame is never read to choose the panel. For the two published twin pairs, sharp simultaneous panels are below. Integers use low-bit-first coordinates.

| Rank | Contacts | $x$ | Tailored $y$ | $c$ | $q$ in E | $q$ in U |
|---:|---:|---:|---|---:|---|---|
| 6 | 5 / 9 | 15 | 19, 53 | 1 | 0 1 2 2 1 3 | 1 0 3 3 1 3 |
| 8 | 12 / 20 | 255 | 206, 188, 250 | 3 | 0 1 2 1 3 4 2 4 | 2 3 0 3 3 4 2 4 |

In E both contact graphs are triangle-free. With $t$ bits the clique and zero conditions can serve at most $1+2(2^t-1)$ residents. This excludes one fewer launch in both cases. These fixed small examples can be checked from the displayed graphs. Finding an optimal coloring for arbitrary restricted families is a different task.

## N3. Exact optimum over all frames with the disclosed operator

No positivity restriction on frames in this theorem. Let $E_1=\ker(L-I)$, $h=\dim E_1$, $s=(h+\dim\operatorname{rad}(g|_{E_1}))/2$. Then the minimum number of all-hit **vector** echo launches certifying routing simultaneously on every such frame is
$$
 t_* = n -
 \begin{cases}
 \max(2,h,s+1),&x\ne u,\\
 \max(h-1,s),&x=u .
 \end{cases}
$$
It is computable by elimination, without frames or an optimization oracle. Arbitrary launch directions and full vector answers are part of this price. It is not a bound for arbitrary other operations, changing the middle challenge, scalar observations, or deciding the identity of an unrestricted physical plant.

**Proof.** Let $K=\{z:B(z,y_j)=0\ \forall j\}$, $A=K\cap u^{\perp_g}$. All kernels are available at cost $\operatorname{codim} K$ by nondegeneracy. We need $x\notin K$.

1. Two different members $v,w$ of a possible frame have even difference $d=v+w\ne 0,u$ and $g(v,v)=g(v,d)=1$. Conversely these conditions give an orthonormal pair which extends. Its nondegenerate complement has nonzero canonical vector $u+d$, hence is nonalternating. A binary nondegenerate nonalternating form has an orthonormal basis. Split off norm-one lines until the remainder is alternating. Exchange a unit $e$ orthogonal to a symplectic pair $a,b$ for the three units $e+a,e+b,e+a+b$ and repeat. The exclusion $d=u$ uses $n>2$.
2. A collision requires $d\in A$. For a possible $d\ne 0,u$, a noncontact collision exists exactly if
   $g(v,u)=g(v,d)=1,\ g(v,Ld)=0$
   is consistent. The first two equations are independent. Inconsistency occurs exactly when $Ld=d$ or $Ld=u$. The latter is excluded by $x\notin K$. Thus $A\subseteq E_1$ or $A\subseteq\langle u\rangle$. Indeed $A\setminus\{0,u\}$ lies in $E_1$, and in dimension at least two any exceptional $u\in A$ also lies there by addition. Conversely these inclusions exclude every noncontact collision.
3. For an all-even $K=A$ there is no zero-signature pair. Otherwise $K=A+\langle b\rangle$ for odd $b$. A zero-signature pair exists exactly if some $d\in A\setminus\{0,u\}$ and $v\in b+A$ have $g(v,d)=1$. If $A\ne\langle u\rangle$ then $A\setminus\{0,u\}$ spans $A$, including the zero-dimensional case. Avoidance means that $A$ is totally isotropic, $b\perp_g A$ and consequently $u\notin A$. Conversely any totally isotropic $A$ missing $u$ has such an odd $b$ by linear solvability. The exceptional $A=\langle u\rangle$ allows every odd $b$.
4. The restriction to $E_1$ is alternating, since $g(d,d)=B(d,d)=0$ there. Its maximum totally isotropic dimension is $s$. Quotient by the radical and take one vector of each symplectic pair, adjoining the radical. Maximality follows by perpendicular dimensions in that quotient. For $x\ne u$, neither $u$ nor $x$ lies in $E_1$. All-even $K=E_1$, odd extensions of maximal isotropic spaces and the exception $\langle u,b\rangle$ attain the three options. For $x=u$, the exceptional case is unavailable, $u$ belongs to the radical of $E_1$, and the largest all-even kernel omitting $u$ has dimension $h-1$. An isotropic space avoiding $u$ has dimension at most $s-1$, since adjoining $u$ keeps it isotropic. A hyperplane avoiding $u$ in a maximal isotropic space attains this. Add one odd vector as above. This proves the formula.

Solving for $g,u,x$, constructing kernels by symplectic elimination and finding a basis of $K^{\perp_B}$ all use $O(n^3)$ binary operations and $O(n^2)$ bits with ordinary matrix algorithms. Checking all replies is also polynomial. At most $n$ launches suffice. The exact value on both operators is four. The smaller tailored panels fail on 29 of the 32 algebraic frames in rank six and on 4,148 of the 4,608 in rank eight. The [finite replay](routing.py) tests all of these frames and excludes all 1,395 or 97,155 kernels one dimension larger by explicit collision or $x\in K$. It also tries every permutation on the displayed twins by direct turn arithmetic. Universal upper bounds remain valid for restricted positive frames. The universal lower bounds may use alternatives outside those restrictions.

## N4. What the comparison certifies

After acceptance, **if the same routing persists** on the subsequent call with arbitrary $a,y$, the output corrected by $B(La,y)a+B(a,y)La$ equals $Y(a,y)=\sum_v B(v,a)B(v,y)v$ by [Dynamics §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md). Thus $Y(a,L^{-1}Y(a,y))=Y(a,y)$, giving actual reuse in this model. The stronger product and force inferences still require their own lawful decoder and nonempty alternatives. The route panel alone deliberately returns **the same** answer on every good frame.

Unlike [Origin 44 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/REPORT-44.md), the challenge tests the follow-up routing using complete sums. It presumes the first genuine visits and their calibrated rank. A clone of a resident with the same profile passes if admitted as an additional destination. Even a whole genuine population reinstalled elsewhere can pass all arithmetic. Compare [Observer 39 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3d65eac298974608e56de9ce0b42f23f3/new/observer-composition/REPORT-39.md). A source obligation must separately justify the permitted destination set, consistency across launches, launches themselves and the captured cut. Term-level reversal does not establish any of these assumptions.
