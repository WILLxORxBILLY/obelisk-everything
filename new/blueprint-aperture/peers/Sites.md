# Testing a law that acts through the elementary factors

[Overview](README.md) · [PairFold](Inverse.md) · [Aggregate program](native/Aggregate.obl) · [Proof checker](Dynamics.lean) · [Response atlas](index.html)

## 1. State the added rule before asking what follows

Use the same separated binary bank and support as [site-binding](https://github.com/WILLxORxBILLY/obelisk-everything/tree/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding). Verification basis $e_i=2^i$ for $0\le i<8$, alternating matrix $B$ given by cube adjacency on the three-bit indices, and $q(x)=\sum_i x_i+\sum_{i<j}B_{ij}x_i x_j$. A lawful frame is an independent eight-subset of the 120 odd profiles closing positively to all 120. A positive production adds two hitting operands. The selected contact graph has edge $uv$ iff $B(u,v)=1$. Unless specified otherwise the five actual pins in order are

$$P=(32,2,1,4,64).$$

Their Gram table is a path. The cube and its earlier rival add respectively $(8,128,16)$ and $(41,128,16)$. Their three exterior columns on the path are $(10,17,21)$ and $(2,17,21)$, in little-endian order. Both pass the same one-hop locality verdicts for every nonlinear update sensing and writing only through the pins. We do **not** grant those verdicts as free data in the price search.

**First control.** Fix an issued machine law on the actual wires without an axiom tying those wires to membership. Give it every intervention common to both assignments. Update and release commute with changing just the latent assignment. [The controlled history proof](Inverse.md) applies at every time, even when the machine law is fully known. In the plane $B(a,b)=1$, independently toggling $a$ is still one direction in $F=(a,b)$ and two coefficients in $G=(a+b,b)$. Both regenerate the same positive bank. This is the smallest separated nontrivial example. A clock or a longer record alone adds no information.

**New experiment.** Declare the following specific rule. Every elementary factor $v$ acts by F18 on a fresh copy of the same input $x$. Include each such difference exactly once and no others, then sum in the bank. Sample stable fixed pin readers and feed the resulting profile forward. A launch can be reset between trials. Write $F$ for the matrix of site columns in the common ambient basis. Then

$$L_Fx=\sum_{v\in F}(T_vx+x)=FF^t B x,\qquad F^{-1}L_F F=F^t B F=G.$$

Each elementary coefficient after the update is the parity of its neighbors. This law can be executed using `turn` and `other`. There is no assumption that it is the unique natural law, is a composition of reversible turns on a single copy, or has to occur. It is a specified use of fanout, capture, summation and feedback. Its **factor-dependent** clause is what can put the geometry into the data. In [Plane.obl](native/Plane.obl) the maps on $(a,b,a+b)$ are respectively $(b,a,a+b)$ and $(a,a+b,b)$. Launching $a$ and comparing with $a$ distinguishes these two labelled alternatives in one tick. With no named anchor their graphs are the same edge.

## 2. The exact full-operator ambiguity

With arbitrary common inputs and a separating reader bank one tick determines $L_F$. Write $F'=FO$. Since $B$ and $F$ are invertible,

$$L_{F'}=L_F\quad\Longleftrightarrow\quad OO^t=I.$$

Intersect this binary orthogonal group with the actual oddness, independence, closure and grounding conditions. Quotient by permutations of indistinguishable sites and any further law-preserving simultaneous relabellings allowed by the instrument. Conversely each surviving matrix gives the identical ambient operation, hence identical responses to any shared sequence of launches, resets, intermediary ambient perturbations and reads. This remains true if a common ambient input is added at every tick. It need not survive calls explicitly tied to different selected factors.

Reorder common sites first. Their coefficient columns in $O$ are unit vectors, so orthogonality splits off that identity block. In dimensions one, two and three every orthogonal matrix is a permutation. Columns need odd weight. In dimension three the only extra choice, 111, is orthogonal to no other odd vector. Thus at most three unauthenticated factors leave no ambiguity in the unordered set. The bound of five anchors in rank eight is sharp **uniformly**.

For four anchors use the cube in increasing basis order and the alternative

$$F'=(14,13,11,7,16,32,64,128).$$

On the first four sites take $O=I+\mathbf1\mathbf1^t$, extended by identity on the last four. It is orthogonal in characteristic two. The changed sites are triples of a square face, each with two internal edges and hence odd charge. All eight generate the 120 odd elements by positive productions, verified by [direct closure](graph.py). Each changed site now has three links across the two faces. The two squares retain four edges apiece. The total rises from 12 to 20 although the entire operator is unchanged. In both graphs it is local by the declared rule. The four common sites here differ from the five-pin experiment. This is a universal lower-bound witness, not a claim that every four-site choice fails.

## 3. The exact partial-response fibre

Write $E$ for the first five coordinate columns in frame coordinates. The preparation $FEm$ is a path sum. At tick $t$ its five fixed reads are

$$y_t(m)=E^t G^{t+1} E m,$$

where the superscript on $E$ denotes transpose. The extra power comes from the read. Time zero is the common pin Gram matrix $H$. Restrict the equations to the actual launched subspace and measured rows. Equality of these records is necessary and sufficient under this interface. Sixteen consecutive powers suffice for all-time equality between two eight-dimensional binary systems by the direct-sum recurrence. The audit retains through tick 16. Common feedback inputs cannot resolve a full transfer tie. If a separate controlled operation is permitted, close the joint reachable space under it as well.

For $G=\left(\begin{smallmatrix}H&C\\C^t&R\end{smallmatrix}\right)$, the first two nontrivial blocks are

$$H^2+CC^t,\qquad H^3+HCC^t+CC^tH+CRC^t.$$

Here $C$ contains the exterior columns and $R$ the three internal edges. In arbitrary size the generating function of the complete pin-to-pin powers is the formal inverse of

$$I-zH-z^2 C(I-zR)^{-1}C^t.$$

This follows by eliminating the exterior block in $I-zG$. With fixed $H$, identical complete pin data are therefore equivalent to identical $CR^kC^t$ for every $k\ge0$. This is a concrete graph test even when individual hidden directions cannot be observed.

In the present three-exterior case, if $C$ has rank three then $CC^t$ identifies $C$ up to permutation. Indeed its image equals that of $C$, so a rival is $CO$ and a left inverse gives $OO^t=I$. A left inverse then extracts $R$ from $CRC^t$. This proves two-tick reconstruction with a full pin panel for any such frame. Without the rank assumption one must retain all compatible factorizations.

### A two-launch cube certificate

Launch pin 0 alone, then pin 3 alone after reset. The returned five-bit masks should be

| Launch | Cube tick 1 | Cube tick 2 | Rival tick 1 | Rival tick 2 |
|---|---:|---:|---:|---:|
| 1, pin 0 | 1 | 2 | 1 | 0 |
| 8, pin 3 | 8 | 20 | 2 | 20 |

These values are executed in [Aggregate.obl](native/Aggregate.obl). Neither the labels nor the operator of an abstract guessed cube enter the read circuit. The construction supplies the actual named factor participation for each candidate. The same two tests suffice on **every** admissible completion of the pins.

**Proof.** Let the rows of $C$ be $a,b,c,d,e$ as three-bit vectors. Subtracting the known $H^2$ at the first tick gives the two columns of $CC^t$ equal to 4 and 10. Hence $a\cdot a=0$, $a\cdot c=1$, so $a$ has weight two. Rename exterior lanes so $a=6$. Interchange its two high lanes if necessary so $c$ has high bit one. The remaining dot products force

$$ b\in\{1,7\},\qquad(c,d)\in\{(4,1),(5,7)\},\qquad e\in\{0,6\}.$$

Thus the columns in the chosen order are $(10+4s,V,V+4)$ with $V=1+2j+8s+16k$, $s,j,k\in\{0,1\}$. There are just 64 cases including the eight internal edge choices. The second tick leaves eight. Compute the quadratic charge determined by this Gram matrix with all basis charges one. Its number of odd values has to be 120. Only columns $(10,17,21)$ and internal edge UV pass. The cube attains them. See `Dynamics.normalize`, `Dynamics.select` and `Dynamics.attain` in [the Lean proof](Dynamics.lean). [An independent direct scan](graph.py) starts from all 5,984 sorted triples with repetition and eight internal masks, prior to imposing the charge count. The three lanes may be renamed after testing. The two launches certify the pinned graph, which still has twelve concrete ambient lifts in the parent support.

**Sharpness under this launch/read convention.** [graph.py](graph.py) regenerates actual independent admissible sets from the 120 profiles and checks all pinned multiplicities against [the parent catalogue](source/pins.tsv). For every one of the 31 nonzero pin sums at least 32 classes including the cube remain even for an unlimited trajectory, as certified by [one actual rival per mask](data/graph.json). At one tick no two launches work. Three suffice, for example 1, 2, 4. At two ticks exactly 90 unordered pairs work. By the third tick 162 pairs work and this is the final count. These are impulse launches with reset and all five pin readings available. A changing input stream combining several interventions is charged for each input, and a fuller observer is another experiment.

For the specific 1,8 two-tick test order the 20 bit positions by launch, then time, then pin, starting at zero. Retain positions

$$0,1,2,3,4,7,11,12,14,17.$$

The minimum fixed subset has ten bits and there are 43 such panels. Intersect the difference supports of the challenge answers with each rival's required separation clause. Minimum hitting set gives the price. Independently, [independent.py](independent.py) computes every rival agreement mask by direct matrix multiplication, marks their downward closure on all $2^{20}$ subsets, and counts all remaining panels. This is a minimum for those two launches and two ticks, without arbitrary bit synthesis or outside questions. Their four issued updates require 32 site turns and 32 differences, plus 28 XORs to combine them and ten retained pin comparisons. The diagnostic native run deliberately measures more.

## 4. Actual intersection with the earlier certificates

A stable tap on each exterior factor of a given path actor returns $h_i=B(a,v_i)$ provided the indicated opportunity occurs. Write $E=[\sum h_i=1]$ and parity $L=\bigoplus h_i$. Use the real earlier panel $E$ at masks $2,3,5,9,24$ and $L$ at 3 and 24. It uses 15 lane captures and seven released bits. The cube gives $E=(1,0,1,0,0)$ and $L=(1,1)$. The native aggregate fixture enacts these additional turns separately on both candidates. [Binding.shorter](Binding.lean) verifies sufficiency independently. The singular masks 5 and 9 use `other`. Restricting to positive intervals loses that five-call shortcut. The price of this earlier anonymous service cannot be replaced by the price of a temporal experiment with factor-dependent feedback and fixed pin access.

![What each boundary recovers](plates/limits.png)

The full transfer partition has 3,322 classes after one tick, 6,977 after two, and 7,252 after three. No further refinement occurs through the sufficient horizon. All-time fibres comprise 7,236 singletons, six groups of size 21 and ten of size 27. For example, exterior triples $(124,146,16)$ and $(16,46,168)$ in the common pinned bank yield 10 and 16 edges yet the same entire pin transfer. The exact largest example list is in [graph.json](data/graph.json). These are limited-reader ties, distinct from the full-operator counterexample above.

* Intersect **all** histories with the actual five-call answers on each candidate. The largest remaining fibre is 16. The cube itself was already a singleton. This panel is a cube certificate, not a general decoder.
* Intersect all histories with complete exterior columns, obtained with five independent masks and stable lanes. Up to exterior permutation this leaves 7,512 singleton classes and 60 two-way ties. Every remaining tie can be settled by **one** exterior comparison chosen after seeing the data. The audit enumerates every alignment of repeated columns and requires the selected pair to separate all alignments of the two distinct classes. A tie with columns $(1,1,4)$ and internal masks 1 and 7 proves one can be necessary.
* For **named** channels the residual maximum is three labelled tables. In the three-way cases the alternatives have the single internal edge in any of three positions. Two binary comparisons can be necessary for labelled recovery. [Joint counts](data/joint.json) make the difference between alignment and graph class explicit.

Without the temporal record the previous two-comparison obstruction stands already for **shape**. Split off the first four path pins and orthogonalize the outsiders against them. The remaining alternating four-block contains $z=p_0+p_2+p_4$ and three corrected outsiders. Put $t_i=B(z,v_i)$. Expansion of its determinant gives $t_U d_{VW}+t_V d_{UW}+t_W d_{UV}=1$ over the binary field, with the corrected edges differing by known offsets. At least one coefficient is nonzero. Measure the other two edges and solve. [Residual.obl](native/Residual.obl) runs the four actual completions of columns $(6,10,16)$ with 9, 10, 11 and 12 edges and reads UV and UW. The time law reduces that old worst-case shape price from two to one when the **complete** pin transfer is also granted. Acquiring those histories is an extra cost.
