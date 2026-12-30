# The price of a reversible installation

[Report 24](README.md) · [Literal masks](install.json) · [Direct check](install.py) · [Expression compiler](transfer.py) · [Local .obl](native/Native.md)

## 1. What must be supplied

Use [Report 23's one-pair circuit](../cycle/native/Native.md). On each fixed address there are $N=2^k$ raw inputs, $M=N/2$, $r=M+k$ for $k\ge3$. Let $s$ be the chosen trace and $J_i=(1+E)^i s$ the successive binary differences, with $E$ the forward shift. At phase $u$ the $k$ raw bits are the chronological signs. Their first bit $s_u$ is the total leaf parity. At nine the next eight are the six low leaves and leaves 10 and 11. The public hub is always present. At every boundary the three address parities recover leaves 6 to 8, and total parity recovers leaf 9.

For the 527-turn block the exact private target is
$$
 P(u)=t+g(u)h+\sum_{i=k}^{r-3} J_i(u)e_i',\qquad
 g=s+J_{r-2},\qquad B(t,h)=1 .
$$
All other private comparisons here vanish. Private leaf listeners may be used within a program. The private directions are orthogonal to the raw inputs. The alternating bit $J_{r-2}$ changes every step, with initial value fixed by the witness. The public and private profiles jointly span $r$ dimensions. The private projections alone span $M$ dimensions and have affine dimension $M-1$. Indeed the $J_i$ form a basis, $J_{r-1}=1$, and the low shift bits and low differences are related by an invertible triangular map.

From the raw input, determination is immediate because the window identifies its unique phase. This observation implements no update. Any fixed word of [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) on one live profile with a common private start is linear on the full input and affine on the raw cube. Thus its outputs have rank at most $k+1$. A fixed total production on the same live path cannot rescue it. If any miss occurs the path goes to zero and stays there, whereas all required outputs contain the hub. On universal success every production agrees with a turn. The four actual raw words in [the native test](native/Native.md) already refute affine preparation at nine.

## 2. Exact cost of enabled fixed actors

Count slots in one ordered list of **fixed** F4 actors, each either held or applied by an external enable. Enable formation is costed separately. The cost of a slot does not depend on how many inputs actually fire it.

**From blank private coordinates the minimum list length is $M+1$.** Every displacement lies in the span of the actors and the displacements span the $M$ private directions. At length $M$ all actors would have to lie in this private span. Every first attempted move would then be silent against the public input. With $t$ already installed the lower bound becomes $M-1$, the variable displacement span. Even allowing uncharged fixed linear operations between the enabled slots, at least $M-1$ enabled slots are necessary. Each operation with one fixed direction adds at most one column to the bank of all state readings, starting from dimension $k+1$ and ending at $r$. See [Prepare.slot_cost](lean/Prepare.lean).

For equality first turn by any public leaf $b$ and then by $b+t$. Both hit because the public hub is present. This deposits $t$ and restores the entire raw word. Next use one slot $h+e_i'$ for each private bit $J_i$ and finally one $h$ slot enabled by $g+\sum J_i$. All these actors commute and every enabled one hits because $t$ is present. The enables depend only on the restored public input and survive the update. Thus reversing their order and then the two prelude turns unloads the state. This costs $M-1$ enabled slots plus two fixed turns, attaining both lower bounds. It requires no date or fresh draw. It gives no permission to compute the enables for free.

## 3. Exact price of a raw comparison panel

A different controller asks adaptive affine yes/no questions of the raw word, then deploys one fixed F18 word at each leaf. Fixed turns between tests are allowed since on each path every such test still pulls back to an affine condition. Charge maximum questions and maximum turns separately, starting blank. The precise frontier for the one-pair target is
$$
 \begin{array}{c|ccc}
 \text{question budget}&0,\ldots,k-2&k-1&k\text{ or more}\\ \hline
 \text{minimum worst-case turns}&\text{impossible}&4&2 .
 \end{array}
$$

The high rows $J_k,\ldots,J_{r-1}$ are independent and have period dividing $M$, so they span all functions of $u\bmod M$. In particular every opposite pair has an indicator read linearly from the prepared state. The differences of opposite raw words span the $k$-cube because the half-difference trace has shift rank $k$. The first informative affine question therefore cuts some pair. On the final cell containing one of its endpoints that pair indicator has weight one. A nonconstant affine function on a binary flat of dimension $a$ has weight $2^{a-1}$. So this cell has dimension at most one. At least $k-1$ questions were necessary. The argument survives any choice of the original comparison-preserving implementation with these future sign answers.

For sufficiency, two inputs can share a single fixed loading word exactly when their private targets are mutually silent. Necessity follows by preservation of the full pairing, since both initial profiles are orthogonal to the private space. Here it means the same $g$. This bit has even weight because both constituent bits are balanced. On a flat of dimension at least two with an even number of ones, choose a nonconstant linear question annihilating the sum of the positive points in affine coordinates. A nonzero such functional exists, and both answer cells contain even numbers of ones. Recurse to dimension one. Every resulting binary line has constant $g$.

To deploy a shared word on a line, choose a public listener sum $z$ reading 1 on one endpoint and 0 on the other. A public leaf against the hub supplies the constant if needed. For the requested private target $p$ apply $T_z$ then $T_{z+p}$. The effect is addition of $B(z,x)p$ since $B(z,p)=B(p,x)=0$. Repeat with the complementary probe and the other target. Mutual silence makes the second operation valid even after the first, and reversal unloads both. Equal targets take only one double turn. At nine a single nonadaptive panel already works. The eight low-bit-first masks are $1,6,8,16,34,66,128,256$. Their common kernel is the line through 102. The only other nonzero possible kernel vectors are 170 and 204. The [check](install.log) tests all 511 candidates.

For optimality, no leaf at depth at most $k-1$ can be a singleton. Some leaf needs two distinct private targets. To see this, the $M$ columns of the high rows form a basis. Within each residue with different opposite signs the private bit $g$ gives two labels. The other residues give one each. Omitting $J_{r-2}$ from the high rows can merge labels across at most one pair of residues since distinct two-column sums cannot agree. This saves at most two labels.

For $k\ge5$ there are at least four split residues. The opposite difference has period the least power of two $p\ge k$, and has even positive weight in that period if $k<p$ by binary difference nilpotence. For $k=5,6,7$ already $M/p\ge2$. For $k\ge8$ there are at least four copies. At four the only borderline case has two split residues of the same parity by period four. They cannot be the two merged residues because equal parity gives equal omitted alternating bit. At three the two cycles starting with three zeros, `00010111` and `00011101`, both give five private labels by direct substitution. Hence more than $M$ labels are required in this one-pair realization.

Take two distinct private targets on the same leaf. They are independent since each contains $t$. The span of the leaf actors contains both displacements, which are silent against both initial states. The span must also sense both independent inputs. Otherwise a nonzero sum of them would be orthogonal to every actor, hence fixed, contradicting independence of its displacements. The dimension is therefore at least $2+2=4$. With $k$ tests a known target takes two turns. One cannot suffice since every nonzero desired displacement is silent against its starting input. This counts the turns actually scheduled on a path, including silent tests in its word.

## 4. Direct realization in profile expressions

There is a separate path through the existing `other` and `turn` constructors. Permit an input expression to occupy multiple argument positions, including an actor position, as in [Selector.obl](native/Selector.obl). For probes $a,c$ and target $d$ write
$$
 U=a+T_x(a)=B(a,x)x,\qquad
 Y=x+T_U(c)+T_{U+d}(c).
$$
If $B(c,d)=0$, the two final turns have equal comparison and
$$
 Y=x+B(a,x)B(c,x)d .
$$
This formula works **even if $B(d,x)=1$**. It reverses the roles in the last two turns of the silent version in [Appendix F](native/Native.md). If $B(a,d)=0$ as well, repeating the expression undoes it on every profile. For a one-bit addition just take $U=x$. [Occupied.obl](native/Occupied.obl) verifies the version with an occupied listener and refutes the silent formula on that domain. Reuse of expression values is an access hypothesis. The evaluated transformation is a bijection. The individual evaluation nodes need not preserve all their arguments on a single live path.

Here is the reversible compilation on the actual one-pair space. Pack the 254 private leaves and $h$ into 255 directions. Keep $t$ absent for now. The literal 258-gate circuit has three auxiliary products $y$, all directly on raw readings, then 255 further products $z$. Its required payload is
$$
 K=Cz+L(1,x,y).
$$
The matrix $C$ is invertible. In fact the 255 payload coordinates are independent modulo raw columns, and the three auxiliary products have independent opposite differences modulo the raw ones. Their spans intersect only on old readings after those readings have been included. Equivalently, [the compiler](transfer.py) checks the inverse.

1. Use the existing listeners of the first three private leaves as temporary targets for $y$. Their coefficients can be probed with the corresponding leaves.
2. For each next product write along its column of $C$. Row $j$ of $C^{-1}$ recovers the previously written $z_j$. Such probes ignore the three listener coefficients, even when their own leaf positions are being filled. The current direction leaves both controls unchanged.
3. Add $L$ column by column using the one-bit version. Reverse the three temporary writes using the unchanged raw bits. Add $t$ controlled by the public hub. The same control leaves the flat summand inert.

The [supplied lists](transfer.json) are triples of target, left probe and right probe. Zero left probe denotes one-bit addition. The literal list uses 258 forward products, nine linear transfers including $t$, and three product undos. Its reverse unloads every word. The second assignment in [Design](Design.md) needs 255 forward products, two linear transfers and no temporary coordinates. The [checker](transfer.log) tests forward and reverse, actor orthogonality, address covariance and the zero active component.

This construction uses no extra comparison pair beyond the original enlarged execution space. In a simultaneous bank that must expose all gate values linearly before discarding any, three extra columns are necessary and sufficient on the original chart. This follows because dependent gates can be removed, so a smaller full span would yield a circuit with fewer than 258 products. A register allowed to forget intermediate values earlier is a different space problem. The count 258 prices distinct forward Boolean products. The three operations for cleanup are explicit when counting calls.
