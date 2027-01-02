# A 38-contact exact coherent comparator

**Theorem.** With the stationary closed hidden qubit and the discrete free operations of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md), 38 raw contacts suffice on every branch. The mean of this construction is $197/8$. The old construction cost up to 42 with mean $51/2$. No gate, hidden inverse, device advice, retry or postselection has been added.

The new operation in the decoder is a **joint three-sign query** made out of six ordinary pair measurements. Its three surviving ports are correlated. Treating the answer as two successive comparisons would reveal too much and consume a needed degree of freedom. This is why the [previous 42 optimum](../oriented-contact/README.md) for the single-read and two-sign decoder is compatible with the improvement.

**Sharpness.** For the specified two kinds of fresh exclusion guarantee with worst-case prices 14 and 10, 38 is optimal even with arbitrary free decoding and adaptive purchases. Section 5 gives a density proof. The bound does not extend automatically to joint acquisition, other packet types or the full memory amplitudes. The [independent ten-call exclusion](../phase-deadline/README.md) supplies a general lower bound of 11.

![Six pair measurements and the exact cost laws](triangle.png)

[Reproduce](HANDOFF.md) · [Decision tree](decision.json) · [Exact transcript](replay.txt) · [Ledger](LEDGER.md)

## 1. Issue seven sign blocks

A raw contact on two sharp occupations $(h,h\oplus r)$ returns both occupations, reports $r$ classically and acts by the fixed unknown $M_{r,h}$ on the same inaccessible qubit. All four unitaries are independent parameters. There is no other private fine record. Free operations are paired preparations, signed Majorana exchanges, even products of endpoints, sharp pair measurements, discards and classical control in a known signed frame.

Each fresh lowercase letter opens two fresh Bell pairs of modes by comparing one member from each. Either report is fair conditional on **any** previous history by orthogonality of occupations and norm preservation. The remaining coherent bit is the first occupation. Revisit on the same two modes. A capital means complement both occupations by an even endpoint product before the visit and undo by its actual inverse afterwards. Repair the Bell frames using the public reports as in 27. Each letter now carries two repeated alternatives $|0^4\rangle,|1^4\rangle$. Use the orthonormal basis

$$G_j=(|0^4\rangle+(-1)^j|1^4\rangle)/\sqrt2.$$

A P purchase supplies two blocks with zero component on $G_1G_1$. A T purchase on a split supplies three with zero component on $G_1G_1G_1$. The following are **literal chronological** words. Each packet starts afresh.

| Type and reports | Word | Keep | Cost |
|---|---|---|---:|
| Either, first two equal | xX yY Xx | x,y | 6 |
| P, first two unequal and last two equal | xX yY zZ Yy | y,z | 8 |
| P, first two unequal and first equals third | xX yY zZ yY Zz yY xX | x,z | 14 |
| T, first two unequal, either third | xX y zZ xX Y zZ | x,y,z | 10 |

Choose P or T **before** acting after y. All words in the same choice agree until the deciding report. Buy three packets. Try T until the first split, keeping a P on each earlier equal opening. After that split buy P for the remaining packets. When all three are direct P packets, adjoin four vacuum modes as a seventh block to the last pair. Vacuum is $(G_0+G_1)/\sqrt2$. Since that pair already excludes 11, the enlarged triple excludes 111. In every case route the two pairs to ab, cd and the triple to efg by known block relabelling. The supported sign basis strings satisfy

$$ab=cd=efg=0.$$

This is an inclusion of linear spaces. No sign has been measured or supplied classically. All later actions during preparation are on the remaining systems and preserve previous support inclusions.

**Operator audit.** For the adjacent match write $L=BA,R=AB$ for the two balanced visits in its sector. The forbidden sum is proportional to $R(L-R)L-L(L-R)R=0$ by Cayley–Hamilton and equal traces. In the gap case let E be the middle balanced visit on either fixed middle history, $P=EL,Q=ER,C=QP-PQ$. The forbidden expression multiplied on the left by E is $PCP-QCQ=0$ since $PCP=\det(P)C$ and similarly for Q, with equal determinants. E is invertible. This argument uses no inverse pulse. The gap tensor is the prior oriented rank-three example.

For T, write $W_0=BA,W_1=AB$ for x and $V_0=FE,V_1=EF$ for z. The y updates are C,D. At fixed x,z set $X=VCW,Y=VDW$. Alternating in y gives

$$YX-XY=\det(W)VC\operatorname{adj}(D)\operatorname{adj}(V)
-\det(V)\operatorname{adj}(W)\operatorname{adj}(D)CW.$$

This follows by replacing $Y$ by its two-dimensional adjugate in the reversed commutator. Each term is independent of one remaining bit. Their mixed difference is zero. [Triple.lean](../oriented-contact/Triple.lean) proves it even with independent sector pairs. [schedule.py](schedule.py) also expands all issued words on the four generic matrices. On a split the T word fails the x,z pair guarantee and truncating its last call breaks the triple. Its useful output is exactly the weaker promise needed here.

## 2. Measure three signs and keep a cycle

A port consists of four distinct endpoints with a fixed order. Its parity operator is the ordered product $Q_v$ of the four Majoranas. A sign bit $s_v$ means eigenvalue $(-1)^{s_v}$. A block has a left and a right port. Put $B(i,j)=-i\gamma_i\gamma_j$. For the matching of four vacuum modes from left to right, the ordered left product sends $|0^4\rangle$ to $|1^4\rangle$ and the product of both port parities stabilizes vacuum. Thus $G_j$ is the normalized parity projection of that matching with **both** labels j.

More generally keep a known signed matching M with edges between ports. Use the simultaneous parity projection of its pure matching ket onto the current labels. In a connected component the product of all port parities equals a known sign on the matching, computed by multiplying edge operators with their signs and reordering. Every proper nonempty subset has an edge leaving it, whose sharp pair anticommutes with the subset product. Hence exactly one XOR constraint holds on the labels. Every consistent assignment has squared projection norm $2^{1-v}$ on v ports by expanding the projectors. In particular **any one port projector is redundant** given all the others and the known matching. This calculation works for signed frames of either orientation.

Start with seven two-port components. Select the left ports of a,c,e. For each selected port in cyclic order measure two disjoint pairs from its last two endpoints to the next selected port's first two. These six commuting reads consume twelve endpoints. Their product is $Q_a Q_c Q_e$ in these orders. Thus the XOR of their negative tags gives $a\oplus c\oplus e$. Each right port remains intact. Two matching edges now join each pair of surviving ports, forming a triangle.

Here is the local rule explaining this and every subsequent measurement. Select at most one port per input component. Omit its redundant projector. The remaining parity projectors commute with the measured pairs. Acting on the underlying matching, a read joining two endpoints from distinct edges replaces them by the measured edge and connects their two former partners. The new edge sign is the product of the two old signs and the tag, with the reordering sign computed in the Clifford algebra. The anticommuting old edge makes this read fair on the underlying matching. In our uses every selected endpoint had a distinct unselected partner, so this applies to all the reads. Discard the measured factors. Reimpose the remaining parity projectors. The new matching is known from the tags alone. The net XOR of the removed labels is the product of the measured eigenvalues with the known ordering sign. The output is zero on incompatibility and otherwise proportional to the projected new matching. This proves the operation on each basis ket, with all phases allowed to persist in the coefficients.

The rest of the tree uses two operations.

* A binary join consumes one port in each of two distinct components, measuring four corresponding pairs. One component has size two. The other has size two or three. This replaces a port with its opposite from the two-port component and preserves the parallel-edge or triangle pattern.
* A single read consumes a port by measuring two pairs on it. In a triangle pair each of the two lanes leading to one neighbor to a lane leading to the other. The two remaining ports are now joined by four edges. In a two-port component the remaining port can be discarded, since the sign of the consumed one fixes the other.

Orders are bookkeeping. For any ordering compute the offset from the signed product of the measured $B(i,j)$ relative to the ordered product of the consumed $Q_v$. Keep the original port orders for reporting the bits. [ports.py](ports.py) verifies the generator signs, compatibility, number of fair projections and full stabilizer equality on the five local patterns. It checks all tags of the canonical frames. The matching argument allows arbitrary inherited edge signs and permutations.

## 3. The controller and the terminal correction

Number the two ports per block consecutively from 0 to 13 in abcdefg order. At a query in [decision.json](decision.json), the first list gives the ports consumed and the next two entries are the subtrees for XOR zero and one after the ordering correction. For instance the root consumes 0,4,8. On zero compare 1,10. On one read 9. A keep leaf specifies two surviving ports in one two-port component and both known parity bits.

To derive the policy, enumerate queries taking one port from each of one or more distinct components. Partition the live support by XOR, delete the consumed ports and unite the remaining ports of the queried components. Drop singletons. Seek a move winning on every nonempty part. A fixed port in a triangle can be brought to a two-port component by reading a different port. [decoder.py](decoder.py) compiles the tree and independently walks it with the original signs on all 63 inputs, checking component membership and the physical query types. No queried port is reused. The deepest path uses five queries including the initial triangle. Removing any one promise gives concrete errors. [Decision.lean](Decision.lean) checks the live-port signs on all 128 strings under the promises. The E and U native programs compute the parity decision and verify the two signed output corrections by force on the admitted fibre.

At a keep leaf route the four parallel edges to the four output modes by signed Majorana exchanges. Record the induced signs and the permutation sign on the left port product. Correct negative matching edges by their right endpoints, including a blank spectator endpoint if the count is odd. This even product commutes with the left parity. When the corrected left parity bit is one, apply the phase of one mode to reverse it. This gives exactly $G_0$ up to global phase. The 32 possible final matching and left parity frames are checked in ports.py.

For a fixed complete tag record every admissible basis input therefore gives zero or the **same pure output ray**, tensor a possibly different spectator vector. Linearity proves the statement for every superposition entangled with the inaccessible memory and any reference. A destructive read or a collision of histories cannot introduce a forbidden output. Completeness of the pair measurements ensures total probability one.

## 4. Deliver the instrument and account for cost

Use the [verified return of 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/physical.py). For the four ordered data endpoints put $T=d_1d_2d_3d_4$. Measure the four data-to-left pairs, then apply the tag-dependent signed exchanges with the right endpoints. A tag tuple $t_i=\pm1$ induces

$$K_t=\frac{I+T\prod_i t_i}{2\sqrt8}=\frac{\Pi_r}{\sqrt8},\qquad r=-\prod_i t_i.$$

Eight tags give each answer. The delivered map per answer is $(\Pi_r\otimes I)\rho(\Pi_r\otimes I)$ with data back on the named wires. The upstream basis-column replay includes relative phase. The preparation acts on the environment and leaves a fixed pure resource, so this remains valid for initially correlated memory after forgetting internal tags and tracing the private system. No reset of that system is claimed.

Each P has cost 6,8,14 with probabilities $1/2,1/4,1/4$ even after a prior record. On the first split the ten-call T replaces the remaining P strategy on that packet. With $f(z)=z^6/2+z^8/4+z^{14}/4$ the cost generating polynomial is

$$z^{18}/8+\sum_{j=0}^2 2^{-j-1} z^{6j+10} f(z)^{2-j}.$$

The mean is $197/8$, the maximum 38 occurs with probability $1/32$, and the minimum is 18. Some intermediate tail probabilities increase. The mean and deadline improve without stochastic dominance.

At most nine four-mode blocks (eighteen two-mode Bell preparations) suffice, with one extra blank mode for parity correction. The all-direct branch has room for the additional vacuum block within that budget. At most nineteen complemented contacts use inverse frame corrections. The decoder uses at most $6+4\cdot4=22$ pair reads, then four data reads and four return exchanges. Output routing uses a bounded signed permutation of the endpoint array. There are no charged inputs or silent additional raw contacts. These are logical counts, with no assumed routing time or hardware fidelity.

## 5. Exact optimality for the fresh exclusion interface

Give the controller P at price 14 or T at price 10, on fresh blocks. Each supplies only the exclusion, with arbitrary state and correlations inside the promised support. Permit arbitrary adaptive free processing and interleaved new purchases. No observations or advice from inside a purchase. The prices also apply on the adversarial report path in the prior [single-guarantee word grammar](../oriented-contact/README.md). The theorem in this section concerns only that information contract.

**Density lemma.** On k fresh blocks a uniform independent sign string gives the product of the mixtures of $|0^4\rangle$ and $|1^4\rangle$, hence a paired mixture. Under any free controller, including conditioning on classical records, the output cat probability averaged on this experiment is at most $1/2$ by the sharp-pair orthogonality argument of [phase-deadline](../phase-deadline/README.md). So a free decoder cannot succeed deterministically on a support of more than half the cube. For example two pair exclusions leave nine of sixteen.

For adaptive purchases, feed independent uniform signs without enforcing promises. Compare with a process drawing each purchase uniformly **conditioned** on its promise. Every fully compliant refined path with p pairs and t triples has likelihood in the first experiment equal to its likelihood in the second times $(3/4)^p(7/8)^t$. Conditional measurement probabilities given the signs and past are identical. The conditioned process has total mass one and must always yield the cat. Complete the controller arbitrarily on noncompliant records. With cost at most 37, the minimum likelihood ratio is $9/16$, already impossible. At cost 38 the first possible ratio below half is $63/128$ for two pairs and one triple. The construction above realizes it with the three-port parity query. The arithmetic threshold is also checked in Lean.

The general necessary budget for fresh exclusions of sizes $k_j$ and costs $c_j$ requires at least one compliant purchase history with $\prod_j(1-2^{-k_j})\le1/2$. Density alone need not supply a circuit. Here the missing circuit is precisely the triangle and its live-port decision tree.
