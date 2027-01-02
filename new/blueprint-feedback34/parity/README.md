# The exact adaptive parity price of an unsigned rank

[Reader](reader.py) · [Native](Rank.obl) · [Synthesis](native.py) · [Lean](Split.lean) · [Challenge](check.py) · [Results](replay.log)

## Theorem · All affine feedback reduces to a two-entry recurrence

A stable source holds the ordinary unsigned $k$-bit rank $x$ in $[0,N)$, $k=\lceil\log_2 N\rceil$. Each query reads a scalar affine parity of these pins, with mask and offset computed from the received prefix. Zero or one scalar replies may be flipped. Demand the source rank and the actual position of the flip, including no flip. Given the recovered rank, replaying the received path always determines that position. Hence the extra demand does not increase the optimal depth.

**There is an exact polynomial-time compiler and converse for every $N,m$ in this model.** The first $k$ questions may be taken to ask successive rank bits in increasing significance, each XORed with selected discrepancies of prior answers. After that, ordinary parity queries suffice to identify the sector. Only two small integer thresholds per depth are needed to decide feasibility against *arbitrary* adaptive affine strategies. No restriction to a predetermined mask list or pivot order enters the converse.

| Reads | Fixed affine capacity | Adaptive affine capacity | Arbitrary transcript packing bound |
|---:|---:|---:|---:|
| 21 | 65,536 | 94,208 | 95,325 |
| 22 | 131,072 | 180,224 | 182,361 |
| 23 | 262,144 | 344,064 | 349,525 |
| 24 | 524,288 | **655,360** | 671,088 |
| 25 | 1,048,576 | 1,277,952 | 1,290,555 |

The fixed column follows since more than half the $k$-cube is occupied, so every binary difference occurs. Any fixed affine panel must have distance three on the whole cube. Distinct nonzero parity-check columns attain the Hamming threshold. The last column counts $m+1$ distinct transcripts per message after padding to fixed depth. It is an upper bound only.

The 620,928 histories of [Blueprint 33](../../blueprint-demand33/REUSE.md) therefore fit in 24 noisy **interactive** reads from their rank. This does not exhibit a binary distance-three block code of length 24. It requires a stable resident and a feedback path while interrogation proceeds. Ranking, issuing a mask, maintaining the source and accepting its response are separate costs. The numerical [sequence](replay.log) meets the packing lower schedule through 4,096 rounds, ending at 58,182. This finite agreement gives no theorem that all future rounds meet it. In general the optimum is either the packing bound in reads or one greater, as follows.

## Why one extra read suffices

For $2^{k-1}<N\le 2^k$ let $m$ be the packing lower bound. Then $2^{m-k+1}>m+1$. Both sides are integers, so $2^{m+1}\ge 2^k(m+2)$. The full rank cube admits the fixed shortened Hamming panel at $m+1$. This proof applies to dense unsigned ranks and differs from the sparse ten-pin domain in [the earlier adaptive study](../../blueprint-demand33/linear/README.md). The two-entry test decides exactly which option applies. $N=1$ admits depth zero.

## Exchange proof

Fix any received prefix. For each earlier inquiry its **discrepancy** is the true affine reading XOR its reported bit, hence an affine form of the original pins on this path. The remaining cases split into a clean sector, with one possible future lie, and spent sectors indexed by the earlier lie position. The latter have no remaining lie. Their discrepancies are respectively zero and individual unit vectors. Any bit assigned separately to each sector is affine in the discrepancies by using a constant and the XOR of a selected subset. No direct reading of the true fault location is required.

Suppose the prefix already has the stated normal form. In each sector it fixes all previously interrogated low bits, since the earlier discrepancies are fixed there. The remaining higher coordinates form an initial interval of unsigned integers of some length, possibly zero. Write the lowest still unqueried bit as $b$ and the higher bits as $z$. Every sector contains both values of $b$ at each represented $z$ except for at most one **singleton**, which has $b=0$. Every later affine query is a common linear form in $(b,z)$ with an arbitrary sector offset. Conversely any such query is permitted by the discrepancy construction.

**Exchange lemma.** If a successful remaining tree of positive depth exists, its first question can be $b$ XOR a fixed offset for each current sector.

1. Pad to the prescribed depth. On any path missing $b$ up to its last question, every surviving pair differing only in $b$ must be separated by the last question. If there is no surviving pair, all survivors are singletons with $b=0$, since before the first use of $b$ both members of every pair give identical answers. Thus a last question ignoring $b$ may be XORed with $b$ there without changing any permitted answer. Every path now has a first question involving $b$.
2. Stop each old path just before its first such question, at node $v$. The question has the form $b+L_v(z)+a_{v,s}$ on sector $s$. We wish to ask $b+A_s$ in advance. Take $A_0=0$ on the clean sector. At each node choose a common output flip $c_v$ making $L_v(z_*)+a_{v,0}+c_v=A_0$ at its original clean singleton $z_*$ if present. This works even when the clean singleton first encounters a lie *before* $v$, because $c_v$ may depend on the node. With no clean singleton choose zero.
3. Every already spent singleton in sector $s$ follows a unique path to such a node $v_s$ because it cannot lie again. Set $A_s=L_{v_s}(z_s)+a_{v_s,s}+c_{v_s}$ there. For spent sectors without a singleton use zero. These are fixed constants before the new first query.
4. Ask $b+A_s$ and hold the noisy reply. Simulate the old questions preceding $v$ ignoring the held bit. At $v$ supply the held bit plus $c_v$ as the old reply. For the rest of that subtree simulate the old source by replacing its bit $b$ with
$$b'=b+A_s+L_v(z)+a_{v,s}+c_v.$$
This is an affine shear on the original pins on this path. Every subsequent query remains affine. On the sector members reaching $v$ it is bijective. The full pairs are preserved, and every reachable singleton is fixed by construction. Earlier simulated questions were independent of $b$. The honest old pivot reply on the virtual source is exactly $b+A_s+c_v$. The held error is thus relocated to the old pivot, preserving the one-lie budget. The old decoder recovers the virtual source. The node and the sector are known from the simulated path and recovered original-prefix discrepancies, so invert the shear. The decoder can then replay the actual path to locate any lie.

The exchange is a proof of existence. The next recurrence constructs the reader directly, without inspecting an optimal unnormalized tree. Repeat the lemma at every prefix, normalizing the clean orientation to zero by an optional common output complement. At least $k$ binary inquiries are necessary by counting clean messages. This argument uses one-lie structure essentially. A previously spent singleton with another lie available need not have a unique path to its pivot.

## Deriving and implementing the thresholds

After $i$ normal questions let $Q_i=\lfloor N/2^i\rfloor$. Each of the $i+1$ possible low residues, one per sector, is fixed by the reported prefix. Its interval length is $Q_i$ or $Q_i+1$ according as the residue is at least $N\bmod2^i$ or smaller. Denote the clean extra bit by $h$. Let $L$ be the number of spent sectors with an extra unit. Their identity is immaterial to feasibility since offsets are independent. Let $T_i(h)$ be the largest feasible $L$ in the abstract sector problem, with $-1$ for impossibility. This includes empty sectors. The problems are downward closed by deletion of candidates.

At $i=k$ all sectors have size zero or one. With $r=m-k$, reserve the zero suffix and the $r$ unit words if clean is present. Assign other distinct words to the occupied spent sectors, using the discrepancy parity for each suffix position. Counting the clean and spent continuations proves necessity. Thus
$$T_k(h)=\max(-1,\min(k,2^r-(r+1)h)).$$

At depth $i<k$ put $d=Q_i\bmod 2$, $a=\lceil(d+h)/2\rceil$, $b=\lfloor(d+h)/2\rfloor$. The clean extras on answers zero and one are $a,b$. A fresh lie puts the opposite clean half in the new spent sector. Thus the respective residual budgets for previously spent extras are
$$R=T_{i+1}(a)-b,\qquad S=T_{i+1}(b)-a.$$
A negative budget is impossible. Otherwise:

* When $d=0$, the $L$ larger sectors have odd size. Each can assign its one extra to either child. The smaller sectors contribute none. So $T_i(h)=\min(i,R+S)$.
* When $d=1$, the $L$ larger sectors give one to both children. The other $i-L$ give one to either child. Feasibility is exactly $L\le R,S$ and $i+L\le R+S$. Thus $T_i(h)=\max(-1,\min(i,R,S,R+S-i))$.

The root fits iff $T_0(0)=0$. To issue a query, give the first $\min(\#\text{odd},R-dL)$ odd sectors the zero-side extra, reversing the orientations of the remaining odd sectors. This assignment follows from the inequalities and needs no branch table. For $m=24,k=20$, the backward threshold pairs at $i=20,19,18,17$ for 655,360 and 655,361 are $(16,11),(7,1),(14,7),(3,-1)$. At level seventeen no clean extra is possible. Lower zero digits preserve this exclusion and permit zero spent extras. The low set bit in 655,361 breaks feasibility. Monotonicity under restriction proves the sharp capacity.

## Costs and replay

The planner performs $k$ updates on $O(\log(m+2))$-bit integers after checking the input width and computing the terminal capacity. The bit inputs are $N,m$ in binary. Very large $m$ can immediately be accepted by the fixed bound. At the optimum $m=O(k+\log(k+2))$ for $k\ge1$. Binary search in $N$ gives the exact capacity in polynomial time in $m$, the order of the output length. The reader keeps at most $m$ masks, offsets and residues of $O(m)$ bits. Straightforward mask expansion costs $O(m^3)$ elementary bit operations per acquisition and $O(m^2)$ workspace. Epochs and persistent rank conversion require their own implementation.

[Rank.obl](Rank.obl) computes each mask and offset strictly from prior received answers. A source gate network evaluates the selected parity, then XORs the corresponding test channel input. Only the resulting report reaches the receiver. The test harness has 20 rank pins and 24 independent fault-injection pins. The outputs are 24 reported bits, 20 recovered rank bits, 24 unary fault bits and a validity flag. The generated program costs 2,260 scalar products and 3,737 XORs for this entire experiment. The native interpreter tests 150 cases and each of three judgments inverted. Bit-parallel evaluation of the emitted gates checks all 15,523,200 admissible histories. At rank zero with the first answer flipped, freezing the clean query sequence makes the adaptive decoder return rank one and no lie. Thus reusing the clean masks fails.

Run `python3 -B parity/check.py` from the study folder with `OBL` and Lean 4.36 on PATH. It independently explores every affine pivot and sector orientation through depth ten, checks [the arithmetic lemmas](Split.lean) and regenerates the interpreter fixture. After eliminating the lowest nonzero pivot of any remaining linear mask, each sector remains an initial interval in the other bits. Indeed the solved pivot depends only on higher bits, so the induced order is increasing. In an interval of length $u$ a pivot at position $p$ gives each child $2^p\lfloor u/2^{p+1}\rfloor$ items plus the two parts of the remainder cut at $2^p$, with sector orientation free. A pivot above all remaining bits covers a pure offset query. This explains the independent recursion in [check.py](check.py). Lean verifies the budget arithmetic, shear identity and explicit 24-read threshold computations. The tree exchange is a written proof. The old discrepancy method and standard one-lie search background are linked in [Blueprint 33](../../blueprint-demand33/linear/README.md). This theorem concerns ordinary rank intervals and does not grant free nonlinear re-encoding, parity hardware, source persistence or physical scheduling.
