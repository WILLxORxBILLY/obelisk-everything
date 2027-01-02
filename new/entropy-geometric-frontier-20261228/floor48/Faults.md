# An exact threshold for renewal under variable gain

## A distinction invisible at the phase level

Use the six fixed rays, the original ordered K and the ideal wall. After exact preparation allow a positive multiplicative error on each candidate **before** the cap test. Write its natural logarithm as $\delta$. A bound $|\delta|\le E$ permits different errors on every attempted product, even two attempts with the same inputs. This is adversarial tolerance, without a distribution. No rotations or directional errors. All successful products must remain in $[f,1]$ for a fixed $f>0$. A retired operand cannot be addressed or recovered by copying an old value. Moves, renamings and copies count as the same operand until the last copy retires. Each finite prefix has finite live stock. An infinite service must make infinitely many products.

**Retiring every expression and tolerating any constant positive error budget are incompatible.** This holds for arbitrary adaptive pair selection, arbitrary finite initial stock on these rays, growing storage, arbitrary finite delays, and even perfect observation of all the real operands. In contrast, for parallel replacement in successive generations with budgets $E_j\ge0$, there exists a positive uniform multiplier of these budgets for which indefinite service is possible **iff** $\sum_j E_j<\infty$. The multiplier quantifier matters. A single huge early error can already destroy the experiment.

## Necessity by a moving arithmetic grid

Use the [ideal radii](Control.md) only to write $x=\log(r/R_i)$ on phase i. Matching products now send $x,y$ to $x+y+\delta$. The allowed interval at each phase lies inside $[-C,C]$ for some finite $C>0$. Give even phases sign $s=1$ and odd phases $s=-1$. Both parents have the same sign and the child has the opposite one.

Call the initial interval until the last initial operand retires epoch zero. Each next epoch ends when all operands live at its start retire. Unless some operand persists, every such epoch is finite. A new input to a product after epoch zero was created in this epoch or the immediately preceding one. This statement concerns actual retention, without a time bound. An empty stock has already failed.

In epoch zero move each candidate log to the nearest point of
$$
           W_0(\mathbb Z+s_{\rm child}/3)
$$
with $W_0=2E_0>0$. This costs at most $E_0$. Ignore earlier epochs of zero allowance, starting at the first positive one. In epoch j set
$$
 W_j=W_{j-1}\big(1+E_j/(2C)\big).
$$
For each parent x born at grid width X, use the error contribution $(W_j/X-1)x$. Sum the two contributions for this one product. Its total absolute error is at most $E_j$. This changes no stored parent. The resulting log lies on the child grid since
$$
 (\mathbb Z+s/3)+(\mathbb Z+s/3)=\mathbb Z-s/3 .
$$
This adversary uses only information available by the current step. Mismatched contacts stay mismatched. At $W_j>3C$ the entire grid misses every allowed log. No subsequent success can meet the floor. The product of the width factors diverges for any divergent sum of nonnegative allowances, by expansion. For the general retirement claim use a constant allowance in each epoch. For parallel generations the epochs are simply the generations.

For $f=1/8$ take $C=2$, since both ideal radii lie between $1/4$ and $1/2$. Even log allowance $1/256$ stays inside gain $[199/200,201/200]$. Starting with grid width $1/128$ and factor $1025/1024$, the first epoch with width above 6 is [6807](faults.py). This is a sufficient obstruction horizon measured in renewals, not a predicted lifetime or a claim of earliest failure. Rounding to an unshifted grid would leave zero forever. The two opposite phase classes make the shift work. An infinite stream of idle holds evades any lifetime interpretation in seconds.

## Sufficiency by the adjacency of the actual product pairs

The exact ratios need not survive. Suppose the sum of the per-product log error bounds along **every causal path** from preparation is at most
$$
 T\le \log(28/27)/10,\qquad
 a=e^{-2T}/2,\qquad b=e^{2T}/2 .
$$
For the parallel claim take any multiplier making the summed budget this small. For example $T=1/320$ works.

In each packet, adjacent log ratios differ from $-\log 2$ by at most twice the maximum path budget so far. Indeed the candidate pairs in index order are
$$
       (0,0),\ (0,1),\ (1,1),\ (1,2),\ (2,2).
$$
Adjacent candidates change just one parent slot. Thus the deviation of that one adjacent ratio passes through, augmented by the difference of the two new errors. This adds at most twice their common bound, with **no doubling of inherited error**. This argument applies also to potential candidates in an adaptive tree, assigning arbitrary allowed errors to untried ones. The successor takes consecutive candidates and inherits the bound.

Induct on top radii in $(a,1]$. Adjacent ratios lie in $[a,b]$ and decrease the radius strictly. Candidate zero on a match has radius greater than $\lambda_{\min}a^2e^{-T}\ge a$. Candidate two is at most $\lambda_{\max} b^2e^T=t e^{5T}\le1$. Hence the original tree finds a largest fitting top greater than a, either at zero or by descending one step from overflow. Every success exceeds $a^3$. Preparation already exceeds $1/8$. This proves sufficiency, even for different incoming histories. It also explains why a bound on the common gain alone was a different experiment.

## A finite retained reference changes the answer

Here is a constructive alternative allowing independent constant gain errors in $[199/200,201/200]$ after setup. Keep just six prepared operands permanently. For each even i retain its original top and a second expression obtained by pairing the middle at $i+1$ with the low at $i-1$. This costs three additional exact hits before retirement of the rest. Denote these by $H_i,L_i$. For each odd i produce the right references on demand by
$$
     H_i=K(H_{i+1},L_{i-1}),\qquad L_i=K(L_{i+1},L_{i-1}).
$$
These two fresh products from held operands admit independent error. Every reference fits and clears $1/8$. For either parity let A and B be the realized multipliers on the left radius when trying this right high or low, including independent error at contact. [Exact squared bounds](faults.json) give $A>1$, $B<1$, $B>A/8$. For example nominal even multipliers lie in $(2.68,2.69)$ and $(0.83,0.84)$, odd in $(1.16,1.17)$ and $(0.36,0.37)$. These intervals are descriptive. The proof uses the exact squared radii times the squared gain endpoints, twice for remade references.

Try high first. If refused try low. A matching left radius $r>1/8$ gives $Ar>1/8$ when it fits. On overflow $Br>B/A>1/8$ and fits. Both refusals mean mismatch. This implements all right commands on a moving payload. If an independently generated right operand of unknown phase must be read, try it as a left operand against the six reference pairs. Exactly one role accepts. Use its phase implication to route the requested right role, paying up to twelve trials plus reference formation. Keep the source intact. This implements the same phase function with an acquired address. It does **not** yield the literal product of two arbitrary arriving amplitudes. A nondestructive scan, repeated reference access and addressed control are essential. Six is an only an upper bound.

The construction uses no new external operand after preparation. The cost is a permanently available reference and an error model protecting stored values. The impossibility theorem instead requires every operand eventually to retire. Neither contract follows from the bare comparison table. The new [Lean lemmas](lean/Section.lean) prove the grid addition, escape, budget and high/low inequalities. Epoch existence, log coordinates, accumulated error and routing are written proofs.
