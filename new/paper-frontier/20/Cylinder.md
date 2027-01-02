# A · Turning an order comparison into an exact phase obstruction

## 1. What is forced

This test uses the [six-chart problem](../17/Construction.md) and the [oriented lift](../18/Spin.md) on charge zero. Transport in dimension four has two unit-quaternion coordinates. In each coordinate a square has central product and the two signs multiply to minus one. Use path order (inverse maps for column actions). Write $[u,v]=u_0v_1+u_1v_0$ over the binary field. Suppose the first projection has an actor tag $k_x$ in the four-group $K$ and write $u_x=k_{x,0}+k_{x,1}$, $\ell_x=k_{x,0}$. Its lifts are signed quaternion units. Absorb their signs into the second lift on each edge. This changes neither the real action nor the square test.

Let $a$ be a three-actor loop with first tag 3 (two one bits) and with a half-turn in the **second** projection. In the application this happens for every core triangle with first tag 3. Some residual triangle has first tag 3 as well. The two loops anticommute in the real action by nine interchanges. Their first lifts commute, so the second lifts must anticommute. Thus both are pure unit imaginary quaternions. This inference holds on each component of occurrences by the [component check](geometry.py).

**Sliding lemma.** Fix a base grade of $a$. Walk using actors commissioned with all three members of $a$, always requiring an actual hit. The two initial hits of the triangle do not change. Its signed return slides past any such step $x$ with a minus sign from the three squares. The first lift is the same fixed quaternion unit of tag 3 up to sign. At each grade choose its sign to be the same by transferring any minus to the second lift of the loop. In the second projection use vertex coordinates sending the resulting imaginary unit to $i$. Its conjugation across $x$ must now send $i$ to $(-1)^{d_x}i$ with

$$d_x=1+[3,k_x]=1+u_x.$$

The bit is forced by the actual order comparison. No global diagonalization of the second projection has been used. All its lifts on this component now have the form $\exp(i\pi t_e)j^{d_x}$ for some real $t_e$ modulo two. Rotations about $i$ at the vertices set the tree **angles** to zero, keeping the bits. Reversal is inversion.

**Affine obstruction.** Let $f$ have actors $x,y,x,y$. For each actor let $b_x,b_y$ indicate that both occurrences in the circuit have the same traversal direction relative to the increasing-grade orientation. Build $A$ on the nontree columns. A forward side contributes $(-1)^p$ before updating prefix parity $p$ by $d_x$. A reverse side contributes $-(-1)^p$ after updating. Other columns are zero. Then

$$
(At)_f=1+u_x\ell_y+u_y\ell_x+
b_x(1+d_x\ell_x)+b_y(1+d_y\ell_y)\pmod 2 .
$$

Indeed the first lift contributes the commutator $[k_x,k_y]$ and a square bit $[k_x\ne0]$ for same-direction occurrences. The second lift contributes the prefix-weighted angles and an extra $b_x d_x+b_y d_y$ from the net powers of $j$. Now $[k_x\ne0]+d_x=1+d_x\ell_x$ and the cross term follows by expansion. This calculation keeps the sign at an exact half-angle tie.

For fixed $d$ the right side $r$ is affine in the remaining binary labels. Every **integer** dependency $w^\top A=0$ requires $w^\top r=0$ over the binary field. Conversely all such tests suffice for the angle system. Integer invertible row and column operations put $A$ in Smith form. Each nonzero diagonal value acts surjectively on the circle. Only zero rows constrain $r$. This argument works on any compatible subgraph satisfying the sliding hypotheses. A binary kernel alone is unsound, since $2t=1$ has a solution modulo two.

## 2. What is supplied

Use the [original comparison, grades and menu](../17/Construction.md). Every core triangle gives a connected side on 36 grades with 310 edges and 453 squares. The actors there are the ten residual pairs, one core pair on the two unused core letters and the twenty mixed actors using one of those two letters. The [generator](angles.py) follows actual moves, deletes 35 tree columns and checks the actor set in [the calling verifier](solver.py). Only the tag-3 cases use this angle test. It is invalid to infer a second half-turn from a single anticommuting real pair when their first lifts anticommute.

## 3. Minimum repair

For fixed bits the exact extra information needed to predict every obstruction value is the rank of the linear part of the reduced binary rows on the freely variable labels. A row basis suffices. Two labels differing by a vector outside its kernel cannot be identified, so rank many bits are necessary on this unrestricted label family. If the only question is feasibility, one computed pass bit can suffice after access to the inputs. The experiment with all two-bit tags has a different acquisition cost.

[Integer elimination](angles.cpp) subtracts multiples of rows and swaps them. A remainder strictly decreases the next minimum nonzero pivot. Inputs are signed units and the routine fails closed on an entry exceeding $10^8$. Intermediate subtraction uses signed 64-bit arithmetic below $10^{16}+10^8$. Binary row labels occupy 21 bits including the constant. The zero rows are then reduced over the binary field. Each failure excludes the entire set with the same guard and violated parity, even for arbitrary irrational angles.

## 4. Remaining obligation

The equation handles exactly the scalar phases of this transported axis on this one component with these tags. A pass need not glue to another transported axis. To refute a global candidate one failure suffices. The rank-two reduction of [19](../19/Axis.md) is what permits the fixed actor tags in this proof.
