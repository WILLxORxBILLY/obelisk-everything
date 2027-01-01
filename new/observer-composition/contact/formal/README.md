# Signed actions, products and the live marker

[Proof source](Signed.lean) · [Replay](verify.sh) · [Observer 43](../../REPORT-43.md) · [Pinned K3–K10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/joint-closure/LEDGER.md) · [Handoff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dae901c9aa6eaa97d583b437a5f6aefbd7eea19b/new/joint-acquisition-frontier/NEXT-COMPOSABLE-EXECUTION-20270101.md)

Run `bash formal/verify.sh` from the parent directory. All 45 declarations pass with Lean 4.36.0 and Std. The script prints every axiom dependency. The union is `propext`, `Classical.choice` and `Quot.sound`. The finite census uses the kernel. No native-decision oracle, placeholder, project dependency or hardware hypothesis occurs in the proof checker.

## 1 · From a signed product to an action

Work in a binary comparison space $V$ with alternating pairing $B$. The **extension** under examination is `Cover`, a signed word product above that space with associative multiplication, central signs, faithful minus, two-element fibres and commutator $(-1)^{B(x,y)}$. The section selects words for writing the formulas. The proof uses only the listed space identities and adds associativity and commutativity of grade addition explicitly where needed. No physical section, occurrence or fork is inferred. In this note grades are lower case and their words are upper case.

* [Lines 6–79](Signed.lean#L6-L79). `sq` shows that $X^2=(-1)^{q(x)}$ is independent of the sign of the representative. `polar` derives $q(x+y)=q(x)+q(y)+B(x,y)$ by interchanging the middle two letters in $XYXY$. [Lines 406–487](Signed.lean#L406-L487) construct a converse family. For a bilinear product sign $f$, the product of $(x,i)$ and $(y,j)$ is $(x+y,i+j+f(x,y))$. This realizes $B=f+f^\mathsf{T}$ and $q(x)=f(x,x)$. In any chosen basis use the prescribed $q$ values on the diagonal and put one triangle of $B$ off the diagonal, zero elsewhere. The polar identity extends the diagonal answer to every sum. The triangular choice is presentation data.
* [Lines 81–166](Signed.lean#L81-L166). A lift is a sign-fixing multiplicative bijection above $T_a$. For $a$ hitting anything, `normalizer` proves that this exists exactly at $q(a)=1$. Necessity follows by preserving squares. Sufficiency uses the concrete word map $F_A(X)=XA^{B(x,a)}$. Two crossings cancel because $A^2=-1$. Its square acts by $(-1)^{B(x,a)}$ and its fourth power is the identity.
* [Lines 168–273](Signed.lean#L168-L273). `classify` and `converse` prove that **all** these lifts have the form $J(X)=(-1)^{\ell(x)}F_A(X)$ with additive $\ell$. Their relative sign is unique on each fibre. Then $J^2(X)=(-1)^{B(x,a)(1+\ell(a))}X$. For the held pair $P,R=PA$ on a hit, take $\ell(v)=B(v,p)$. This exchanges $P$ and $R$ and squares to identity on every word. The result applies to odd parents too.
* [Lines 275–341](Signed.lean#L275-L341). The literal unnormalised sum has square $P^2+R^2$ by cancellation of cross terms. `sum_square` checks each signed integral coordinate, which suffices for the free signed-word algebra by taking the coordinate projections. `intertwine` shows $(P+R)X=J(X)(P+R)$ term by term. On a crossing the terms exchange places. Consequently, if a normalized sum is available, it has involutive conjugation even when its **own** square is minus one. Opposite squares give square zero. `cross` verifies equality up to a common sign of the four ordered terms exactly for a constant cross matrix. To lift this to the sums one needs distinct resulting grades or a separate collision analysis. `double_sign` preserves the product and grade probes under simultaneous negation while reversing the literal sum.

## 2 · Smallest incompatible charged requests

[Lines 505–563](Signed.lean#L505-L563) reduce the negative result to a single actual hit per actor. `OneHit` requires only that the action above this hit respect the product of its input with itself and fix the two central signs. `local_odd` already forces $q(a)=1$. Thus for silent $u,v$ the three requests $u,v,u+v$ cannot all pass these tests. Rank eight gives $4,32,36$ with the last marker used on 100 in the complementary construction of Observer 43. Any two requests can have odd actors under the displayed masks in `Cube.triple`. There is no smaller inconsistent set of distinct nonradical binary actor grades under unconstrained refinements, since any two distinct nonzero vectors are independent and one may prescribe their two square bits in a basis.

`compensate` instead changes the carrier on a restricted incidence. If $q(z)=1$, $q(h)=0$, $B(z,x)=B(z,h)=0$, then $q(h+z)=1$ and
$$
 T_{h+z}(x+pz)=T_h(x)+(p+B(x,h))z .
$$
This checks the hidden line on every supplied incidence satisfying those equations. `Cube.compensator` checks $z=63$, start 128, and the five axes $36,96,67,99,100$. Orthogonality propagates by bilinearity. Availability of these changed actors on the original installation, a protected physical use, a legal release and eventual completion are separate obligations.

[Lines 343–403](Signed.lean#L343-L403) compute directly on the eight-bit cube. The cross matrices $0101,1010$ take the respective cycle pair **as rows** and $(3,35)$ as columns. Transposing gives $0011,1100$. The same checks cover both all-one choices and the PairFold $1001$ case. The two resident-uniform masks in E or U are 0 and 255. Exactly 16 masks make all six held versions involutions.

## 3 · What an actual fork or an order comparison can test

[Lines 489–503](Signed.lean#L489-L503) take the calibrated child product as the reference. The signed product agrees with its measured child exactly when the three sign offsets have even parity. A common pre-fork change cancels. A target change after the fork is indistinguishable from an independent child change of the same parity. The algebra checks a relation of values. It cannot certify the physical origin of the child.

[Lines 566–662](Signed.lean#L566-L662) prove the four-cycle obstruction. For words over four charged corrections $A,B,C,D$, interchanging adjacent letters costs their comparison. Every word sorts with one exchange per inversion. Thus equal multiplicities leave the difference of the two inversion masks. A zero mask contributes zero. For the mask $AB,AD,BC,CD$, `gamma` and `masks` reduce the bit to
$$
 \Gamma=B(a+c,b+d).
$$
`Pairs.examples` computes the two requested masks, suppressing the fifth symbol in this four-letter calculation. A direct **product proof** also works. The correction string $ABCDEBCDA$ with E suppressed evaluates to $A(BCD)^2A$, unchanged on reversing the inner triple to $A(DCB)^2A$. The second example $CBADEBADC$ evaluates to $C(BAD)^2C$. Their central sign difference is
$$
 q(a)+q(b+c+d)+q(c)+q(b+a+d)=\Gamma.
$$
`shell_sign`, `shell_gamma` and `shell_same` prove these identities in every such cover. They concern the correction words in the stipulated factorization. Any separate sign of the base program must be retained. The reduction of the full set of 44 histories to the two masks is a distinct finite check outside these Lean statements.
