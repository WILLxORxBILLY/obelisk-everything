# What if the encounter has two outgoing charges?

[One-output result](README.md) · [Verifier](verify.py) · [Counts](verification.log)

An output shared by both participants and the state of two participants after contact are different questions. Here a single deterministic map $F(x,y)$ updates two ordered places. It sees only the current charges there and respects all renamings preserving $J$. There is no hidden state. The order of places is available to the device unless expressly removed. No preference for a charge name, invertibility, braid relation, linear update, fixed behavior on equal inputs or silent rule is assumed.

## Without roles, a new positive pair is impossible

On a positive pair $a,b$, call the remaining active charge $c$. If there are no privileged roles then $F(b,a)$ is $F(a,b)$ with output places exchanged. Renaming $a,b$ also gives $F(b,a)$. Equating these leaves exactly

$$ (0,0),\quad (a,b),\quad (b,a),\quad(c,c). $$

The only positive outputs are keep and swap. If both places must change and remain mutually positive, swap is forced. The unordered pair is unchanged. Even if the output is only an unordered multiset, the only invariant positive pair is $\{a,b\}$.

Internal iteration cannot escape this symmetry if the initial auxiliary state is invariant under simultaneous exchange of the places and renaming of $a,b$ and every update respects that symmetry. The symmetry fixes each successive state by induction. This argument allows arbitrary deterministic internal storage. A chosen orientation, a noninvariant initial record or a random branch would change the premise.

With ordered roles there are six positive outputs. If both places change and the unordered pair changes, the two possibilities are $(b,c)$ and $(c,a)$. They are mutual inverses and become each other under reflection. Neither is preferred by the static table.

## A single observed count forces a directional law

The following test does not assume that either place changes or that positivity survives. Prepare $(a,a,b)$. Let L act on places 1 and 2 and R on places 2 and 3. Execute **LRR**, chronologically. At the end count the positive comparisons among the three unordered pairs of places. This count is independent of the names and of the final indexing.

**The count is three if and only if** the following holds on *all active inputs*, including the diagonal.

$$
 F(x,x)=(x,x),\qquad F(x,y)=(c_{xy},x)\quad\text{for }J(x,y)=1,
$$

where $c_{xy}$ is the remaining active charge. Equivalently the selected trajectory is

$$
 (a,a,b)\to(a,a,b)\to(a,c,a)\to(a,b,c).
$$

**Proof.** Each component of $F(a,a)$ is 0 or $a$ by the stabilizer of $a$. Its first component remains untouched, so it must be active. If the other were 0, all further inputs on the right would belong to $\{0,b\}$, which is closed by the same symmetry. This cannot yield a positive pair. Hence $F(a,a)=(a,a)$.

The first R must also yield a positive pair. Otherwise its output lives within $\{0,t\}$ for some active $t$, again a closed subset. For distinct active $x,y$ put $z=c_{xy}$. There are now just six possibilities, uniform by relabeling.

| $F(x,y)$ | $F^2(x,y)$ | Count after LRR |
|---|---|---:|
| $(x,y)$ | $(x,y)$ | 2 |
| $(y,x)$ | $(x,y)$ | 2 |
| $(x,z)$ | $(x,y)$ | 2 |
| $(z,y)$ | $(x,y)$ | 2 |
| $(y,z)$ | $(z,x)$ | 2 |
| $(z,x)$ | $(y,z)$ | 3 |

Only the last row passes. RR alone certifies the positive rule if the final count is three, leaving the diagonal untested. Reflecting the setup and schedule to $(b,a,a)$ and RLL certifies the inverse law. The laboratory provides orientation through the wiring. A positive certificate is a conditional statement. The original axiom supplies no measured count.

**How short can the test be?** The full four-charge table has 1,024 permissible ordered two-output laws. At $(0,0)$ the only output is $(0,0)$. On each of $(x,x),(0,x),(x,0)$ there are four choices in $\{0,x\}^2$. On a positive pair there are 16 choices. Of these laws 16 give the count three, leaving exactly the two cases involving a single zero free. The [finite check](verification.log) enumerates all $64(1+2+4)=448$ three-place trials of depth at most two, including all starting states and even the full indexed final comparison pattern. No nonempty outcome class certifies the entire selected active rule. This bound is for one trial with adjacent contacts and terminal comparisons. With just two places the selected law and its inverse, both extended by swapping on neutral inputs, preserve the single pair comparison under any sequence, even if the roles are reversed each time.

## The cases involving zero

After a successful LRR trial, prepare $(0,a,b,a)$ and apply 12, 23, 23, 34 in order. Count the positives among all six pairs. Rows give $F(0,x)$ and columns $F(x,0)$ for active $x$.

| | $00$ | $0x$ | $x0$ | $xx$ |
|---|---:|---:|---:|---:|
| $00$ | 0 | 0 | 0 | 0 |
| $0x$ | 2 | 2 | 2 | 2 |
| $x0$ | 0 | **3** | 2 | 5 |
| $xx$ | 5 | 5 | 5 | 5 |

The entries follow by the four stated substitutions. Count three certifies swap in both cases. The selected path ends at $(a,0,c,b)$. This finishes the four-charge table.

## Extension to a larger comparison space

Grant a finite-dimensional nondegenerate alternating form $J$ over the two-element field. These hypotheses are additional to the original distinction. Every form-preserving linear map that is bijective is a permitted relabeling. Conversely, preserving all comparisons implies additivity since comparison rows separate vectors and the row of a sum is the sum of rows.

The fixed vectors of the subgroup fixing $x,y$ individually are exactly their span. To move a vector outside it, choose a linear functional zero on the span and one on that vector. By nondegeneracy it is $J(-,u)$ for some $u$. The map $v\mapsto v+J(v,u)u$ is an involution preserving $J$ by direct expansion. It fixes the inputs and moves that vector. Thus both outputs always belong to the input span, even though no linearity of the response was assumed.

All ordered positive pairs are related by a form symmetry. Each pair is a basis of a nondegenerate plane and can be extended by splitting off successive positive pairs in its orthogonal complement. Independent silent pairs also form one orbit. Given such $x,y$, choose $p,q$ with comparison columns $(1,0),(0,1)$ against $x,y$. If $J(p,q)=1$, replace $q$ by $q+x$. Now $(x,p)$ and $(y,q)$ are orthogonal positive pairs. Extend as before and match the resulting bases.

Consequently every positive pair stays in its own four-charge plane during the first two tests, and the same calculation applies on every such plane. A remaining case in dimension at least four is an independent silent pair. There are 16 possible outputs with each component in $0,x,y,x+y$.

**One further count suffices.** Choose a positive pair $a,b$ and a nonzero $d$ orthogonal to both. Prepare $(a,a+d,d,b)$ and apply 12, 34, 23, 23. This preparation uses extra resources, including a vector outside the original plane. The count among the six terminal pairs is three exactly when silent independent pairs swap.

For verification, coordinates in the span of $a,b,d$ can be represented by bits 1, 2, 4. The comparison of two vectors uses only their 1 and 2 bits. The table lists every possible count for the indicated first and second output on a silent independent pair $(x,y)$, even allowing the 16 unknown neutral cases before performing the neutral test.

| | $0$ | $x$ | $y$ | $x+y$ |
|---|---:|---:|---:|---:|
| $0$ | 0 | 0 | 0,1,2 | 0 |
| $x$ | 0 | 0 | 2 | 1 |
| $y$ | 0,1,2 | **3** | 5 | 2 |
| $x+y$ | 0 | 1 | 2 | 0 |

The [enumeration](verify.py) is exhaustive in all dimensions under the stated hypotheses because every operation stays in this span and the orbit arguments identify the same parameters everywhere. Swap gives terminal charges $(a+d,b,a+b,d)$.

## The braid is a consequence of the selected rule

After the successful tests the complete law on the relevant space is

$$
 F(x,y)=(\tau_x y,x),\qquad \tau_x y=y+J(x,y)x.
$$

Every $\tau_x$ preserves $J$ and squares to identity. Thus $F^{-1}(u,v)=(v,\tau_v u)$. Preservation gives $\tau_{\tau_x y}\tau_x=\tau_x\tau_y$ by applying both sides to any vector. On $(x,y,z)$ the two schedules LRL and RLR therefore yield the same triple

$$ (\tau_x\tau_y z,\ \tau_x y,\ x). $$

On active triples of the four-charge table this already follows from the first test alone. The braid relation was never supplied. The [finite check](verification.log) also verifies all 64 triples in dimension two and all 4,096 in dimension four.

**This still fails the common double.** On $(a,a,b)$, LL leaves two positive comparisons while RR gives three. Even taking the instructions to be squared contacts gives different indexed answers after the two doubles. Four L contacts leave $(a,a,b)$ and four R contacts give $(a,c,a)$, changing the comparison of places 1 and 2. The passage from a braid to a sign-sensitive composition law needs additional information.
