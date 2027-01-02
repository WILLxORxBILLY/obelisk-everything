# The cost of one bit in charged turns

[Orbit](Orbit.md) forces two side states when excess is at most two or three. Can a reversible operation in the actual turn language achieve the bit? Yes. The minimum depends on the ambient quadratic space. We price a fixed serial word of charged transvections on **one** mutable grade, valid simultaneously on the entire code. Constants can depend on the calibration and even the current actor p. No intermediate branching, scratch target or destructive read. This is a synthesis theorem, conditional on delivery of the word.

## A calibrated code

In a nonsingular binary quadratic space of dimension $2(n+1)$ take a nonsingular $2n$-space with independent pairwise silent charged $p_1,\ldots,p_n$ spanning U. Append an orthogonal hyperbolic plane with singular D,R and $B(D,R)=1$. Take q in the original space with $B(q,p_i)=1$ for every i. Write

$$W=U+\langle D\rangle=W^\perp,\qquad X=q+W,\qquad \chi(v)=B(q,v).$$

On W, $Q=\chi$ by polarization, so $Q(x)=Q(q)$ throughout X. D carries a marker, R reads it. A singular probe is allowed in the split example. Actors are charged. Unless explicitly stated the payload is not required to be charged. The desired update on a single delivered p is

$$G_p(x)=x+p+B(q,x)D,\qquad x\in X.$$

Projection along D returns the ordinary turn. Since $B(p,x)=1$ and $\chi(p)=1$, the colour flips at each delivery. Starting at $q+sD$ after a word of length L the result is

$$q+\sum_{\rm occurrences}p+\left(s+\lfloor L/2\rfloor\right)D.$$

Thus $G_p^2 x=x+D$ and $G_p^4 x=x$. The marker comparison does not use p. In particular saturation and the odd-window checks can use only the projected changes. If acquiring a frame and testing it in the same pass, the four prefatory turns below work on **all** of $D^\perp$ and projection still gives the raw trajectory for arbitrary actors in the original bank. Invoke the count formula only after saturation. Reusing the side bit across windows requires reset of the projected probe while preserving the marker, e.g. subtract a faithfully resolved projected displacement by other, retaining the record. Alternatively prepare fresh windows and sum returned marker bits, at the cost of more released data.

## Theorem · Five turns, or three with an extra constant

**Singular q, $n\ge2$.** The exact minimum is five. Choose any charged r in the original space orthogonal to q. Such r exists since the orthogonal complement of a hyperbolic pair through q is nonsingular of positive dimension and cannot have identically zero quadratic form. For explicit construction choose a dual to q, make it singular by adding q if needed, then take a polar pair in the complement. One of that pair or its sum is charged. Execute in chronological order

$$\boxed{r,\quad r+D,\quad r+q,\quad r+q+D,\quad p}.$$

All five actors have charge one. For $a\perp D$ and $x\perp D$, consecutive turns by a and $a+D$ have identical guards and add $B(a,x)D$ together, as $B(a,a+D)=0$. Both pairs therefore add exactly $B(q,x)D$. The last turn acts as usual. Throughout, Q and membership in $D^\perp$ are preserved. Intermediate grades need not belong to X. There is one raw source turn and four fixed auxiliary turns, some possibly cold.

**Lower bound.** Suppose a word with actors $a_1,\dots,a_l$ represents the specified map on X. Let g be its linear extension by the same word on the ambient space and A the span of the actors. Then

$$(g-I)q=p,\qquad (g-I)|_W=D\chi.$$

Thus p,D are independent members of $A\cap W$. Every element of W annihilating all actors is fixed, so the span of the restricted functionals $B(a_i,-)|_W$ contains $\chi$ by row-space duality. If $l\le4$ and the actors are dependent, $\dim A\le3$ and the restriction map from A has at least p,D in its kernel. Its image therefore has dimension exactly one. For **independent** actors, the successive guard values on v are

$$b_i=B(a_i,v)+\sum_{j<i}B(a_i,a_j)b_j.$$

The unit triangular change of variables is invertible. Since the map from b to $\sum b_i a_i$ is injective, the rank on W of the restricted comparisons equals that of $(g-I)|_W$, again one. In either case some actor must represent $\chi$ on W. All representatives lie in $q+W^\perp=X$, where every vector is singular. Contradiction. This excludes even words tailored to p. In fact a successful five-turn word here has span dimension four.

**Charged representative.** If some charged a satisfies $B(a,-)|_W=\chi$, $B(a,q)=0$, then $a,a+D,p$ suffice by the same pair identity. Two turns are impossible, as A would have to be exactly the silent span of p,D and could not represent $\chi$. This is the exact three-turn case. For charged q take a=q. Even in the singular case one can **change the resource model** by appending one independent silent charged radical c orthogonal to the whole bank, with $Q(x+tc)=Q(x)+t$. Choose $a=q+c$. The two active prefatory turns cancel their c-components. The original inputs and outputs still lie in the original bank. For a charged payload too, translate every codeword by c and use this same word. If a nonsingular bank is required, append a whole orthogonal plane containing c. One additional fixed direction is therefore necessary and sufficient to shorten this particular singular-code operation below five by extending the ambient bank, allowing degeneracy. This does not synthesize a new physical axis for free.

### Realization in E

The [20 bank](../20/E.obl) has rows 22,41,73,134,97,146,148,104 with bit zero first. Giving each original unit charge one determines Q. The columns

~~~text
6 9 105  |  33 18 106  |  151 255
~~~

identify the polar and quadratic forms with $Q(x,f,s,t)=f(x)+st$. With the 28 unordered paired frames of [30](../30/frame.py) choose q primal by solving $f_i(q)=1$. The first instance is $P=(39,27,3)$, $q=102$. The fixed prefix is 53,162,83,196. Thus with actor 39 the grades after one, three, five complete events are 65,214,65. R=255 reads 0,1,0. [bank.py](bank.py) tests the isometry on all pairs, all code states and all actors, and independently excludes all shorter words by intersecting radius-two balls of restrictions on five determining inputs. [Meter.obl](Meter.obl) exercises the original representation in the language.

### Accounting and the exact physical gap

For L delivered packets the fixed word costs 5L issued turn operations (3L with the extra direction), including L source turns. The bit occupies one extra binary degree of freedom, with a dual read direction in the calibrated bank. The 8-axis realization uses no additional axis beyond E. With rank n and dense coordinates, storing n known actors and a constant number of auxiliary grades uses $O(n^2)$ bits plus the bank description. Given a paired basis, q and constants can be prepared by $O(n^3)$ binary work and $O(n^2)$ storage by elimination. In split coordinates each polar comparison and conditional XOR uses $O(n)$ binary work. For a dense calibrated B precompute fixed actor rows, or pay $O(n^2)$ per unprepared comparison. If access is only by the physical comparison primitive, storage or acquisition of the actors and calibration is a separate input. One terminal R comparison per independently read marker suffices. With a resolved full n-window transcript, ordinary coordinate acquisition costs up to $2n$ independent scalar comparisons per window plus marker reads, and the rank, silence, and oddness tests cost $O(n^3)$ binary work in split coordinates. No short word removes that cost.

For general m, the abstract falls counter uses $\lceil\log_2 m\rceil$ information bits. A conditional modular increment takes $O(\log m)$ Boolean work with carries, plus colour acquisition, in a classical register implementation. Extend the modular permutation by the identity on unused codes. A reversible circuit may compute the new value into clean workspace, swap, and uncompute the old using the inverse, with linear auxiliary bits and work for ripple circuits. These are **not** charged-turn counts for general m.

The supplied lift of [18](../18/Sign.md) has commuting square-minus-one representatives on the silent charged basis. For fixed endpoint parities, every added pair of copies multiplies that lift by minus one. Thus the XOR difference of the two marker readings equals exactly the exponent difference of that sign. This is a relative arithmetic identity, independent of choosing positive or negative representatives consistently. No absolute phase is measured or assumed to be physically accessible.

Finally replace only the last p in the five-turn word by p,p,p. The complete transformation on **every** grade is identical, including the marker. Charge conservation holds at every cut. Coupling the marker to the grant fails even with precisely one grant. The five-turn solution measures complete packets if supplied, and cannot certify that each actual source occurrence was so wrapped. At five complete events even that coupling cannot distinguish one. The language evaluates a value word. It supplies no enforcement of atomicity, persistent incidence, wall time or actual transport.
