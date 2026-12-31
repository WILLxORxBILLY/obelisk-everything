# The same radical on the responding processor

[Opening result](README.md) · [Native experiment generator](processor.py) · [Role controls](source/Incidence.obl) · [Execution ledger](evidence/replay.txt)

## 1 · Three different eights

[Blueprint 12, ae659876](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/REPORT-12.md) uses a six-dimensional register with adjacent paired bits, plus chart $Q_6$, 63 nonzero labels, and a two-direction reader extension. Its straight-line implementation visits every tag and makes one effective contact. A private reply is distinct from the profile that served the request. A reusable setting of the moving reader is a separate obligation in [Observer 35](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/REPORT-35.md).

One exceptional description of the unlifted register uses eight **letters**. Take the even subsets of eight letters modulo complementation, with dot product and charge $|x|/2\bmod 2$. Both descend. The radical on the even subspace is the all-ones line, so the quotient has dimension six. There are 28 odd classes, represented by the pairs, and 35 nonzero even classes represented by complementary four-sets. The form is plus by the count. The turn by a pair transposes its letters, since it adds that pair exactly at odd intersection. [independent.py](independent.py) checks all 1,792 actions. This realizes the permutation action without identifying the eight letters with eight sites. An individual singleton is not even a vector in the even subspace. Rank alone prohibits a pairing-preserving embedding of the nonsingular Ellis basis into six dimensions.

The two reader directions yield an eight-dimensional *value space*. The eight independent Ellis sites are a possible selected basis of that space under the map below. They are not automatically the processor's physical factors. No equality of their counts establishes either the map or its physical interpretation.

## 2 · Exact lift and calibration

In the physical extension write a value as $v+se+tf$, with integer display $v+64s+128t$, $B'(e,f)=1$ and the pair orthogonal to the old register. Blueprint supplies literal tags
$$\tau(v)=v+(1+Q_6(v))e,\quad v\ne0,$$
and the reader $f$. Its dictionary gives $B'(f,\tau(v))=1+Q_6(v)$. [Origin 31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffa3b9a38fa5d598260f796d55aa6c2e9a504b66/new/relational-origin/REPORT-31.md) explains the positive lift and the two independent writable roles. For this comparison take
$$q'(v+se+tf)=Q_6(v)+s+st.$$
The polar is $B'$. The following table defines a linear map $J$ by images of basis vectors.

| Ellis basis mask | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Blueprint lift | 79 | 65 | 68 | 180 | 49 | 3 | 28 | 69 |

Multiplying the eight columns with the lifted pairing gives exactly the cube table. Each column has charge one. Thus $J$ is injective by nonsingularity and preserves both the seed chart and every turn. [processor.py](processor.py) independently verifies the bijection, all 256 charges and all 65,536 ordered comparisons and turn results. The 120 odd profiles in the lift include the 63 literal tags, $e$ and 56 other values. Some require composite preparation. A generated profile is not a new named port.

The five pins map in order to tags at addresses **3, 1, 15, 4, 28**. The sum of the first, middle and last is 80 in lift notation, precisely $\tau(16)$. Its base projection is 16. Keeping the full lift matters. The reader $f$ pulls back to 30. On the original bank write $Q_r(x)=q(x)+B(r,x)$ for $r=30$. Since $q(r)=0$ this remains a plus chart. On tags it gives $Q_6(v)$, and on all of $S$ it gives $1+B'(f,Jx)$. On untagged inputs of arbitrary charge use the full formula. This correspondence was chosen and verified, not inferred as the only possible calibration.

## 3 · Executed path

The [unmodified service](source/blueprint/echo.py) and its [issuance code](source/blueprint/access.py) are used directly. The test supplies the standard calibrated tree and the six-bit address of the radical, then calls `setup` and `service` twice with different private bits at that address. This is a direct address experiment. It does not assume a live instruction that binds an arbitrary line to a computed name, a spontaneous issuer, or the earlier packet-opening task.

1. Each run uses the upstream acquired keys, one-hot network, six-turn response including restoration, private bus query and reversal of the address network. The upstream prefix contains 6,997 turns and 2,965 occurrences of `other` including installation. Its 63 recipient slots and the supplied rails are resources.
2. For each of the 63 positions, let $g_i$ be the incoming pulse and $b_i$ its live response from the restored tag. The expression $\sum_i(g_i+b_i)$ is zero off the selected position and returns the selected tag in sum, because $b_i=T_{\tau(i)}g_i$. The extension taps those intermediate expressions, retaining the operands for this purpose. No host selection of a winning slot is used to form the returned actor. The checks identify it with the independently constructed path sum. The extra taps and output bank are not costed as part of the old prefix.
3. Apply that actual returned profile to all 256 lifted inputs. Act again to restore. Update a separate reader, verify its return, and run the fixed versus transported role experiment. Across the two runs the address, actor, live movements and restored profiles agree, and the private output flips. For each of the seven interval actors, replay the fixed and diagonal differences on all 256 inputs. Each file has 15,249 checked bits and two explicit signed judgments. [Run 0](native/Processor0.obl.xz) and [run 1](native/Processor1.obl.xz) are compressed native source, reproducible directly or with `xz -dc`.
4. The external triples produce fixed-reader hit counts $(1,3,1,1,3,1,1)$ and $(1,3,0,2,2,2,2)$ respectively. That comparison selects columns on the verification side. The [smaller native trials](native/Cube.obl) perform the symmetric reductions on actual supplied triples with only path readers. Both separate stages explicitly charge the elementary binding. With no such binding, the raw operator on the whole bank is identical.

The visit to every tag illustrates the difference between who changes and what wires are needed to determine who changes. The processor establishes lawful execution of the algebraic tests. It does not furnish a spatial propagation bound.

## 4 · An exchanging cycle removes a gauge, with no geometry selection

Use the hypothesis of [entropy Report 28, Appendix E](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/Peers.md). The same original names carry the same positive masses across settings. Grouping and the area measurement are separately supplied. On the Ellis bank take
$$(x,y,w)=(97,113,16),\qquad J(x,y,w)=(80,97,49).$$
They are Blueprint tags at addresses $(16,33,49)$. Here $w=x+y$ and all three pairs hit. Their $Q_r$ roles are $(0,0,1)$. Initially the available opposite pairs are $xw,yw$. The radical turn $T_x$ fixes $x$ and interchanges $y,w$. With the reader fixed the roles on original names become $(0,1,0)$, exposing $xy$. With the reader moved simultaneously they remain $(0,0,1)$. These are actual checks against the tag responses. For the moved chart the shift changes by $(1+Q_r(x))x=x$ and the extended reader goes from 128 to 208. The third edge is available only by combining the first two fixed-reference settings on the common law.

A pair area is $\mathcal A_{ij}=4\pi p_i p_j/(p_i+p_j)$. Thus $c_{ij}=4\pi/\mathcal A_{ij}=r_i+r_j$ with $r_i=1/p_i$. Along any common edge two candidate solutions have opposite deviations. Before side constraints, a connected bipartite component has one free alternating shift. An odd host cycle forces the shift to zero. For the triangle,
$$2r_x=c_{xy}+c_{xw}-c_{yw}.$$
Permute the letters for the other two. On the saturated matching diagram it is precisely an exchanging return. With partial contacts, first split unverified endpoint identifications as in Appendix E. On a tree of unknown reciprocals the same argument propagates one initial parameter, which any authenticated odd closing cycle then removes. This is a real reciprocal ambiguity. It is not the number of independent binary cycle gains.

The two mass laws $(1/3,1/3,1/3)$ and $(1/4,1/4,1/2)$ agree at area $2\pi/3$ on both initial edges. The third returns $2\pi/3$ and $\pi/2$. [Independent arithmetic](independent.py) uses exact fractions. [Incidence.obl](source/Incidence.obl) replays entropy's original native controls. Those controls do not generate masses. Every area, contact and transported sign just described can agree in the cube and its ten-link rival. Hence removing the reciprocal gauge changes the recovered masses while leaving the geometric obstruction intact.
