# Where a comparison acquires a sign, a direction and a reference

O023–O048, J015–J026, P010–P019, X014–X024 and C001–C042 ask how two compositions can disagree while participants have the same visible names.

## 1. Before the vector model

Hide precisely the probes returning one against $a$. Suppose $c$ agrees with $b$ on all exposed probes, and restoring **any one** hidden probe separates them. On exposed probes $\rho_c=\rho_b$. On hidden ones, binary disagreement forces $\rho_c=1+\rho_b$. Thus $\rho_c=\rho_a+\rho_b$ over the binary field. A single successful restoration would impose only one inequality. With three-valued replies each hidden position has two possible alternatives. The sum need not occur as a participant.

Suppose the comparison is symmetric and irreflexive. Extend to formal sums by that XOR rule on either side. Induction on both expression trees gives the parity of cross comparisons between leaves. Double occurrences disappear. In the free space the kernel of the map taking a sum to its comparison row is exactly the radical of the alternating form. Quotient by it to obtain the smallest separating linear representation. This exists even where internal composition fails.

Each $a$ defines $T_ax=x+B(a,x)a$. Alternation gives $T_a^2=1$. On expanding $B(T_ax,T_ay)$ the two cross terms cancel and the last term vanishes. Hence $T_a$ preserves the comparison. Conjugation by any isometry gives $gT_ag^{-1}=T_{ga}$. In particular
$$T_aT_bT_a=T_{a+b}\quad\text{if }B(a,b)=1.$$
Thus one can synthesize an action of the formal third if both actions are admitted. Positive-third closure guarantees the intermediate states remain participants. In a smaller population this must be checked. A legal word still need not occur.

## 2. Composition through a binary central sign

Lift a vector $v$ to $(v,s)$ with a central bit, and multiply by
$$(v,s)(w,t)=(v+w,s+t+f(v,w)).$$
Take the zero lift as identity. Associativity is precisely
$$f(u,v)+f(u+v,w)=f(v,w)+f(u,v+w).$$
Changing the section by $a(v)$ adds $a(u)+a(v)+a(u+v)$ to $f$. For $a(0)=0$ this changes neither the square $Q(v)=f(v,v)$ nor the order discrepancy $B(v,w)=f(v,w)+f(w,v)$. Commutators are central, so commuting a product through a third factor adds the two signs. This proves bilinearity. Squaring a product exchanges the middle two factors once, giving $Q(u+v)=Q(u)+Q(v)+B(u,v)$.

Conversely choose basis lifts and multiply in fixed order. Each repeated basis factor contributes its square. Each inversion contributes one commutator. The resulting representative is
$$f(u,v)=\sum_iQ(e_i)u_iv_i+\sum_{i>j}B(e_i,e_j)u_iv_j.$$
Bilinearity verifies associativity. Every original section differs from this one by a sign. Thus on a fixed labeled quotient the central binary lift is classified up to such changes by the squares and commutators. Fixing only the latter leaves $2^{\dim V}$ quadratic refinements, since any difference is additive. A square probe at $v$ tests a linear functional of the unknown difference. A list spanning dimension $j$ leaves $2^{\dim V-j}$ possibilities. Basis probes attain complete recovery and no adaptive binary scheme improves the worst-case depth on this unpromised family.

On the plane with $B(e_1,e_2)=1$ the three nonzero squares are $(a,b,a+b+1)$. All three are one precisely at $a=b=1$, yielding the quaternion case. Each other choice has one such direction, yielding the order-eight dihedral case. Allowing arbitrary complex rephasing can change squares. The conclusion uses the prescribed central signs. The four-input bulk phase of CLOCK is extra data of higher degree. Identical commutators do not select that phase.

## 3. How the same bit can be silent, measurable or obstructed

Use allowed transitions as edges of a connected graph, with reversal negating a label. Take labels in a finite abelian group $A$. Choose one orientation per edge. Write $\partial$ for the endpoint-minus-source matrix. Changing the local zero at vertices by $p$ adds $\partial^{\mathsf T}p$ to the edge labels. It preserves sums of labels along every closed walk by telescoping.

Fix a rooted spanning tree. Choose $p$ recursively so every transformed tree label is zero. The label on each remaining edge is its corresponding fundamental cycle sum. Conversely these sums determine the transformed labels completely. There are $|A|^{|E|-|V|+1}$ possibilities modulo local zeros. A prescribed return is therefore trivial up to local zeros exactly when all cycle sums vanish. Subdivision of an edge with the same total adds one vertex and one edge, preserving both the count and the actual loop sums.

Suppose the apparatus only reports labels through a homomorphism $f:A\to C$. Keeping all reported loops fixes an actual loop only up to $\ker f$. If labels may be arbitrary, the residual ambiguity has size $|\ker f|^{|E|-|V|+1}$, attained by independent changes on nontree edges. If instead a **single** label assignment is given and we ask for the reachable accumulated label at each vertex, the ambiguity is the subgroup generated by its actual closed-walk values. Concatenating and reversing based walks realizes the whole subgroup. Each endpoint gives a coset by appending its tree path. These two counts concern different unknowns.

In the quaternion example $a=(i,1), b=(j,1), c=(k,1)$ have $c(ab)^{-1}=(1,1)=t$. Their commutator bit $z=(-1,0)$ is independent. Projecting to the plane kills both $t$ and $z$. A loop comparing direct and composed routes reads $t$ on a suitable lift. An order comparison reads $z$. If two transported histories undergo the same central shift, their ratio erases it. The common transport cannot supply an absolute reference. See [the group transport proof](../Derivations/Composition.md).

## 4. Replace a cycle of edges by a family of multiplication constraints

Let a row $r$ prescribe that the product of its commuting binary observables equals $(-1)^{b_r}I$. In a scalar model assign variable signs $(-1)^{x_i}$. With $M_{ri}$ the number of appearances modulo two the condition is $Mx=b$. A change of variable signs replaces $b$ by $b+Mx$. The attainable obstructions are the cosets of $\operatorname{im}M$. Their dual tests are exactly $\ker M^{\mathsf T}$. Indeed any such test kills a change of signs and the dimensions add to the number of rows. So the exact obstruction costs $\#\text{rows}-\operatorname{rank}M$ binary coordinates if all right sides are possible. An inconsistent instance admits a certificate $y$ with $M^{\mathsf T}y=0$ and $y^{\mathsf T}b=1$.

What changes under operator reuse? Form the concatenated word of selected rows in a fixed order. Assume every pair satisfies $A_iA_j=(-1)^{B_{ij}}A_jA_i$ and $A_i^2=I$. Reorder by variable index. All letters cancel in equal pairs. Each inversion supplies one sign. Necessarily
$$ y^{\mathsf T}b=\sum_{p<q,\ i_p>i_q} B_{i_pi_q}\pmod2.$$
In scalar models the right side is zero. With central commutators it can be one. The expression uses order within the concatenated word, not just the incidence matrix. It is necessary for a specified central representation. General operator solutions need not have central commutators and this calculation alone does not classify them.

For a literal example take the rows
$$\begin{matrix}
 X\otimes I & I\otimes X & X\otimes X\\
 I\otimes Z & Z\otimes I & Z\otimes Z\\
 X\otimes Z & Z\otimes X & Y\otimes Y
\end{matrix}.$$
Here $X,Y,Z$ are the Pauli matrices. Check $XZ=-iY$ and $ZX=iY$. Thus the first two entries of the bottom row multiply to $Y\otimes Y$, while the first two of the last column multiply to $-Y\otimes Y$. Every line commutes. Five line products are positive identity and one negative identity. Every variable occurs twice across the lines. That gives the inconsistent scalar certificate and an explicit four-level realization. It explains the sign mechanism behind X017–X024. The specific seven-row and tensor constraints require their own incidence proofs.

## 5. From signed rows to coherent phases

Let $M$ be an integer incidence matrix for comparisons on oriented cells and take phases in $\mathbb R/\mathbb Z$. Permitted changes $p$ add $Mp$ to a table $b$. Then
$$ b\in\operatorname{im}M\quad\Longleftrightarrow\quad y^{\mathsf T}b=0\pmod 1\ \text{for every integer }y\text{ with }M^{\mathsf T}y=0.$$
Necessity is multiplication. For sufficiency perform invertible integer row and column operations giving Smith diagonal form. They act as torus automorphisms. Each nonzero diagonal acts surjectively on the phase circle, so precisely the leftover zero rows obstruct a solution. Their transformed coordinate vectors are integer left-kernel tests. If phases are confined to a finite cyclic subgroup, multiplication by a nonunit may fail to be onto. In modulus $m$ the equation $dp=b$ is solvable exactly when $\gcd(d,m)$ divides $b$. For example $2p=1$ has no solution modulo two, whereas the half-turn in the circle has quarter-turn preimages. The coefficient group is part of the experiment.

Take $M$ to be the coboundary on normalized three-cochains. Its value on four group elements in additive phases with trivial action is
$$ (\delta a)(g,h,k,l)=a(h,k,l)-a(gh,k,l)+a(g,hk,l)-a(g,h,kl)+a(g,h,k). $$
The alternating faces cancel in pairs in $\delta^2$. Pairing with a closed four-chain kills every such change. Thus a nonzero closed-chain evaluation of a proposed four-table rules out a single global three-table removing it. For a finite group the integer-matrix argument gives the converse for the full circle. Restricting the support or allowing independent corrections at each occurrence changes the matrix and may change the answer. A concrete table still has to satisfy the next coherence equation to define a cocycle.

For CLOCK's specified bit characters $x,y,p$, the example $\Omega(g,h,k,l)=x(g)x(h)y(k)p(l)/2$ is closed. Substitute the additive bit law at each merged argument in the five-input coboundary. Integer carries contribute whole phases and consecutive terms cancel. This proves closure only. Nontriviality uses the marked cycle test, and physical use of the sign needs the specified exchange and transport operations. The [mixed product proof](../Derivations/volumes/C.md) derives the shuffle corrections. C040–C042 address the further problem of which unmarked operations can synthesize that response.

## 6. What makes a return observable?

Let a generator $L$ rotate four labels and let $F$ be a diagonal filter. All translations of $F$ are available if $L^{-1}=L^3$ is legal. If $F$ has period two, every generated matrix commutes with $L^2$, so the algebra misses a singleton projector. If some opposite pair differs, the least period is four. For each $i\ne j$ choose a translate $F_{ij}$ with different entries there. The commuting product
$$P_i=\prod_{j\ne i}\frac{F_{ij}-F_{ij}(j)I}{F_{ij}(i)-F_{ij}(j)}$$
equals the projector at $i$. Then $L^{k-i}P_i$ gives each matrix unit. This assumes linear combinations, scalings and products are allowed. With probability-preserving instruments, negative coefficients are not automatic physical operations. With only relative labels these are units on the relative space. Lifting them to absolute units needs a reference.

This calculation joins O's minimal repair, X's signed equations and C's coherent controls. The invariants in the three calculations have different degrees. A vector comparison, a square of a lift, a closed-chain phase, an implemented sign channel and an actual historical event cannot be substituted for one another on the strength of having two possible answers.
