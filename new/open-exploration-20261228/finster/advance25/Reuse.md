# 162 · Sharing the choice of three axes reverses the sign of the action response

[Algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d8a09da123652825239d2fbed33156794d84911/algorithm-20261223/ALGORITHM.md#41-the-protocol) · [D1–D7 and F1–F22 register](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d8a09da123652825239d2fbed33156794d84911/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) · [Dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d8a09da123652825239d2fbed33156794d84911/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) · [159](birth/README.md) · [161](quantized/README.md)

## 1. What is forced

Mathematics and English below are adjacent language. Executable vocabulary appears in code. There is no extension of the dictionary. The [parent control](../frontier24/beal/native.py) tests all 32 tokens in original order. The 32 cases here are **sign labels**, a separate count.

### Joint law of two choices

Fix W and its five coordinates. The asymptotically optimal choices of 159 under C1 form the 80 vectors
$$
 \mathcal F=\{f\in\{0,\pm1\}^5:\ |f|^2=3\}.
$$
Use exactly the paths of 159 §5 indexed by f, so $d_f=-\sqrt2 h f$, $h=75/67$. Draw a frame pair $(f,g)$ with any fixed joint law. Given the two frames, sample independently from the two paths at the same p. Denote the pair averages by S,T. Put
$$
 L=\tfrac{4h}{25}E\sum_{i<j}\max(|f_i-g_i|,|f_j-g_j|).
$$
Then the **right derivatives with respect to p at zero** are
$$
 C'=L,\qquad S'=-1/40+L/64,\qquad T'=9/10+L/16.
$$
In particular $L\ge(84/67)\Pr(f\ne g)$, sharply. It vanishes exactly for a shared choice almost surely. For uniform independent choices the actual iid mixture gives
$$
 L=729/335,\qquad S'=193/21440>0,\qquad T'=5553/5360.
$$
For one uniform shared choice S instead **decreases** with slope $-1/40$. Its unconditional pair law is generally correlated. For a deterministic common choice it is a genuine iid optimum to second order. Independent resampling of the preferred triple leaves the one-draw marginals of the uniform experiment unchanged and destroys even the first-order decrease. The conclusion is for these matched perturbations, with no independent frame randomization in the optimizing problem itself.

**Proof.** All cube cross rows at zero have $S=0,T=9/16$, giving the stated base slopes. For two core vectors $v_i,v_j$ on different axes the derivative of $[H^2-D]_+$ is
$$
 2[(v_j-v_i)\cdot(d_f-d_g)]_+ .
$$
The average determinant derivative vanishes by symmetry. The self rows have zero mean derivative, the opposite rows zero hinge derivative, and changes of weights pair with equal base row totals. Hence on core pairs the only contribution is from the above edge derivative, entering C, S and T with factors $1,1/64,1/16$ by the balanced formulas of 159. Summing the eight ordered signed pairs for each pair of axes and dividing by 100 gives the factor $4h/25$ using $|x+y|+|x-y|=2\max(|x|,|y|)$. For a different triple at least two coordinates differ, charging at least seven pairs. Changing only a sign charges at least eight. The minimum seven is attained by swapping one occupied and one unused coordinate. For fixed f the integer sums and multiplicities among all g are
$$
 (0,1),(7,12),(8,3),(10,12),(13,24),(14,15),(17,12),(18,1).
$$
[Exact two-way computation](transport.py) checks all 640,000 directed word interactions and the [80 by 80 table](transport.csv) against the formula.

### A finite native consequence

A cube site has five bits recording whether it matches the selected signs (use arbitrary fixed signs on the unused coordinates). Name the preferred bits a,b,c. In C1 its limiting numerator in units of $1/1072$ is $49M+72H$ with
$$
 M=a\oplus((a\oplus b)\wedge(a\oplus c)),\qquad
 H=M\wedge(a\oplus b\oplus c).
$$
The three sets of outputs $(M,H)$ are $(0,0),(1,0),(1,1)$ on 16, 12 and 4 cases. This is the whole joint answer. The last bit alone leaves the first undetermined on zero, and the first alone leaves the last undetermined on one. [Majority.obl](Majority.obl) tests both computations using actual bit operations and recorded positive and negative judgments.

## 2. What is supplied

For F12 take X to be the 32 ordered five-bit strings, most significant coordinate first, 11111 through 00000. S is a specified list of match bits or their linear parities. The target is the single required joint output above, with equality the pointwise label, not a choice among allowed answers. The repair menu is extra fixed binary linear readings, then formulas using `other` and `change`, measuring first the number of independent readings, then the number of nonlinear gates with free linear operations. The constant one in the controls is declared. The two remaining questions are sufficiency after F18 transitions and memory of all futures under F22. The decoder and allowed requests are fixed before each test.

A sign reading of a supplied vector can be implemented mathematically by distinguishing $1+v_i\cdot y=3$ from $-1$ for the appropriate word. The scalar action on that row is zero in both cases. Thus even the full ten scalar action readings there do not provide these bits. The numerical comparison, a basis, its correspondence with five ports, the source of frames, and random sampling are extra premises. We do not equate a matrix pairing with a binary rank. In particular weight equality cannot recover the historical identity of a source.

## 3. Minimum repair and composition

For the joint target the least collisions when omitting just a, b or c are respectively the index pairs (0,16), (0,8) and (0,4). In each the all-one case loses H at the change in the omitted bit. For M alone the corresponding least pairs are (4,20), (4,12) and (8,12), by exhaustive order in the replay.

**Sharp bounds.** The period group of either M or H under translations is exactly the two unused bits. For H this follows from the unique heavy triple. For M, shifts of weight one, two and three all change the answer somewhere by direct inspection of the eight triples. The kernel of any sufficient fixed linear record must lie in the period group. Thus three linear readings are necessary and sufficient, including if arbitrary parities are allowed. Given any current linear record, the least number of further linear bits equals the dimension of the projection of its kernel to the preferred three coordinates. This is the dimension that must be eliminated, and lifting a dual basis does so. One nonlinear binary AND gate with free XOR and constants has degree at most two over the bits. Since $H=abc$ has degree three even on the three-bit slice, two gates are necessary. The displayed shared computation attains two. With only the two possible labels within $M=1$ still to distinguish, one further unrestricted bit H suffices.

**An actual native model.** In [Composition.obl](Composition.obl) take five silent-across pairs $u_i,v_i$. With base $\sum v_i$, use the affine cases $\sum v_i+\sum x_i u_i$. The comparisons with the five $v_i$ give x exactly. Every `turn` by $u_i$ flips coordinate i by the supplied F18 rule. More generally a turn preserving the case set either fixes it pointwise or its actor lies in the direction span of the $u_i$ (subtract any moved pair). There it translates by its mask for odd weight and fixes for even weight. Every projected nonzero three-bit mask is available by adding one unused coordinate if necessary. Thus all future questions for any menu of these turns are indexed by the subgroup U of projected translations they generate.

For a preferred triple x let $R_U(x)$ be the list of its joint answers on $x+u$ for all $u\in U$. Different lists are separated by actual words of requests. Equal lists stay equal under any further request by permutation of the index set. Thus these lists form exactly the smallest reusable state. Counting distinct lists for the sixteen subgroups gives

| Projected U | Number of such U | Minimum states |
|---|---:|---:|
| zero | 1 | 3 |
| one generator of weight 1 | 3 | 5 |
| one generator of weight 2 | 3 | 6 |
| one generator of weight 3 | 1 | 4 |
| plane containing 111 | 3 | 6 |
| plane avoiding 111 | 4 | 8 |
| full | 1 | 8 |

[compose.py](compose.py) counts the eight lists for each U and checks each result with native `compile`. The original three labels fail `reuse` already for the first preferred turn. The heavy projection after a single-bit turn can distinguish two formerly equal middle labels. The full quotient recovers exactly the preferred triple. Add a second heavy query on c,d,e and allow all five individual turns. Each heavy bit separately needs eight future states. Their joint future needs exactly 32, since either differing triple can be turned into 111. The [native log](compose.log) confirms this refinement, with every judgment individually reversed. No cost of **acquiring** the five bits is inferred from this state count.

## 4. The next irreducible reduction

Under the signed orientation-preserving symmetry group of W there is no equivariant deterministic choice of an optimal preferred signed triple from the W law alone. The stabilizer acts transitively on the 80 choices by permutations and sign flips corrected on unused coordinates. An equivariant image of the fixed law would have to be fixed. Any extra finite reference space admitting such a choice must have an orbit of size at least 80, and the choices themselves attain that bound. Uniform randomization is invariant but the first theorem shows exactly why the same sampled choice would have to persist across both operands to retain zero first-order loss. This is a lower bound on a supplied reference under the specified symmetry. It does not derive one. The remaining unconditional variational question is whether every admissible law satisfies $S+(7/172)T\ge47/2752$. The 80-frame calculation resolves no universal inequality there.

[Native source and reversal test](native.py) · [Checks](native.log) · [Exact transport cost](transport.log) · [Reproduction](Replay.md)
