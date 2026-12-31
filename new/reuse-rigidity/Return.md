# What reciprocal transfer buys on a return path

[Overview](README.md) · [Reuse theorem](Theory.md) · [Unknown unit transfer](UnitFree.md) · [Native programs](native) · [Proof ledger](CHECKS.md)

## 1. From the actual peer theorem to the missing connection

[Origin 44](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/REPORT-44.md) assumes a fixed ordered circuit of $k$ turns on two orthogonal copies of an alternating bank, input $(p,0)$, output second bank, rank exactly $k$. Actual omission means replacing that gate by identity while fixing all others. With source and destination actor columns $A,D$, strictly lower coupling $N$, and $H=(I+N)^{-1}$, the transfer is $DHA^*$, where $A^*p$ lists source hits. Suppressing gate $i$ changes this map by $R_i B(S_i,-)$ with $R=DH,S=AH^t$. Rank saturation makes the columns independent. Reciprocity of the full transfer and of any $k-1$ distinct omissions gives $R_i=S_i$ there. Full reciprocity on the kernel of the last destination functional then forces the remaining actor pair to coincide, and the prefix/suffix argument recovers the last signature equality. Independence gives $A=D$. The converse is direct. The [original Lean file](source/origin/Omission.lean) starts from the reduced hypotheses. We replay it and all 3,456 scored positions in [Omit.obl](source/origin/Omit.obl). Its split installation has six nonreciprocal omissions despite agreeing on the full transfer.

Apply that inference **separately** to two rank-saturated phases sharing the same separated full transfer $L$. Denote their diagonal actor lists by $(f_i,f_i)$ and $(h_j,h_j)$. Both $F$ and $G=[h_j]$ are orthonormal for $g=(LB^{-1})^{-1}$. This certifies each installed list. It gives no equality between stages. Diagonal gate contributions do separate algebraically since the diagonal actors pair to zero. Obtaining the changes before they have been irreversibly summed requires access to the actual gate differences. A caller with only aggregate access has no such right.

## 2. A conditional experiment with no factor labels in the challenge

Supply the following execution interface explicitly.

* A common reset and call can use each actual first-stage contribution while live. Repeated tests use the same two installations and connections. No free reprogramming between observations is allowed.
* Send each change through the same middle turn. The interstage connection copies or XORs whole two-bank signals by an unknown but fixed binary matrix $D$. A pure return has a permutation matrix. This is a concrete class of possible wiring faults, not arbitrary state-dependent simulation.
* The second-stage gates act on the resulting wires. Take their actual differences and sum once. Launches and readers are in common, fixed coordinates. A demand for a successful traversal needs an actual commit at this cut.

Let $z,t$ be aggregate coordinates. Set $x=L^{-1}z$, $y=L^{-1}t$. At the first gate take the change on $(y,0)$. It is $(d_i,d_i)$ with $d_i=B(f_i,y)f_i$. Act by $T_{(x,0)}$. The signal is now

$$(d_i+B(f_i,x)B(f_i,y)x,\ d_i).$$

XOR the prescribed signals into each return lane $j$. The difference at $T_{(h_j,h_j)}$ is diagonal. Its coefficient equals
$$B(h_j,x)\sum_i D_{ji} B(f_i,x)B(f_i,y).$$
Thus there are three native turns along an unmixed path, two cancellations and a common sum. The extra copies of $x$ cancel for a matched path because the same hit bit squares to itself. With $P^F_z=F\operatorname{diag}(F^{-1}z)F^{-1}$ and similarly for $G$, the exposed operation is

$$E_z=P^G_z W P^F_z,\qquad W=GDF^{-1}=E_u.$$

Here $u$ is the known characteristic vector. Each projection has $P^F_{z+u}=I+P^F_z$. This implements the joint product of the [parent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) when the two endpoints match. There are no hidden index choices among the public probes. The indexed internal wires are explicitly installed.

## 3. Return-path rigidity

**Theorem.** In this implementation class the following are equivalent.

1. $W=I$ and $E_{z+u}+E_z=E_u$ for every $z$.
2. $D$ is a permutation linking each forward column to the identical return profile.
3. $E_z=P^F_z$ for all $z$.

Indeed set
$$Z_z=E_z+E_{z+u}+E_u=P^G_z W+W P^F_z.$$
Between the two coefficient bases its $ji$ entry is
$$D_{ji}\big(g(h_j,z)+g(f_i,z)\big).$$
The cancellation and exact bitwise equivalence are formalized in [Return.lean](Return.lean). Thus even without $W=I$, vanishing on a spanning family is equivalent to **every surviving entry joining equal profiles**. With distinct columns per stage the wiring is then a partial matching. Full rank forces a permutation and $W=I$. Conversely a matching of all equal profiles gives $E_z=P^F_z$ and the unit and complement identities. So the unit test may be weakened to full rank if the complement test is retained. The zero map passes complement alone. Any permutation of different profiles can have full rank alone.

**Consequence.** A genuine unit-calibrated bilinear response in this class already forces the entire reusable elementary product. The complement identity is a strictly local test of the required additivity. No independent associativity axiom has been used. For a pure permutation the unit condition alone suffices since $GDF^{-1}=I$ immediately pairs the columns. Neither result certifies that these were the intended physical occurrences if copies outside the assumed installation can answer.

### Exact challenge costs

Count fresh full response columns for the unit test. For pure wiring, without other information and with unrestricted frames, $W$ is orthogonal. It fixes $u$. Testing it on a complement of the span of $u$ costs exactly $r-1$ input columns. With fewer, on the passing history pick a nonzero vector $v$ orthogonal to all tested columns and $u$. It is even, so $I+v v^tg$ is a distinct orthogonal instrument fixing them all, realizable by changing the second basis. For unrestricted binary mixing, $W$ is arbitrary. Identity needs $r$ columns by adding any nonzero map killing the probes. These are prices for testing the unit **by itself** on a rank-$r$ unresolved space.

Now condition on $W=I$. One complement test returns the whole matrix $Z_z=P^G_z+P^F_z$, generally requiring two full slices. The exact unrestricted worst-case price in such tests is **zero through rank three, then $\lfloor(r-1)/2\rfloor$**, including adaptive all-pass testing. The argument below imports the parent's paired-direction idea and spells out why only a comparison between two unknown frames suffices.

Pick any reference orthonormal axes and test disjoint pair sums, leaving one axis in odd rank or omitting one pair in even rank. Equal projections identify their joint eigenspaces by their bit words. Any even vector orthogonal to all tested sums is constant on each pair, zero on the singleton, with the last pair in even size forced equal by parity. Two such vectors always have pairing zero. Three actual columns sharing a word would yield two differences of pairing one. Hence every joint cell has size at most two and the unordered basis there is unique. Through rank three the orthogonal group contains only permutations.

For the reverse bound it suffices to answer zero differences. In a live cell of size $s\ge4$, choose coordinates for the projected probe $b$. Zero or all ones preserves the cell. For odd $b$ choose a singleton $c$ outside its support. For even nonzero nonconstant $b$ choose a crossing pair if $s$ is even, otherwise all ones except one position in its support. Then $v=b+c$ is even and $v\cdot b=1$. The orthogonal change $I+vv^t$ puts the probe into word $c$. Keep the larger equal-bit part. It has size at least $s-2+(s\bmod2)$. All preceding restricted probes are constant there, preserved by every subsequent orthogonal change. After fewer tests four columns remain indistinguishable. Change them by $I+J_4$ in just one frame and compensate with $D=G^{-1}F$. This realizes the same zero history with $W=I$. The recurrence gives the bound. This is a count for the indicated complement oracle. We make no claim of joint optimality across richer measurement menus or the physically restricted charge class.

## 4. A passing reuse test on a false return

Take the actual 5/9-edge or 12/20-edge frames. In the reference coordinates $F=I,G=H$ with $H=I+J_4$ on the first four and identity elsewhere. Both lists are positive and pass the reciprocal omission test. Use the compensated router $D=H$.

$$E_z t=H\big((Hz)\odot H(z\odot t)\big).$$

The unit passes. **Every diagonal $E_z z=z$, every reuse $E_z^2=E_z$ and every reference basis slice $E_{e_i}=P^F_{e_i}$ pass.** For the four changed coordinates, at weight one the output is the original singleton projection. At weight three it is projection onto the three-bit word itself. At weight two, $Hz=z$ and the effect on the selected input bits is identity, with their parity copied outside. The zero and all-ones cases are immediate. [Return.lean](Return.lean) checks all 256 ordered four-bit inputs. Unchanged coordinates extend by direct sum.

Yet $E_3(1)=13$, $E_1(3)=1$ and $Z_3(1)=12$. The selector is nonlinear. The counterexample breaks the inference from checking reuse alone even if basis tomography was perfect. It leaves the symmetric trilinear theorem intact. One full complement test at 3 is sufficient for this promised pair. At most three differing factors cannot give such a compensated nonpermutation. Four are minimal, and six total is the minimum with separated alternating physical comparison and common positive closure, by the [parent's rank-four exclusion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md). This minimality is for distinct frames, not arbitrary broken electronics.

[Six.obl](native/Six.obl) and [Eight.obl](native/Eight.obl) issue the actual typed expressions for both faithful wirings, the uncompensated split, a genuine permutation fault, compensation, an extra wire and one absent wire. For every input axis they record $E_u$, $E_3$, the repeated $E_3$, $E_{u+3}$ and the complement difference. The second pass is prepared from the live first output using $\sum_i\delta_{(B^{-1}e_i,0)}(w,w)=(B^{-1}w,0)$ in these symmetric coordinates. No predicted answer enters that signal. For $r$ active slots each full call uses $3r$ turns and $2r$ cancellations plus the common and wiring XORs, with $r$ extra turns for this re-encoding before reuse. The files expose both bank copies and explicit audit readers. The independent [routing calculation](routing.py) checks every selector, basis input and stage formula.

## 5. What still has to be physical

[Observer 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3d65eac298974608e56de9ce0b42f23f3/new/observer-composition/REPORT-39.md) separates actual source paths from a presented answer. Here an equal-valued distinct occurrence can replace a return actor while preserving the two phase transfers, every omission, $W$, every $Z_z$, all moments and all subsequent public outputs. A verified same-profile matching becomes same-recipient reuse if the two phases are known to draw from one persistent installed population with one occurrence per profile and the actual contribution paths are authoritative. Alternatively, for an isolated pair of swappable occurrences one genuine relative same-recipient comparison suffices. Zero such distinctions cannot reject a copy in this model. For a general role network where the only extra observations are actual equality links to an anchored occurrence, all required roles must be connected to the anchor. An unconnected component can swap, and a spanning tree suffices, as in the peer proof. The extra observation must reach the physical roles, not an equal reference value. [Shadow.obl](source/origin/Shadow.obl) replays the distinction between the two separate marginal changes, actual conjunction, forgery and restoration.

[Origin 45](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/REPORT-45.md) and [46](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/REPORT-46.md) distinguish selecting one permitted hit from safely completing the support. Our fan-out requires a real complete batch, with each actual change used once. Cancelling duplicates, omission of a silent term or a movable shadow invalidate occurrence inference. Where the requested result needs release, failure to traverse or early restoration cannot be counted as a negative bit. The [Blueprint 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebb042b4303d85f4844d60bca62f845ef3e2ec1/new/blueprint-aperture/REPORT-16.md) common-prefix stop is precisely a hazard after a correct return. Continued service must enforce a paid crossing before release and rule out unpaid infinite continuations for the same implementation. A finite resettable batch can do this with honest commit flags, one decreasing debt per remaining stage and no unpaid halt or unbounded stall. Those conditions are operational premises. The written algebra does not install them.

Finally, the [protected-reference receipt theorem](source/packet/Receipt.md) charges a real or complex isometry retaining a noisy sign. Its overlap bound uses worst-case per-basis error and a matched superposition test. The random rejection rate here is classical sampling of an exact function. It is neither that sign error nor a disturbance formula. No equality of those experiments or of Clifford and binary carriers has been assumed.
