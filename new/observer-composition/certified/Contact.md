# Can an active reading certify a redundant delivery?

[Origin 49](peer/REPORT-49.md) · [Charge-preserving native experiment](receiver/contact.py) · [All counts](receiver/contacts.json) · [Lean](Receiver.lean)

## 1. A second moment is missing

Origin 49 derives $r_i=b_i H_{id}w_{j(d)}$ from an actual two-bank contact. Its **same** intermediate drives $p_i=(r_i^t y) r_i$ by a turn. Here the columns $w_i$ can be dependent. Retain the source and recipient isolation, one opportunity per role, real output cut, honest local pairing, no alternate writable entry, and permitted contact graph of that theorem. The nominal population has $WW^t=I$. Fix $b=W^t x$. Let $h_j$ be the parity of delivered contributions bearing destination label $j$, including shadows grouped by the role they imitate. With $\delta=h+b$ and $J$ the linear map whose columns are the upper triangles of $w_i w_i^t$,
$$
s+x=W\delta,\qquad p+M_xy=(J\delta)y.
$$
In the second formula unpack the symmetric matrix. In particular $\mathrm{diag}(J\delta)=W\delta$. These equations follow by adding the actual contributions and hold even for correlated choices. They expose the role of independence in the peer proof.

**Exact theorem.** Assume the extra fixed linear readings are of the delivered parities with a known or independently measured reference $Tb$. They must be attached to those very deliveries. Let $\Delta_x$ be the actual set of feasible differences. The checks $s=x,\ Th=Tb$ force a correct product for every subsequent operand iff
$$
\Delta_x\cap\ker W\cap\ker T\ \subseteq\ \ker J.
$$
For only one predetermined $y$ replace $J$ by $\delta\mapsto(J\delta)y$. For delivered parity itself replace the right side by zero. This follows in both directions by the displayed identities. A matrix mismatch has a witnessing basis input. When all columns are odd and arbitrary independent omission is allowed, $x=c$ activates all roles and every difference is attainable. The **exact extra bit prices** for fixed linear readings after the aggregate, uniformly over selectors, are then
$$
\boxed{\mathrm{rank}J-r\quad\text{for all operands},\qquad N-r\quad\text{for delivered parity}.}
$$
Indeed the rank of $J$ on $\ker W$ is $\mathrm{rank}J-r$ since the diagonal recovers $W$. A kernel inclusion gives the rank lower bound there. Extend the rows of $W$ to a row basis of $J$ or of the entire space to attain the prices. These are supplementary syndrome widths with equal baseline knowledge. They exclude implementing the taps and acquiring the reference. For a **linear** feasible difference space $D$ the corresponding prices are the ranks of the demanded maps on $D\cap\ker W$. No such dimension formula is assumed for arbitrary nonlinear alternatives. For the complement lists in [the census](receiver/contacts.json), ranks are computed directly. If an even column occurs the all-active argument may fail and the unrestricted ranks are design bounds only.

A constant check bit after full internal comparison has a different tariff. An externally asserted flag with no contact can be identical on every history. When $W$ has repeated columns, even complete $J$ need not determine delivered parity. For instance adjoining two identical odd columns to a frame leaves the product unchanged. Dropping both copies has no moment effect.

## 2. How to verify extra rows, and what they cannot certify

For full parity let $k=N-r$. If an installed binary contact panel $T$ has $k$ rows, the following are equivalent:
$$
TW^t=0,\quad TT^t\text{ invertible}
\qquad\Longleftrightarrow\qquad
\text{the rows of }T\text{ form a basis of }\ker W.
$$
The kernel is nondegenerate by $WW^t=I$. These tests are independent of associativity. Given independent access to **the source incidence** and the installed tap rows, check $kr$ binary aggregate entries and $k(k+1)/2$ symmetric entries. These are measurement counts under a declared Gram access interface, with separate routing and computation. If an explicitly verified board supplies the rows, compute the checks there. If neither is available, receiving zero on purportedly clean examples alone cannot certify an installed panel. For admissible panels $Tb=0$ for every $x$, so no source labels or selector-dependent reference need be released. A generic installation can learn the rows by elimination from a charged, individually measured incidence table. That stronger access may itself reveal the geometry. One cannot use it for free in the scalar lower bound.

Once $\delta=0$, every requested active destination has at least one contributor. Only that many lanes can contribute. Thus every such lane and destination occurs exactly once. The remaining alternatives are matchings, as in [Origin 49 §2](peer/REPORT-49.md). With independent choices, absence of an admissible bad self-copy and a directed cycle on the active set is necessary and sufficient for actual identity **at the specified roles**, assuming honest service is possible. A permutation cycle or imperceptible shadow preserves even the complete delivered parity. With correlations exclude precisely the allowed nonhonest perfect matchings. A useful criterion with incomplete receipts is to exclude every nonhonest feasible history in the null fibre, including nonmatchings. Omitted inactive service, unissued future work and relocation of the apparatus with all taps remain outside the guarantee. A separate proof of attachment or a narrower quotient of demands is essential.

## 3. Native witness

Take the actual positive list 656 in slot order $(1,2,8,11,31,47,52,59)$. Here $\ker W=\{0,15,183,184\}$, $\mathrm{rank}J=8$. The two tap rows 15,183 have alternating nonsingular Gram and zero source moments. Their low-bit mask convention counts slot zero as bit one. At $x=63,y=1$:

| Omitted returns | Ordinary sum correct | Receiving product | Two extra bits |
|---:|:---:|---:|:---:|
| [0](receiver/Lift0.obl) | yes | 1 | 00 |
| [15](receiver/Lift15.obl) | yes | 11 | 01 |
| [183](receiver/Lift183.obl) | yes | 11 | 10 |
| [184](receiver/Lift184.obl) | yes | 1 | 11 |
| [1](receiver/Lift1.obl) | no | 0 | 11 |

The 184 loss changes the operator on $y=4$, even though this operand hides it. All other nonzero differences already change the sum. Thus the same aggregate can hide both a false answer and a correct answer obtained by an incomplete service. One extra fixed linear bit cannot certify the full map. This is a failure of the **extension to dependent lists**. The original independent-basis theorem survives.

The literal model uses two six-dimensional banks and eight private hyperbolic pairs. The 28 positive input axes are the two sets of standard axes and the lifts $(w_i,0,e_i),(0,w_i,f_i)$. The contact vectors alone have zero quadratic charge. A common launch $(B^{-1}63,0,0)$ receives each source and its possibly omitted return. The actual resulting lane acts on $(0,B^{-1}1,0)$ and contributes to the observed sum. Compare the sum residual to six data axes and two mixtures of the first lifted actors. Their first legs cancel by $WT^t=0$. They read exactly the second contact parities. There is no supplied success bit. Each turn actor in this experiment is checked positive. Restoring the 53 slots costs half of the 174 instructions and 48 turns in the intact run. There are 378 independent header entries, eight payment readings, 6,356 diagnostic readings, 76 attained values, 24 actor values, a nil initialization and a terminal judgment. The source and opposite judgments run through the repository interpreter. The harness records the exposed intermediate before restoration. An independent later observer with only the restored state cannot inspect this record.

This experiment certifies delivery in its declared contact model, including delivery of a **nonframe**. It deliberately separates successful service from valid reuse. The positive compiler has a separate direct shared-slot interface. Neither experiment licenses silently transferring physical credentials from the other.
