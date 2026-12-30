# What can change when assigning phases?

[Report 24](README.md) · [Construction](design.py) · [Data](design.json) · [Checks](design.log)

## 1. The minimum over assignments

Keep the full set of words on each address and the same sign at every word. Keep the optimal chronological sign string, up to a chosen start, with every $k$-window once. Now allow the assignment of words of a given sign to positions of that sign to be part of the design. The initializer still takes that raw word and must leave the public word unchanged. The public non-sign coordinates need not print the next $k-1$ signs. This is a different obligation from [the fixed assignment](support/Bounds.md).

For every $k\ge3$ the minimum shared Boolean product count in this experiment is
$$\boxed{2^{k-1}-1}.$$
For $k=1,2$ it is zero since the shift span is already the full affine bank. At one and two the isotropic embedding in Report 23 uses only affine readings. The one-pair formula below is for $k\ge3$.

The lower bound is invariant under assignment. A bank preparing every boundary coordinate has to contain every subsequent sign as a linear read. The future columns span at least $M+k$ where $M=2^{k-1}$. A raw address cell supplies dimension $k+1$ and a product contributes at most one. This argument allows any binary linear execution and any private encoding. The following construction uses the actual star, listener and private-pair access of Report 23.

## 2. An optimal code on opposite pairs

Index the $M$ residues by $u$. A phase over $u$ is $u+Mt$, $t=0,1$. Let $d_u=s_u+s_{u+M}$. There are both split and unsplit residues since $d$ has rank $k$. The number of split residues is even and the double-zero and double-one counts agree by balance.

Pair each double zero with a double one, and pair the split residues among themselves. In at least one group use two residues of opposite parity. If this is impossible for the split residues, they are all of one parity. There are unsplit residues of both parities, since the split count cannot fill one entire parity without $d$ having rank at most two. Unsplit residues of opposite signs and opposite parities then exist. Otherwise looking across parities forces all their signs equal.

Use $k-2$ bits $z$ to label groups. Within a group label its two residues by $h=0,1$, in sign order for an unsplit group. The common difference bit of the group is $d(z)$. Use the present sign $b=s_i$ and an extra raw bit $a$. On split residues take $a=b+h$, and on unsplit residues put $a=t$. Thus $a$ always toggles at opposite phases and
$$h=b+a d(z).$$
All four pairs $(a,b)$ occur once per group. The public coordinates $(b,a,z)$ therefore use every raw word exactly once and give the old sign. They belong to the prescribed shift span. Indeed the opposite difference of $a$ is one, while those of $z$ are zero. The allowed differences span the $k$-dimensional space
$$V_k=\left\langle \binom{u}{j}\bmod2:0\le j<k\right\rangle$$
by [Report 23, Appendix E](../cycle/Readout.md). All functions of $u$ are available in that shift span as well.

Compute the nonsingleton square-free monomials of $z$ in $M/2-1-(k-2)$ products. The indicator $d(z)$ is then a free sum. One product gives the correction for $h$. Multiply $h$ by all nonconstant monomials of $z$ using $M/2-1$ more products. This supplies all functions of the residue $(z,h)$. Finally complete $1,d$ to a basis of $V_k$ and multiply the remaining $k-2$ basis functions by $a$. Their differences are those same basis functions. This gives the entire shift span at total cost $M-1$.

## 3. A fixed F18 executor at this bound

Let $g=s+J_{r-2}$ as in [Loading](Loading.md). Phase parity is absent from the initial affine span. Indeed the functions in that span invariant on pairs are exactly the affine functions of $z$, since $1,d$ are independent. The mixed parity group prevents phase parity from belonging to them. So $g$ is independent of the public rows. Choose $M-2$ of the product rows completing $g$, the raw readings and one to a basis. Install those product rows in the silent leaf positions and $g$ on the private $h$ direction, with the constant $t$ on its partner. Here $h,t$ as physical actors are independent of the labels used in section 2.

Write $E_j$ for the embedded unit vector of the $j$th difference coordinate. Between two embedded vectors the public comparison is the wedge of constant and sign. The private comparison adds the wedge of constant and $g$. Their sum is the wedge of constant and $J_{r-2}$, where the constant denotes the final row of the difference register. Thus $E_j$ is silent on the orbit for $j<r-2$. To add coordinate $j+1$ into $j$ in increasing order, use a probe reading that source and then the same probe plus $E_j$. Both the public and private rows are accessible by the listeners, hub and pair. Orthogonality of source and target follows from their distinct indices. The last update is the single turn by $E_{r-2}$, which reads the constant. This is $2r-3$ turns and works on every address. In this embedding the final actor can change several public and private components. Substituting the old final actor would be unjustified.

## 4. Simultaneous size and depth at nine

For the particular 512 bits, $d_u$ is bit three of $u$. In residues congruent to each of $0,\ldots,7$ modulo 16 there are eight double zeros and eight double ones. Choose $z_0,z_1,z_2$ as bits 1, 2, 3 of $u$ and arrange $u_0=h+z_3$. In the unsplit groups $z_4,z_5,z_6$ index the eight choices per sign and residue modulo 16. In split groups $z_3,\ldots,z_6$ index the sixteen choices at the specified residue modulo 16. The [code](design.py) takes the choices in increasing order.

Now $h=b+a z_2$. Every monomial on the seven $z$ bits has depth at most three by balanced multiplication. To form $h$ times a monomial involving $z_2$, replace $h$ by $b+a$ on that term. For weight three containing $z_2$ use the product of $h z_2$ and the two remaining variables' product. For weights above four, keep four factors to the right and at most three with $h$ on the left, including $z_2$ there whenever present. The latter term has depth at most two, since a weight-three left group then always includes $z_2$. For weights at most four without $z_2$ multiply the monomial directly by $h$. These choices reuse the one output per required monomial.

The seven remaining orientation products have operands in the span of the monomials on $u_0,u_1,u_2$ and the single $u_3$. Substitution of $u_0=h+z_3$ uses rows already computed at depth at most two. Thus the output bank has **25, 114 and 116** gates at depths one, two and three. The count 255 and depth three are jointly optimal. For the depth lower bound the degree-eight obstruction holds under any assignment retaining the sign, by [Report 23, Memory section 2](../cycle/Memory.md). Degree can at most double in a product layer.

The construction keeps the entire sign trace and all eight public fibres. Per address 511 of 512 positions receive different raw words from the original assignment. In the displayed implementation the private support is 488 instead of 384. This is a real change in which subsequent reading comes from which raw word.
