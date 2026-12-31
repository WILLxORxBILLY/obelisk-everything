# Two turns that expose the hidden sign

[Report 26](../README.md) · [Packet](Packet.obl) · [Rank four](RankFour.obl) · [Exact execution](physical.py) · [Affine tests](affine.py) · [Transcript](native.log)

## 1. A physical family on the original packet

Keep [all 4,382 words and their weights](../../signed/atlas/partition1.csv). The 286 flats have zero active component and remain fixed. The active point is $x=c+\sum_i w_i e_i$ in the [original star and listener coordinates](../../prepare/install.py). Write $A_j=w_j+w_{j+3}+w_{j+6}$ for the three address bits. Write $q$ for the nine raw bits, low first, namely sign bit $s=\sum_i w_i$ followed by $w_0,\ldots,w_5,w_{10},w_{11}$. Here $q$ denotes the raw **code**. All profile additions use the binary field.

For $j=0,1,2$ set $d_j=e_{6+j}+e_9$. It adds address unit $j$ without changing $q$. For a nonzero mask $u$ let $a$ be the corresponding sum from the list $c,\ell_0,\ldots,\ell_5,\ell_{10},\ell_{11}$ of centre and matching listeners. Thus $B(a,x)=u\cdot q$, while $B(d_j,x)=B(a,d_j)=0$. [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) now gives
$$
 T_{a+d_j} T_a x=x+(u\cdot q)d_j.
$$
Both turns hit or both miss. The second removes every temporary component of the first. Their product is an involution since the actors are mutually silent. **Two turns are necessary.** At a changed input a single actor would have to equal the displacement $d_j$, which misses. The same calculation holds with any nonzero three-bit displacement $v$ replacing unit $j$ and $\sum_j v_j d_j$ replacing $d_j$.

These are fixed total words. The intermediate profile may leave the active packet. Requiring all hits would restrict the active domain to $u\cdot q=1$. Recording either hit would already supply the bit. Mask 1 needs only the original centre and leaves. The other masks here use supplied listeners.

**Prepared boundaries.** In either of [Report 24's two installations](../../prepare/README.md) the same code $q$ has the same private offset at every address. The offset uses only additional silent leaves and an orthogonal private pair. It pairs to zero with both actors. The word therefore takes the prepared state to the prepared state of the same phase at the changed address, with every private label intact. This uses identical installations at the eight addresses. No phase conversion or chosen advance occurs. The [execution check](physical.log) tests all $3\cdot511\cdot4096$ active unit-displacement cases, the inert component and all 1,024 private offsets for both calls.

## 2. Equality of operators on a specified sector

With the original counted law the active mass is $\alpha=4/147$ and $(A,q)$ is conditionally uniform. Give each active address the same additional record $Z(q)$, possibly constant. Keep the old flats. Write $P$ for conditional expectation on this display and $P_Z$ for that on the code alone. Let $K$ pull back the two-turn action of section 1 with displacement $v$. Put $X_u(q)=(-1)^{u\cdot q}$. Each of the eight maps
$$
 I_\lambda f=\alpha^{-1/2}\mathbf1_{\rm active}(-1)^{\lambda\cdot A}f(q)
$$
is an isometry from the uniform code space. Their ranges are mutually orthogonal by cancellation and together span all active functions. Substitution gives
$$
 P I_\lambda= I_\lambda P_Z,\qquad
 K I_\lambda= I_\lambda M_{X_u}^{\,\lambda\cdot v}
$$
where $M$ denotes multiplication. Thus on each of four address directions the action compression and its defect are **exactly conjugate** to the signed-answer compression and defect on the code. On the other four and the flats the action is identity. For $u=1$ the signed answer is precisely the December sign. With $A_K=PKP$ and $D_K=PK(I-P)KP$, every $j\ge0$ and $\lambda\cdot v=1$ give
$$
 \alpha\langle I_\lambda 1,D_K A_K^j I_\lambda 1\rangle
   =\alpha E_q[(1-m^2)m^j],\qquad m=E_q[X_u\mid Z].
$$
For mask 1 this is the whole signed $b_j$ because the flats are pure. In particular the transverse coordinate comes from this active direction. The depth still uses the original flat signs. The constant direction of an action by itself would give zero defect. At the old names the action defect has four unit eigenvalues and 290 zeros. On the four affected mixed planes $(2P-I)K$ makes a quarter turn by swapping the record vector and its image up to sign.

**Indistinguishable one-step matrices.** At any fixed nonzero displacement all 511 nonzero masks induce the same half-stay, half-move matrix on names. For commands indexed by $(v,u)$, the least reusable refinement on active inputs remembers $A$ and all the indicated $u\cdot q$. Each bit is recoverable from the difference between two address readings before and after its specified command, and remains intact on every command. A rank $r$ family therefore needs exactly $r$ extra bits on an active name. Sign remains fair on every cell iff its mask is outside the span, by character cancellation. Hence the crossing either survives exactly or loses the entire $4/147$ defect.

[Packet.obl](Packet.obl) uses $A=0,1$ and codes $0,1,128,129$. Its six coordinates are $c,e_9,e_9+e_{10},\ell_{10},d_0,\ell_6$. Here $\ell_6$ reads $A_0$. The [embedding check](physical.py) verifies the matrix and all inputs. At displacement unit zero, masks 128 and 129 separately hide sign and together disclose it, since their XOR is 1. The file compares the two possible continuations on the same input. They can also be read successively because the code stays fixed.

## 3. Exhausting the fixed raw actions

Here we grant the complete listeners and all fixed sums of actors used below. Require a fixed sequence of total turns on one live profile, a raw active input and output with no auxiliary residue, and the inactive summand fixed. We identify commands by **boundary permutation**, so counting spellings would be a different question.

**The raw permutations are exactly the affine bijections on the twelve bits $(A,q)$ whose linear part fixes the sign covector.** In fact raw inputs form an affine twelve-flat. All fixed words are linear isometries of the ambient pairing. Between two raw inputs the pairing is the XOR of their signs, so an affine bijection must preserve that difference. Conversely order the bits with sign first. The linear part adds arbitrary multiples of sign to the other coordinates and mixes those other coordinates invertibly. Elementary binary row additions suffice by elimination, with a swap given by three additions. To add one coordinate to a different nonsign coordinate, use its comparison probe and the even leaf displacement of the target in the two-turn formula. The probe for address $j$ is $\ell_j+\ell_{j+3}+\ell_{j+6}$. Orthogonality follows because the displaced coordinate differs from the probe. For a constant translation of a nonsign coordinate use probe $e_9$, which hits every active point. To translate the sign alone turn by $e_9$ itself. [Replay](affine.log) checks all 133 elementary permutations on all 4,096 points. If sign must be retained pointwise, omit its translation.

For any such permutation let the new address be $D A+E q+b$. Write $r=\operatorname{rank}E$. Even if $D$ is singular, the pullback compressed to old addresses is averaging over cosets of $\operatorname{im}E$ followed by pullback through $A\mapsto DA+b$ on those cosets. This latter map on coset functions is isometric, since $[D\ E]$ has rank three and sends the uniform law onto uniform output. Hence on the record $(PKP)^*(PKP)$ is the coset averaging projection. The action defect $PK^*(I-P)KP$ has rank $8-2^{3-r}$ and all its nonzero eigenvalues are one. This calculation concerns a raw affine boundary with the counted law. Other domains give different spectral values.

**Keeping the code fixed.** The exact group then has $D\in{\rm GL}_3$, arbitrary $E,b$ and $q'=q$. Elimination and section 1 implement this same group on either prepared boundary. Necessity there follows for the raw formula if the new address is required to be affine in $(A,q)$. Without that requirement the extra prepared readings can enable nonlinear functions of $q$.

For a raw code-preserving bank let $r$ be the dimension of the union of the row spaces of the $E$ matrices after taking their span. Its least refinement again remembers exactly those $r$ bits in addition to the address. The known parts $DA+b$ can be subtracted from each response and $q$ never changes. The largest such bank leaving sign fair takes all $E$ with rows in one eight-dimensional subspace avoiding sign, and all $D,b$. It has
$$
 8\,|{\rm GL}_3|\,2^{24}=22,548,578,304
$$
distinct permutations. This maximum needs no particular phase assignment and assumes no advance.

## 4. Maximizing the whole raw bank while retaining the crossing

Allow $q$ to move again, within section 3's raw group $G$. Work in the dual twelve-space of tests. Let $U$ be the three address tests' span and $\sigma$ the sign. Start with $U$ and span its pullbacks by all scripts, discarding constant terms, to obtain $W$. All pulled-back answers determine every test in $W$ by XOR. Their joint record updates by invertible substitutions. Thus this is the least reusable refinement. Put $r=\dim W$. Active cells are affine of dimension $12-r$ and all have the same size. The crossing survives iff $\sigma\notin W$. Indeed the sign is then balanced on each cell, and otherwise it is fixed. Every future sign equals the current one up to a script-dependent constant.

The largest bank of distinct raw commands for which the crossing survives consists of **all** elements stabilizing some hyperplane $W$ containing $U$ and avoiding $\sigma$. To see this, the group of any admissible menu stabilizes its $W$. Invertibility and finiteness give equality under pullback. Conversely, every command in the stabilizer of any such admissible subspace can be included together, since future address tests stay inside it.

The orbit of any $r$-space avoiding $\sigma$ under $G$ has size
$$
 O_r=2^r\prod_{i=0}^{r-1}\frac{2^{11}-2^i}{2^r-2^i}.
$$
Indeed, frames extended with $\sigma$ show transitivity. Project modulo the sign line, count the $r$-spaces by ordered bases and choose any of $2^r$ linear lifts. For $3\le r<11$ the projected spaces include all $2^{r(11-r)}$ graphs over a fixed $r$-space and at least one other space. Hence $O_r>2^{r(12-r)}\ge2^{11}=O_{11}$. Since $|G|=2^{12}2^{11}|{\rm GL}_{11}|$, the maximum cardinality is exactly
$$
 2^{12}|{\rm GL}_{11}|.
$$
Holding sign pointwise halves this count. Every maximizing bank has closure exactly its chosen hyperplane, since smaller closure would give a strictly smaller bound. The missing direction is any odd displacement of zero address, giving 256 choices. They are equivalent under linear changes preserving the address and sign individually, by adding sign to selected other raw bits.

This maximum leaves exactly two words on each active cell, with opposite signs. It gains eight bits of origin information there, or $8\alpha$ bits averaged over the packet. On the full rank-534 comparison interface of [Report 25](../../action/origin/Origin.md), common effective actors per active cell grow from $2^{524}$ to $2^{532}$ by the affine count. The averaged fourth return vanishes on every cell before and after. This maximization concerns the menu of **total commands**, independently of any actor occurrence law or the count of odd pulses on a fixed prepared orbit.

## 5. The largest comparison subspace jointly hiding sign on the prepared phase

Keep $q$ fixed but now grant the **full prepared actor bank**, including private listeners, on either actual 265-dimensional installation. Count permutations implemented by fixed total words on all eight prepared addresses. First exclude advance. The exact group on the boundaries is
$$
 (A,i)\longmapsto(D A+F(i),i),\qquad D\in{\rm GL}_3,\quad
 F_0,F_1,F_2\in\mathcal H,
$$
where $i$ is phase and $\mathcal H$ is the 265-dimensional space of binary linear readings. This group is larger than the affine-in-code group of section 3.

Indeed the boundary state is $x_i+\sum_j A_j d_j$. A fixed word is linear, so its action on address differences is independent of phase. Its output address at $A=0$ is a linear read of $x_i$. Conversely, for any $f\in\mathcal H$ there is an actor reading $f$ and silent on all three offsets. The phase span has rank 265 and the offsets raise it to 268 even after passage to comparison profiles. Thus the restriction of the dual bank to these vectors has that same rank and every consistent prescription is attained. Use section 1's two turns with this actor. Use address additions for $D$. [The exact solver](prepared.py) checks both ranks and constructs actual actors on both charts.

Let $R\subseteq\mathcal H$ be the span of all coordinates of all $F$ in the bank. Its complete value vector is exactly what must be added to the address up to reversible recoding. Necessity follows by subtracting the known $DA$. Sufficiency follows since the phase is unchanged. Sign stays fair in every cell iff all cells of this joint vector contain equal counts of both signs. Equivalently there is a matching $M$ of the 512 phases into opposite-sign pairs on which every reading in $R$ is constant. This uses uniform counted phase and no pairing selected in advance.

**The maximum dimension of such a space is 193, including the constant.** There are exactly $64!\,2^{64}$ maximizing partitions. Every maximum has 256 cells of size two, requiring just eight bits to encode. The largest bank of distinct permutations has size $168\cdot2^{579}$. These numbers apply equally to both charts.

For the proof, use [the actual opposite differences](../../action/Control.md#3-one-original-pulse-changes-the-minimum-from-265-to-511). Write $i=u+256b$ for $0\le u<256$, $b$ a bit. Every reading in $\mathcal H$ is specified by arbitrary values at $b=0$ and differences
$$
 f(u)+f(u+256)=g(u\bmod8)+c\,u_3
$$
with arbitrary binary $g$ and bit $c$. Here $u_3$ is the fourth bit. The signs at opposite phases split exactly when $u_3=1$. This gives 128 split indices, and 64 indices of each constant sign.

Contract each opposite pair to its index and draw the matching edges. The graph has degree two. A loop is possible only at a split index. Let $z$ be the number of split indices without loops. The number of components is at most
$$
 128-z+\lfloor(128+z)/2\rfloor=192-\lceil z/2\rceil .
$$
After fixing differences, each component needs at most one further bit to specify a reading, by propagation along the matching and opposite pairs. Each loop imposes $g(u\bmod8)=c$. There are sixteen split indices of every residue modulo eight, so at most $\lfloor z/16\rfloor$ such constraints can be absent. Therefore
$$
 \dim R\le192-\lceil z/2\rceil+1+\lfloor z/16\rfloor .
$$
Equality to 193 requires every split pair to match itself and the remaining components to be double edges. Each double-positive index must be paired with a double-negative index, with either matching orientation.

Conversely every such choice permits all 192 component values and a common difference $c$ on the unsplit indices. The two parallel edges agree because both endpoint differences equal $c$. Different components separate by their indicator functions. Within a double edge the two matched pairs separate by $c=1$. Thus the cells recover the matching itself, proving the count and classification. For eight simultaneous binary probes give each double edge two eight-bit labels differing by the same fixed nonzero vector, using 64 disjoint such pairs. Assign the remaining 128 labels to the loops. The component and difference rule places every bit in $R$. This attains the information minimum with linear probes. All three rows of $F$ may range independently over $R$ at maximum. Finally $|{\rm GL}_3|=168$.

The eight-bit refined record now leaves affine lines in the prepared space, so the full common actor count rises from $2^{269}$ to $2^{532}$ per active cell. The averaged fourth return becomes zero. The old signed return series and crossing remain unchanged. Thus the same eight bits can remove 263 dimensions of affine uncertainty on the installed carrier, compared with eight on the raw carrier.

**Add the prescribed advance as a separate letter.** Now the address functions must keep sign hidden under every delay. [Report 25's terminal-sign theorem](../../action/Dynamics.md#2-keeping-a-sign-maximally-hidden-at-every-later-reading) bounds each by a function of phase modulo 32. Indeed initial address and the hypothetical response to each address command are retained together by closure, and subsequent advances are admissible from that initial case. Conversely every such function belongs to $\mathcal H$ and the whole residue updates by increment. Thus the maximum subspace has dimension 32 including the constant, with five information bits. The sharp number of available **address permutations alongside advance** is $168\cdot2^{96}$ on either chart. This uses the full prepared controls with their implementation chosen separately on each chart.

## 6. Guarded negative controls and verification

Use nonzero rank-four profiles $1,\ldots,15$ with hyperbolic pairs $(1,2)$ and $(4,8)$. [RankFour.obl](RankFour.obl) retains comparison with 1. Actor 4 is silent on 1, so the total turn preserves this reading exactly. Inputs 1 and 8 both read zero forever under this letter, yet only the latter admits the effective call. One extra bit, comparison with 4, is necessary and sufficient to preserve the guard and update reversibly. Rank four is minimal with a nonzero observation span in a separated alternating space. In the plane the orthogonal complement of a line is itself. With the trivial record a single hit bit already separates in rank two.

The added [Observer 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f472b401/new/observer-composition/operational/bank/BANK.md) test uses its exact names too. Starts 1 and 5 have the same probe-1 reading forever under total actor 8. Only 5 hits. On the full sixteen points both initial fibres give a balanced hit. Removing zero leaves the zero fibre with three misses and four hits. The guarded record still has four classes.

The doubled actors $11$ and $44$ are both total identity with different effective domains. By contrast $14$ and $41$ have identical total and guarded effects, with domain $\{10,11,14,15\}$, as in the [Blueprint collision](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7a650b1d/new/blueprint-exterior/REPORT-07.md). Full effect still leaves their ordering unresolved. The menu $2,5,8$ starting with test 1 reaches span dimensions $1,2,3,4$ in consecutive rounds. [Exhaustion](physical.log) checks all 67 comparison subspaces against every nonzero actor, including the punctured two-row spectra by exact rational arithmetic.

Run `bash verify.sh` here, or `bash verify.sh --full` with the [native scratch preparation](../../native/README.md#reproducing-the-checks). The two programs give 40 native judgments, 40 isolated reversals and [40 independent judgments](independent.log) with no skips. The archival certificate tool stops at a missing `StandardComplexity` import. Lean accepts generated copies omitting only that unused import. All named profiles and readings are checked against direct bit arithmetic. [The affine](affine.log) and [prepared](prepared.log) controls check constructions and dimension arithmetic, with the general maximality arguments above supplied as written proofs.
