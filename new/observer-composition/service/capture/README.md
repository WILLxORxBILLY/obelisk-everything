# Seventeen scalar comparisons suffice and are necessary for grouped capture

[Product certificate](rank.py) · [Native generator](capture.py) · [Symbolic audit](independent.py) · [Ledger](ledger.json) · [Replay](verify.sh)

The ten released bits are one price. The number of readings producing them is another. Here the latter price is **exactly seventeen** under the following native linear interface.

* Take a version difference $d_i$ at each site. The instrument may form any sums of those profiles and compare each sum with any fixed profile. Each returned comparison costs one reading. The grouping and probe are fixed in advance. The subsequent combiner is linear on the readings.
* The promise is no change or one change at any site by any $a=(x,y)$ with $x\cdot y=1$. Payloads vary, so all 120 actors are possible at each site. The four low bits are $x$, the four high bits $y$. In $K=\mathbf F_2[X]/(X^6+X+1)$ use little-endian masks and the low four polynomial coefficients for $Y$.
* Deliver $(y,i y)$ exactly, or zero on idle. This contract fixes the output format and embedding. A sensor able to compare at different covectors in different sites and then **directly** report a global parity as one reading has a stronger interface. A monitor paid per local access has a different tariff.

## Reduction to multiplication

Each reading on a single change factors as $s(i)\ell(a)$ with an arbitrary support bit $s$ and a linear form $\ell$. The required answer is a sum of these bits times fixed ten-bit output vectors. The legal actors span the eight-space. To obtain a pure low axis $e_j$ take the difference of $(e_k,e_k)$ and $(e_j+e_k,e_k)$ for $k\ne j$, and interchange the halves for a high axis. The equation therefore extends linearly to a pure high input $(0,y)$, without suggesting that this is a legal actor.

The seven functions $1,i_0,\ldots,i_5$ are independent on the 63 sites. A nonzero affine function has at most 32 zeros. Apply a linear retraction from the space of site functions onto their span, fixing the target. Every term is still rank at most one. Replacing the constant coordinate with a formal bit $c$ gives a bilinear circuit for
$$
((c,i),y)\mapsto(c y,i y).
$$
Choose four terms with independent first-four output projections. Project the codomain onto the last six coordinates along the span of those four output vectors. This kills those terms and fixes every $(0,w)$. Restrict to $c=0$. The remaining terms realize multiplication $K\times Y\to K$. Conversely any rank decomposition for this product plus four direct all-site readings suffices. Thus the exact grouped cost equals four plus the binary bilinear rank of this restricted product.

## The product rank is thirteen

Write each term as $f_j(y)L_j(i)u_j$ where $f_j$ is a nonzero parity of four bits, $L_j$ a nonzero parity of six bits and $u_j\in K^*$. Each nonzero $y$ activates at least six terms since multiplication by $y$ is invertible. Each $f_j$ is active on eight of fifteen nonzero inputs, so at least twelve terms are needed.

Suppose there are twelve. Put $w_y=6+e_y$ for each active count. The excesses sum to $12\cdot8-15\cdot6=6$. Enumerate the 38,760 multisets of six excess positions. For each parity $f$ its multiplicity must be
$$
m_f=\frac18\sum_{y\ne0} w_y(2 f(y)-1).
$$
Indeed the signed sum against another parity is zero for distinct nonzero parities and eight for the same one. Exactly 35 tables have nonnegative integral multiplicities.

Every $L_j(i)$ has the form $[\lambda_j i]_0$ for a unique nonzero field element $\lambda_j$, where brackets extract the constant coefficient. This follows by nondegeneracy of multiplication followed by this nonzero functional. At every $y$ of weight six the six active output vectors form a basis, and their input forms must read its coordinates after multiplication. In particular for every two active indices,
$$
[\lambda_j u_k/y]_0=[j=k].
$$
For each pair $j,k$ tabulate the nonzero scalars satisfying these equations simultaneously over all such $y$ with both active. The diagonal test alone leaves one table. On that table some pair has disjoint sets of possible products of diagonal and off-diagonal entries. This contradicts $(\lambda_j u_j)(\lambda_k u_k)=(\lambda_j u_k)(\lambda_k u_j)$. The short [exact enumeration](rank.py) verifies all field permutations and the counts. No search heuristic enters this exclusion.

The following site and quotient parity masks, in order, attain thirteen. Each row asks the indicated quotient parity on the XOR of all site differences whose indices have odd intersection with the site mask.

~~~text
site masks    60 19 20 59 14 52 10 24 37 26 21 22  6
y masks        1  2  2  3  4  7  7 10 11 11 13 14 15
~~~

The six product coordinates are parities of the thirteen replies against masks 6283, 247, 1314, 5084, 720, 4757 in that order. The checker reconstructs the masks by elimination and tests every one of the 1,024 input pairs. Four further all-site probes return $y$. This result optimizes scalar comparisons in the declared class. It leaves arbitrary nonlinear recombination and arbitrary adaptive capture open.

## Where each bit comes from

The [native experiment](capture.py) takes two turn opportunities per site and one at an equal-valued shadow outside the bank. Compute all 63 differences before undo. Reverse every opportunity, including silent ones. For aggregation, visit the 63 nonzero vertices of a reflected Gray walk. Each edge toggling a bit contributes its suffix sum to that bit's cut, because the parity of preceding toggles is the bit on the current vertex. This gives all six coordinate cuts and the total. Fourteen further profile sums and seven probe preparations suffice. The independent site-26 consumer accepts exactly when $y\ne0$ and $w=26 y$. Its only variable inputs are the ten output reads. Re-evaluation leaves those reads untouched.

| Operation | Cost per prepared experiment |
|---|---:|
| Header | 19 original names, 171 independent comparison entries at most |
| Setup | 122 profile sums, plus the 7 fixed probe sums |
| Service window including deliberate fault opportunities | 127 turns |
| Pre/post input occurrences for comparison | 126 profile values |
| Difference / suffix / cut / further profile sums | 63 / 62 / 57 / 14 |
| Restore service slots | 127 inverse turns |
| Scalar capture / reconstruction | 17 comparisons / 21 bit XORs |
| Consumer | 1 constant, 24 bit XORs, 9 products |
| External diagnostics | 1,024 restoration bits plus 2 private-bit taps |

An ordinary one-opportunity version without the shadow removes 64 forward and 64 inverse turns. The two-opportunity harness uses 64 separate payload positions and 127 actor positions if staged literally. Snapshotting both versions separately would need 126 eight-bit slots. Direct old-operand retention needs 63 such extra slots while the new values remain live. The SSA evaluator retains old bindings. This supplies the two versions conditionally, with no implemented physical isolation. For a conservative separate-slot implementation keep 19 named inputs, all 191 staged positions, every one of the 325 profile sums and 254 turn outputs, plus 72 scalar positions including the consumer. This prices 789 eight-bit profile positions and 72 scalar positions before diagnostic reads. Keeping scalar and profile operators distinct matters. A logical XOR and an arithmetic read are native expressions, and their physical lowering, progress, version delivery, isolation and post-use disposal are additional obligations. Only the service payloads are restored by this harness. Reversible scratch reclamation would require another circuit. The ten returned bits still need transport or storage.

The evaluator limits independent declared ports. The 63 positions here are distinct generated operands, backed by a small set of declared parameters and repeated bindings. Treating them as separate installed live sites is an additional implementation contract. The private tap reads $B(2,t_{26})$ separately. The ten-bit consumer gets no such input.

## Adversarial checks

The fixed instruction body across ten models gives 417 on $(26,17,1)$, the same 417 on actor 19, a changed private bit at payload 33, and even the excluded actor 16. A silent act and a double effective act both return zero. Site 27 gives 433 and is refused. Two changes $(1,17,1),(54,34,2)$ give 739, which is accepted as site 26 with $y=3$. Acting at the shadow alone returns zero. Changing one capture wire to that shadow produces 417 without service at site 26. These are tests of the necessary hypotheses. Passing this consumer does not establish them.

With the pinned evaluator in `B` run `bash verify.sh`. Use `python3 -B capture.py hit /path/to/Hit.obl` to export the full program. The replay checks eleven native cases, nineteen individually reversed judgments, the 504 basis columns of the emitted linear network and all 7,560 promised nonzero inputs. The rank argument is a written proof with a finite numerical certificate.
