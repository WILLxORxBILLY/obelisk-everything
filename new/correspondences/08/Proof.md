# Arbitrary dense frames from one anchored episode

## 1. The task and the total bill

Work over the binary field. A captured roster is an r by m matrix W of actual columns, including repetitions and zeros. It supplies the tied cubic and product
$$C(x,y,z)=\sum_j (w_j^t x)(w_j^t y)(w_j^t z),\qquad x*y=W((W^tx)\odot(W^ty)).$$
An accepted frame F has r columns, $F^tF=I$, and the same cubic for **all** inputs. We must find it up to order, or correctly refuse. Orthogonality is in the public coefficient metric. No column, ordering, paired layout, positivity, or frame validity promise is imposed on W. An absent or failed contact is a distinct refusal. We price a fixed excess cap $m\le r+t$. If $m<r$ the repeated-leg transfer cannot have rank r.

**Theorem A.** With the [07 complete event boundary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Monitor.md) and **genuine mutual comparisons in the same known rank space** as the captured words, exact acquisition and certification take deterministic $O_t(r^2)$ total binary work, bits moved and retained bits. The chart can be any dense orthonormal basis. This includes malformed lists, nonassociative calibrated lists, replacements of six or more columns, and arbitrary duplicates. The proof does not call an oracle for tensor coefficients. See [physical implementation](Physical.md) for the access and price of each observation. [Theorem B](Raw.md) removes mutual measurements on independently calibrated raw inputs and identifies the exact remaining matrix verification problem without calibration.

The price counts individual binary gates, copied bits and unit physical comparisons of already installed operands. A fabricated matrix supplied as software input is not an established physical comparison. We assume the r-dimensional comparison law, compulsory complete event boundary, actuator attachment and protected copies specified in Physical.md. Any cost of *deriving* those laws from untrusted bit tables belongs to a different task. An early refusal must be enforceable or the episode must have a linear horizon. A stalled apparatus has no finite completion guarantee.

## 2. From the moment inequality to a small set of exceptions

Suppose the answer is a frame F. Remove zero columns and reduce multiplicities modulo two to A for this argument only. Repeated-leg transfer gives $AA^t=I$, so A spans. Put $s=m-r$ and let S be the symmetric difference between A and F, of length N and rank l. If S is empty, every frame atom has an occurrence. Otherwise
$$6\le N-2l\le |A|-r\le s.$$
The first inequality is the order-three triangular quotient bound of [07](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Moments.md), reproved in [Moments](Moments.md). The second follows since adjoining the common columns to S spans r.

**Localization lemma.** In addition, $l\le 7s/6$. Write H for the space of linear evaluations on S. Its dimension is l, it has full support, and $H^2$ (span of coordinatewise products) lies in $H^\perp$ by cubic cancellation. Let h be the dimension of the stabilizer algebra of $H^2$ under coordinatewise multiplication. The [code Kneser theorem](https://arxiv.org/abs/1501.06419v2), Theorem 3.3, gives
$$2l-h\le\dim H^2\le N-l.$$
Over the binary field the unital stabilizer partitions positions into h blocks. In detail, positions are equivalent when every stabilizer word agrees there. For a chosen class, multiply words or their complements separating its representative from each other class to obtain the class indicator. Thus these disjoint indicators form a basis. On each block the restricted columns still cancel cubically, since multiplying any two evaluations by that indicator stays in $H^2$, orthogonal to the third. Each block is nonempty, simple and nonzero, so its size minus twice its own rank is at least six. The sum of block ranks is at least l. Hence $6h\le N-2l\le s$, giving $l\le N-2l+h\le 7s/6$.

At most l true frame atoms are missing since those atoms are independent in S. Mark one slot per represented true atom. **All but at most**
$$b=s+\begin{cases}0&s<6,\\ \lfloor7s/6\rfloor&s\ge6\end{cases}$$
**physical slots have thus been marked**, including when A was obtained by cancelling many pairs. The marked columns are orthonormal and genuine atoms. This statement is existential. The algorithm never knows the marking.

## 3. Remove certified atoms without guessing the frame

Receive the actual slot Gram matrix $G=W^tW$ and form $E=I_m+G$. Every one-entry, including a loop, touches an unmarked slot. Scan for disjoint edges greedily, marking both endpoints of each selected edge (just one for a loop). Reject on the $(b+1)$st selection. A genuine frame cannot fail, since each disjoint edge needs a separate exceptional slot. At termination the selected endpoints X cover every edge and $|X|\le2b$. The remaining columns R are orthonormal. We have not yet proved they are atoms.

For each $i\in R$, test
$$D_i=\sum_{j\in X}G_{ij}w_jw_j^t=0.$$
To do so compress W on X into any independent basis B of its column span, $w_j=Bv_j$. Then test the same sum with $v_jv_j^t$. Equivalence follows by a left inverse of B. This needs only small matrices. For an R-column the whole multiplier is $w_iw_i^t+D_i$ since R is orthonormal. Thus a zero test is **exactly** the single-atom identity. In a frame it says multiplication has rank one and fixes that direction, so it is a frame atom. Conversely any R-column equal to a frame atom passes. Reject if more than b fail. Retain all passing R-columns as U, even before knowing global validity.

**Why the remainder is small and exact.** U is orthonormal. For any u in U, $C(u,y,z)=(u^ty)(u^tz)$. Removing all the U cubes therefore leaves a tensor vanishing on every leg in their span, by symmetry. Set $P=I+UU^t$. There are at most 3b physical columns Y left, and replacing each by $v_j=Pw_j$ leaves the remaining tensor unchanged. Use the G entries to do this projection. The orthogonal complement has dimension $d=r-|U|\le3b$. Reject if the projected columns fail to span d. They must span in a frame by the transfer law. This step includes the possibility that many retained atoms had nonzero pairings with exceptional slots. Dropping their influence without projection would be unsound.

For a basis x of the projected span, successively split each current cell by taking bases of the image of that cell under $M_x$ and $I+M_x$ for the projected product. Reject if the total dimensions cease to sum to d. On a true frame these are coordinate partitions of atoms, and the joint eigenvalue words distinguish every two atoms since the x's span a nondegenerate space. At the end require d lines and check their representatives form an orthonormal system and multiply coordinatewise on every basis pair. If d is zero the empty system passes. These final checks suffice even if intermediate images happened to overlap on a false input. Bilinearity and the proved vanishing of all mixed terms now give equality on every triple. The atoms of a coordinatewise Boolean algebra are intrinsic, so the answer is unique.

This also validates the **full transfer and unit**. Equality to the returned frame forces $C(x,x,z)=x^tz$ and $C(\mathbf1,x,z)=x^tz$. A direct optional transfer check can use the Y columns and the final d lines after removing U. Compare their two sums of outer products in a basis of their combined span (at most 6b), using the same left-inverse argument. Apply weights $w_j^t\mathbf1$ for the unit test. No dense matrix product is needed when G is a genuine measurement. The code uses the implication from tensor equality.

## 4. Operation ledger

Write $a=1+b$. After the capture bill, the following loose uniform bounds count single-bit operations. Comparisons of packed integers in the reference implementation are expanded in this ledger.

| Stage | Work bound | Reason |
|---|---|---|
| Matching and selection | $O(a m^2+a mr)$ | Up to b+1 complete scans, selected-column masks, no hidden sort |
| Residual tests | $O(ra^2+ma^3)$ | At most 2b columns for elimination and small sums of outer products |
| Complement projection | $O(a mr)$ | For each remaining column, at most m length-r XORs |
| Restricted splits and final verification | $O(ra^4+a^5)$ | At most 3b directions, at most 3b cell basis vectors per round before rejection, and small elimination |
| One application, with inputs retained and result XORed into a target | $O(r^2)$ | Two coordinate transforms, r ANDs, synthesis and optional inverse |

Fixed arrays, masks, running cumulative choices and one-hot pivots implement these bounds without free address lookups. For example, select the first uncovered edge by a prefix OR scan over all entries and distribute its two endpoint indicators down the corresponding rows and columns. Elimination of a constant number of length-r words uses a first-set-bit scan and masked row updates. There is no search over subsets of size t. The algorithm is polynomial even if t grows. Its quadratic conclusion fixes t. Peak storage is at most the work bound by retaining every binary gate result. A reversible compute, copy the approved result, and uncompute implementation changes work by a constant factor given access to all saved inputs and inverse operations. It cannot undo an irreversible refusal or erase a physically missing history.

The accepted family includes all square frames. The [paired subfamily](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/07-pairs.md) alone has $2^{\binom{\lfloor r/2\rfloor}2}$ distinct products. Its matrices are $I+UAU^t$ with disjoint pair-sum columns of U and symmetric zero-diagonal A. Since $U^tU=0$ they compose by addition and no nonidentity member is a permutation. Any record supporting all future products without further source access must distinguish them. Thus the quadratic order of retained bits, and hence total work including writing them, is optimal in the worst case. This is a lower bound on independent reuse, not on one yes/no flag.

[Implementation](dense.py) · [Checks](checks.py) · [Results](tests.txt)
