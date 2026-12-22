# The turnover braid retains an even carrier mask

Use [c05](../c05/Report.md) and [c07](../c07/Report.md)'s coherent rebits and grant arbitrary adjacent exchanges and their inverses on an $n$-site chain. The exchange is $W_i=W_{i,i+1}$ in the fixed left-to-right orientation. Write $x_a=1$ for the minus $X$ eigenstate of initial carrier $a$. The given Pauli formula acts as
\[
W_i|u,v\rangle=(-1)^{v+uv}|v,u\rangle.
\]
Equal labels receive sign $+1$, and the inverse interchanges the roles of $u,v$ in the exponent. Both chronological triples $i,i+1,i$ and $i+1,i,i+1$ reverse the same three carriers. Each crosses the pairs $(a,b),(a,c),(b,c)$ once, with the same left-to-right inputs. Their scalar factors multiply, so the braid Yang–Baxter equation holds exactly. Distant exchanges commute.

Let $\pi$ map initial carriers to final positions. For each crossing, toggle the initial carrier on its right for $W_i$ or its left for $W_i^{-1}$. Call the resulting mask $h$. The full action on an input $x$ is the permutation $\pi$ with exponent over $\mathbb F_2$
\[
\sum_{a<b,\,\pi(a)>\pi(b)}x_ax_b + h\cdot x.
\]
Every crossing contributes its pair product, and adjacency makes a pair's crossing parity precisely its inversion indicator. Each crossing contributes one linear toggle, so $\sum_a h_a$ equals the parity of $\pi$.

At fixed $\pi$, the masks form the entire indicated parity class. First establish any lift to $\pi$. Inserting $W_i^2$ before that lift fixes positions and multiplies by $(-1)^{x_i+x_{i+1}}$. The adjacent pair masks form a basis of the even subspace. Thus identity and $W_i^2$ already collide on the permutation. Every two unequal masks at fixed $\pi$ differ on a single-minus input, and comparison to the unchanged all-plus amplitude witnesses the sign coherently. Exactly $n-1$ bits at known $\pi$ are necessary and sufficient for arbitrary inputs. Retaining current carrier positions and this mask gives a local update at each encounter.

Equivalently, the image is the group of determinant-$+1$ signed permutation matrices on the carrier labels. In composing actions, inversion indicators add with the intermediate relabeling, as do the masks. This is a group identification. The actual rebit action includes the displayed quadratic phase. Under c07's single active carrier rule, a walk on the chain reduces to its unique simple path by deleting consecutive inverse moves. That narrower rule has no extra history memory at known endpoints.

The [checker](check.py) exhausts the signed actions on chains of one through five sites, including all 1,920 actions on the five-site chain.
