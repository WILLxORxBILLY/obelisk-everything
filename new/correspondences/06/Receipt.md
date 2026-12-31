# Provenance with dependent residents

[Origin 49](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1b55ff4aff1cacda7c334b8e086d3852c6af5b1e/new/relational-origin/REPORT-49.md) uses the delivered intermediate itself for the receipt and product. Its counting proof assumes independent columns. Here we need the overcomplete case because a test restricted to an already orthonormal installed frame would largely assume the answer.

## One interface for a valid or invalid population

Let W be an r by m binary matrix of actual profile columns with $WW^t=I$. There are $s=m-r$ spare slots. A selector x requests the activation word $a=W^tx$. Each active first role has one opportunity. A zero contact, absent return or omission contributes nothing. An effective contact to instance j delivers its entire $w_j$, once from that lane. Let b be the parity word of delivered **roles**, counting an admitted copy under its role. Retain the same arrival for both tests and for multiplication. The available signals are

$$S=Wb,\qquad P_y=W\operatorname{diag}(b)W^t y.$$

The correct values are x and $M_xy$. There are no other writers into the blank receiving space and no way to separate the two streams after routing. Receipt captures must be authoritative before any answer is used. The fixed population and query budget refer to actual slots, not an interchangeable list with the same aggregate.

### Theorem C. The exact extra linear receipt

Take the rows of T to be a basis of $\ker W$. The row span of W is nondegenerate since $WW^t=I$. Its orthogonal complement is nondegenerate, so $TT^t$ is invertible. Conversely, the **aggregate commissioning tests**
$$WW^t=I,\quad TW^t=0,\quad TT^t\text{ invertible}$$
with s tag rows establish the required relation without returning W to the compiler. In fact they make the stack $[W;T]$ invertible. The actual returning instance contributes its column of T to the tag parity when effective. Verify
$$S=x,\qquad Tb=0.$$
The intended a satisfies both by construction. Injectivity forces b=a, hence $P_y=M_xy$ for all y. This works separately on each call, even for time-varying choices of destination. The test rejects missing contributions that aggregate parity alone cannot distinguish.

For s extra checks the tag dimension is minimal for recovering the **activation parity word** when arbitrary b can be received given a and x. Indeed $b\mapsto Wb$ has fibres of size $2^s$, and for a fixed linear tag fewer than s rows leave a nonzero common kernel. With odd columns the latter lower bound already holds under pure omissions on the unit selector. Every lane is active, and omission of the support of a common kernel vector leaves both records unchanged. This lower bound concerns separate linear parity receipts, not arbitrary local alarms that can compare the entire requested and received word internally.

For the numerical product alone, define
$$\mathcal L(d)=W\operatorname{diag}(d)W^t,\qquad
k=\operatorname{rank}(\mathcal L|_{\ker W}).$$
With arbitrary b and a tag fixed independently of y, **k** extra linear bits are necessary and sufficient to force the right product simultaneously for every y. The hidden kernel of the tag on $\ker W$ must be contained in $\ker\mathcal L$. Rank-nullity proves necessity. For sufficiency take k coordinates spanning the dual of the image and apply them to $\mathcal L$ after orthogonal projection onto $\ker W$. Their composition kills every intended a. This is a design theorem given W at commissioning. There may be genuine omissions with numerical agreement when k is smaller than s.

### When does this imply active physical identity?

With at most one effective return per active lane, b=a implies at least one arrival at every requested role. The number of opportunities equals the number of such roles. Hence each contributes exactly once to a permutation of the active support. Now Origin 49's cycle criterion applies **even though W is dependent**. Assuming all diagonal contacts and independently composable lane choices, a permitted equal-profile alternative instance of the same active role or a directed cycle of alternative active destinations is necessary and sufficient for some passing but physically wrong assignment. A moved permutation decomposes into cycles. Conversely taking a cycle or a bad loop preserves b and both outputs. If all entries in a copied apparatus, including every monitor, are movable, the observations still cannot identify the original. Silent roles, replay of old outputs, honest commissioning, unchanged attachments and eventual completion require their own evidence.

This is compatible with [Observer 40](https://github.com/WILLxORxBILLY/obelisk-everything/blob/225f074c895d445101ffad6134aeb665300441fb/new/observer-composition/REPORT-40.md). A pre-/during-write tap at the **original** root can expose a diverted write. Moving the readout with the written copy removes that capability. [Blueprint 17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/14366471ab6d7552a49cd1b2a44900f2bc51955e/new/blueprint-resident/REPORT-17.md) and [Integration 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9a4b9750cac8d6da41fdef89b65ab89735e6e862/new/integration/report-18/01-binding.md) calibrate a fixed through-signal class. Their profile results do not authorize changing the circuit after a pilot. [Reuse Return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity/Return.md) similarly distinguishes compensated routing, possible in a more general XOR router, from an actual one-destination lane.

## What ran

[Independent fixture checker](inspect_rack.py) · [Native generator and adapter](rack.py) · [Specimen](Channel.obl) · [Receipts](native.txt)

The two rank-six data banks use the original alternating rows 36,20,11,4,2,1 and a contact plane with $B(e,f)=1$. In a fresh isolated passage use
$$A_i=(w_i,0,e),\quad D_j=(0,w_j,f),\quad z_0=(B^{-1}x,0,0).$$
Apply $z_1=T_{A_i}z_0$ and $z_2=T_{D_j}z_1$ with native F18, or omit the second turn for a bypass. The second data bank is $a_iw_j$ upon delivery. Comparison with e gives its delivery flag, since only the return adds f. Apply $T_{z_2}$ to $(0,B^{-1}y,0)$ and XOR the unchanged target away. The second-bank change is $a_i(w_j^ty)w_j$. Read the sum against $B^{-1}z$ in that bank. This is a scalar bit. Aggregate the arrival flags by tags on the actual destination, and the second-bank data from the **same** $z_2$. The fixture has complete permitted contacts to demonstrate the swap obstruction. It does not assert that every route is honest.

The fixture designer can compute T from W. The first-endpoint commissioning program separately measures the full stack Gram matrix using comparison, change and other. In this experiment the checker inspects source and reconstructs the port model to enforce the syntax, count, dual charts and single signal use, pinning the header and tags across calls. This is privileged audit access. It does not feed the hidden columns to the scalar receiver. The receiving algorithm in certify.py is independent of this simulator. A device with only an untrusted terminal bit and no structural witness cannot establish the size promise from this code. The native interpreter computes values on a declared model. Program inspection and hashes alone do not authenticate a physical installation.

| Positive six-axis fixture | Slots | Native scalar calls including algebraic calibration | Result |
|---|---:|---:|---|
| Frame 0 | 6 | 76 | Recovered |
| Frame 75 | 6 | 66 | Recovered |
| Candidate 656 | 8 | 69 | Rejected on a mixed product |
| Candidate 800 | 8 | 68 | Rejected on a mixed product |
| Frame 75 with two additional identical columns | 8 | 102 | Same frame recovered |

The first four lists are the actual [Origin 47 fixtures](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa555f63/new/relational-origin/REPORT-47.md). The last is a separate cancellation control. For 656, suppressing slots in mask 15 at the unit leaves $S=63$ while changing six entries of the unit map. The two-bit tag is 2, detecting the omission. Swapping two active deliveries leaves **all** thirty-six unit entries and both receipts equal. This is an executed counterexample, not an authentication claim.

**Accounting.** The stated native scalar counts exclude a commissioning transcript of $m^2$ bits, fixture setup, compilation and the tags. Each successful ordinary call uses $3m$ data turns, m target cancellations, two sums of m profiles, m contact comparisons, r data comparisons, one terminal product comparison and tag parity arithmetic. The adapter receives r+s check bits alongside the scalar. A trusted local checker could release just a pass flag and the scalar, but must still perform the internal comparisons. The actual adapter therefore transports $O(r^3)$ bits over an expected quadratic number of calls for fixed s. The profile tables returned internally by the interpreter cost more. No quadratic total hardware, time or protected-memory bound is claimed.
