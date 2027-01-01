# 23.4 · Exactly what does a free decoder buy?

[Archived definition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f7c6fc1923667eb9f6220ed490b0656221150e32/4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean) · [Source check](panel.py) · [Joint.obl](Joint.obl) · [Replay](panel.log)

Use `PanelCost.exactRead` and `J` at width $w\ge1$. One shared encoder emits w bits, constants and XOR free, paying one per binary product. **Any Boolean decoder** of these w bits is allowed by the definition. In particular $J_1$ is ordinary multiplicative complexity in this basis. The following prices hold for the named binary inputs. A promised proper subset, additional side information or different primitives require a new analysis.

## A. The next gain at fixed known record

On a full next block with b variable lanes let the known W have codimension r. Then
$$ J_w([x\notin W])=\max(0,r-w). $$
Indeed choose r independent quotient coordinates by linear elimination. Their OR is the answer. Merge by two-input OR gates to at most w outputs, using $a\lor b=a+b+ab$, and let the receiver combine the remaining outputs. On r independent inputs the answer has multilinear degree r. One can restrict to a linear section of the quotient to see necessity.

For clarity, a product of at most w output bits of an s-product circuit has degree at most $w+s$. Expand their affine expressions in input and gate variables. Substitute gates in reverse order, using idempotence before each substitution, so replacing one gate by a product of affine expressions can raise degree by at most one. An arbitrary decoder is an XOR of such products. Hence $s\ge r-w$. With an executable decoder charged in the same basis, total cost is $\max(0,r-1)$, attained by the same OR tree. A known W is essential. This is not the cost of computing W and retaining it for later requests.

## B. A signed joint parity with changing comparison columns

Use t variable blocks from [the two-word service](STREAM.md). Query a designated variable lane XOR the fixed last lane on the output of the joint parity receiver. In each block use the actual eight column slots and their co-occurring signed payload bits $q_{j,k}$ as in [23.3](PAIRS.md). For this test the acquisition interface offers independent signed payloads even at zero columns. Thus varying addresses never changes which bits are supplied. Horizontal alignment and those independent occurrences are declared requirements. The all-ones terms cancel in the lane difference. By the actual columns the question is exactly

$$ f=\sum_{j=1}^t x_j y_j,\qquad y_j=q_{j,1}+q_{j,3}. $$

Here $x_j$ is that lane's first A comparison. No raw joint product or precomputed answer is present. The two families of complete words give both x values. Both signs occur on the 44-word payload service. Their Cartesian product attains every pair of bit vectors. Already exposed x and q are the encoder inputs. Any additional independent raw bits can be fixed for the lower bound. Dropping these access assumptions can change the answer dramatically. If both payloads must be the same sign, y vanishes. If the entire address tape is public and fixed before formation, the requested function of the signs is affine and uses no paid product.

For $t\ge1$ the exact unrestricted shared-encoder bill is

$$
J_w(f)=
\begin{cases}
t-\lfloor(w-1)/2\rfloor,&1\le w<2t,\\
0,&w\ge 2t .
\end{cases}
$$

*Attainment.* Compute k of the pair products and emit their XOR plus the $2(t-k)$ other raw coordinates when $k>0$, padding the width if needed. When k is zero just show all pairs. The executable residual decoder takes $t-k$ products. Thus the optimal total remains t. A tape machine can emit these indices by one scan with $O(\log(t+1))$ counter bits and $O(t\log(t+1))$ output work. Runtime parity accumulation takes $O(t)$ bit operations given paired readings. Acquiring each sign from the four disclosed taps costs another two products by [23.1](SOURCES.md), if that is the chosen interface. Those are separate formation costs and are not additive lower bounds for a fused circuit.

*Necessity.* Flatten each paid operand as a raw linear form plus constants and earlier gate results. Each output similarly has a raw form. If the $2s+w$ raw forms miss a direction, translation along that direction fixes all gates and outputs, impossible because the polar form of f is nonsingular. Hence $2s+w\ge2t$. This already gives the odd-width bound.

Suppose equality with $0<w<2t$. The operand forms and output forms are now independent coordinates u and v of dimensions $2s$ and w. The output is $v+P(u)$ after absorbing constants. Thus $f(u,v)=g(v+P(u))$ for a decoder g. Translating g, assume $P(0)=0$. Then $g(v)=f(0,v)$ is quadratic or lower. The mixed difference in u and a v-direction h gives
$$ B_f((u,0),(0,h))=B_g(P(u),h). $$
The left side is linear in u. On the right a linear combination of the paid gates plus a constant cannot be nonconstant affine. The last gate used in any nonempty combination contributes its own raw pair monomial uniquely, since the operands were independent coordinates. Consequently the mixed polar block vanishes. Nonsingularity then forces the v-block $B_g$ nonsingular, so $P(u)=0$ for every u. This erases the nonempty u-block, a contradiction. The even-width endpoint needs one additional gate. At $w=2t$ raw copying is possible and the strict argument no longer applies.

This extends the raw-operand method in [22.3](../controller22/FLAGS.md) to free Boolean decoding. The [three-block fixture](panel.json) tests all 64 inputs using actual first comparisons and realizable signs. It verifies each proposed panel, omission and reversal in the native language. The proof for all sizes is the preceding argument. The full incidence is priced explicitly. A parity-only view of independently existing but inaccessible histories cannot execute this decoder.
