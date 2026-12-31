# When a turn can reach an elementary contribution

[Overview](README.md) · [Mask and probe costs](Masks.md) · [Execution contract](Contract.md)

## 1. What is held fixed

Work over $\mathbb F_2$. On the separated profile space $V$ let $B$ denote both an invertible alternating matrix and its pairing. A **frame** $F=[v_1\ldots v_n]$ is a basis. A contact is a pair with $B(v_i,v_j)=1$. A positive production from such a pair forms its sum. For the native examples require both frames to generate the same bank by positive productions. This is stronger than spanning. The declared aggregate law issues a copy of $x$ to each actual site, forms its difference and XORs the results.

$$T_v x=x+B(v,x)v,\qquad \delta_v x=T_v x+x,\qquad
 Lx=\sum_i\delta_{v_i} x=FF^tBx.$$

The launch and output spaces here are ambient profiles. The public experiment can name pins, compute on profiles, use fixed or jointly transported readers, call $L$, reset, concatenate calls and use past results. We can even give it every bank name. The list of which names count as elementary remains unreported. The whole operator is a favorable observation assumption. In a radical, on a restricted launch set, with incomplete readers or after an irreversible quotient, the inversion steps below require separate justification.

### The algebra alone has a countermodel

If $G=FO$, then $L_G=L_F$ exactly when $OO^t=I$, by cancellation. True common columns split off identity after reordering. The remaining unordered alternatives are obtained by orthogonal changes on the free block, filtering by all actual laws, and quotienting by allowed permutations. Any further ambient relabelling must transport the public experiment too. An edge count difference survives every such graph isomorphism.

Take a single public comparison table with the same literal ports in both machines. Mark $F$ elementary in one and $G$ in the other. Expose the same aggregate, all the same nominal operations and the same installed service. For the aggregate call use each machine's actual marked factors. After any common history the next request is the same. All nominal syntax is evaluated in the identical public structure. The two factorizations give the same aggregate answer and the common service moves to the same next public state. Induction gives identical histories, including refusals and releases, for arbitrary finite adaptive policies. Fixing a common random tape gives the randomized version. For continued executions every finite prefix agrees. A specified operator such as $T_7$ is available on both sides even if 7 happens to be elementary on just one side.

This is an existence proof against an unconditional implication. One can implement an expression for either hypothesized factorization on either machine. Its output identifies what was wired into the expression. A query such as “issue this body at every actual elementary site” already adds an interpretation of the hidden mark. Nominal equality, a law requiring progress on installed jobs, and F18 involutivity cannot furnish that interpretation. The [product with a paying controller](Contract.md) avoids any dependence on indefinite inaction.

More generally the exact test for a deterministic extra service is separation of admissible worlds by some available experiment, including which calls are enabled. With common stateless full operators this is injectivity of the enlarged operator tuple modulo permitted equivalence. With memory one uses the greatest relation on states with equal available replies and related successors under each common request. Equal finite response trees define this relation by removing their first edge. A first discrepancy gives a distinguishing word. For a finite resettable family, concatenating separating tests identifies the class. There need not be one weakest physical actuator among incomparable menus.

## 2. The smallest positive obstruction with this law

For either size take $E$ the bit axes, $U=(14,13,11,7,16,32,\ldots)$, replacing just the first four columns by the other three axes' sum. On those columns $H=I+\mathbf1\mathbf1^t$ satisfies $H^tH=I$ in characteristic two. Integer bits are verification coordinates. The following rows give the ambient pairing in increasing bit order.

| Rank | Rows of $B$ | Contacts $E,U$ | Same generated bank |
|---|---|---|---|
| 6 | 36, 20, 11, 4, 2, 1 | 5, 9 | 36 |
| 8 | 22, 41, 73, 134, 97, 146, 148, 104 | 12, 20 | 120 |

In rank eight this is exactly Hamming adjacency on indices 0 through 7. The row formula is authoritative in [the data](data/frames.json). Each square contributes four internal links in either frame. The matching across the two faces changes from $I_4$ to $H$, adding eight links. In rank six the second Gram rows are 20, 36, 59, 52, 13, 14. Both ambient matrices have full rank. To reproduce the closures, start with the frame and append each absent pair sum with comparison one until no new value enters. Every appended element is produced and the final set is closed. [Minimum.obl](native/Minimum.obl) and [Action.obl](native/Action.obl) exhibit the generation chains from both seeds and read them against a separating basis. [action.py](action.py) independently tests closure against the entire odd set of

$$q_F(\textstyle\sum x_i v_i)=\sum x_i+\sum_{i<j}x_ix_jB(v_i,v_j).$$

**Minimality.** In coefficient dimension at most three the only orthogonal changes are permutations. In dimension three the one extra odd column 111 pairs to one with every odd column. Four free factors therefore are necessary. In rank four any nonpermutation orthogonal change must consist entirely of triples. A unit column would leave only three dimensions. All triples must be odd for $q_E$, since every positive production preserves oddness. Write $s=\sum e_i$. Then $q_E(s+e_i)=1$ forces every degree parity $B(s,e_i)$ to equal $q_E(s)$. If zero, $s$ is in the radical. If one, all degrees are odd and the edge count is odd since $q_E(s)=4+\#\text{edges}\pmod2$. The only possibility is three edges with degrees 3,1,1,1. That star is singular. A separated alternating space has even rank. This proves rank six is minimal with this law and positive closure. The two-dimensional example from the parent loses equality at $L$. Dropping positivity alone admits a four-axis orthogonal ambiguity. Minimality here concerns the specified aggregate and positive closure.

## 3. An intervention without site labels

Assume a service can execute the same body at each actual factor before the XOR. No mask, per-site coefficient, coordinate or label is an input. Issue common profiles $x,y$. A factor has only its own resident $v$.

```text
d = other(turn(v,x),x)
w = other(turn(d,y),y)
```

The released sum is

$$Y(x,y)=\sum_v w=\sum_v B(v,x)B(v,y)v=L_{D_x}y,\qquad
 (D_x)_{ii}=B(v_i,x).$$

The intermediate $d$ is a computed profile, possibly zero. This uses no creation of a literal Port. The mask is induced by the first response at that same lane. It can have different weight in the two worlds. Subtracting a public pinned part is optional.

**An alternative with a single through-going signal.** Let the signal $y$ encounter $v$, then the public $x$, then the same $v$ again. Sum the differences to $y$. This uses only the original actors. With $a=B(v,x), b=B(v,y), c=B(x,y)$ the first turn gives $y+bv$, the middle adds $(c+ab)x$, and the return adds $(b+a(c+ab))v$. Since $a^2=a$, the aggregate echo is

$$R(x,y)=(n\bmod2)B(x,y)x+B(Lx,y)x+B(x,y)Lx+Y(x,y).$$

Thus this return is equivalent to $Y$ given $L$. The first three terms are common and removable. Applying three operators after the lanes have been summed loses the cross term. On $(16,32)$ the two ranks give the following complete differences.

| Rank | $Y_E,Y_U$ | $R_E,R_U$ | Fixed test on $Y$ |
|---|---|---|---|
| 6 | 0, 12 | 0, 12 | ambient 1 reads 0, 1 |
| 8 | 0, 12 | 97, 109 | common pin 64 reads 0, 1 |

For the cube the two pins have no common neighbor. In the rival the two responding lower profiles are 11 and 7. Profile 64 hits just 7 among them. In this example the raw echo also reads 0, 1 at 64. The six-site example uses an ambient reader, with no claim that 1 is a common elementary pin. A successful single binary release is optimal for a promised pair. It costs one joint experiment. The direct circuit on eight lanes uses 16 turns, 16 cancellations, seven combining XORs and a scalar reader before verification and any physical reversal. The echo uses 24 turns, eight cancellations and seven combining XORs. Neither price equals one ordinary masked comparison.

## 4. Reconstruction for arbitrary separated bases

With all launches and separated vector readout define

$$z*w=Y(L^{-1}z,L^{-1}w)=F((F^{-1}z)\odot(F^{-1}w)).$$

Here $\odot$ is bitwise product. This follows from $F^tBL^{-1}=F^{-1}$. The multiplication is exactly intersection of subsets in the unknown basis. Order by $u\le z$ if $u*z=u$. The minimal nonzero elements are precisely the columns, since any support of size at least two has a proper singleton below it. Conversely permuting the columns leaves the multiplication unchanged. The complete joint response therefore recovers the unordered basis and its comparison graph. The entire multiplication is unnecessary when a few full slices suffice [as proved here](Masks.md). With only a projected menu, keep precisely the lawful frames passing each observed tensor entry. Injectivity on the requested graph classes is necessary and sufficient. No statement about Euclidean angles or spatial dimension follows.

### A sharp boundary within two specified operation families

* In an affine lane circuit whose only dependence on the local unknown is one call to $T_v$ on public data, the summed output factors through $L$. Before the call the input is common. After it, common affine maps commute with summation up to a known constant. This persists through repeated public rounds and parallel sums of single calls. The echo uses two visits to $T_v$ in one unresolved lane with a common middle turn. Two is necessary and sufficient in this family. It is the dependence that matters. Allowing a second actor computed from the first difference leaves the single-call affine family.
* For anonymous XOR of a common Boolean function of local hit bits, degrees 0, 1 and 2 in algebraic normal form give only the site parity, $\sum B(v,x)$ and $\sum B(v,x)B(v,y)$. The last equals $B(Lx,y)$ and the linear case is its diagonal. A cubic gives $B(z,Y(x,y))$. With arbitrary launches and XOR postprocessing **any** fixed function of degree at least three suffices. Take a highest-degree monomial, set outside inputs to zero, hold three chosen variables free and take the Boolean difference between 0 and 1 in every other monomial variable. Extract the term involving all three free variables by XOR over their zero substitutions. This isolates their product. Constant one flags are available since $\operatorname{diag}(LB^{-1})=F\mathbf1$ and launching $L^{-1}F\mathbf1$ hits every lane. Zero is the zero launch. This reduction may need many service calls. The equivalent threshold for XOR of a bit times the local vector is degree two, using the final scalar pairing as the third factor.

These thresholds require consistent sites across the inputs to the local operation. They do not bound unrelated outputs such as ordinary integer counts, additional geometric readers or a preselected named actuator. A transcript proving that all jobs ran on their specified recipients still needs a reason why those recipients implement the unresolved factors of this particular law.
