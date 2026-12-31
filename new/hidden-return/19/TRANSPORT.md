# A · A physical point and a numerical obligation

## A1 · Installed algebra

All sums in the finite chart are XOR. Let $J=(36,20,11,4,2,1)$ by columns, $B(x,y)=(Jx)\cdot y$, and $\beta$ its orthogonal sum with the two auxiliary hyperbolic pairs. The supplied dot calibration has $D=J^{-1}=(32,16,8,52,10,9)$. A total turn $T_a z=z+\beta(a,z)a$ preserves $\beta$ and is involutive by alternation. A zero hit does not imply a missing operation.

Set $j x=(x,0)$, $P$ the low projection, $F=(1,1,2,4,8,8)$. The specified graph is $j x\mapsto (Dx,Fx)$. The ordered words in [Blueprint 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport/REPORT-19.md) used here are

$$
 G=(140,538,553,708,884),\qquad
 A=(1020,756,97,836,790,268,880).
$$

Letters denote actors in execution order. Matrix composition below acts rightmost first. The word G realizes the initialized graph. A realizes the prescribed full extension. Both attain their respective displacement ranks, five on the input subspace, seven on the whole chart. Indeed each turn adds a multiple of just one actor. Defect rank is four because $J+D^tJD$ has columns $(4,4,3,48,8,8)$. It factors through the auxiliary pairing via $F$ and cannot factor through fewer dimensions. A shortest initialized word spans the graph displacement image, which is isotropic. Its turns commute. The restriction fixes the action on the whole space for such a word by the orthonormal factorization in [Blueprint's length proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport/length/README.md).

<!-- page -->

## A2 · The hidden reflection

![The two native orders](atlas/01.png)

**Theorem 19.1.** On the full ten-bit register the generated group has order 16. Put $R=GA$. Direct application to the ten axes gives
$$
 R=(1,2,4,8,16,32,640,256,128,320).
$$
It fixes the clean subspace pointwise. $R^2=G^2=I$ and hence $GAG=A^{-1}$. Squaring the column list three times gives $A^8=I$. At input 1 its orbit is
$$
                 1,96,589,787,385,467,973,672 .
$$
Thus A has order eight. G cannot be its power because conjugation by G inverts it nontrivially. Every element has the form $A^p$ or $A^pR$ for $0\le p<8$. On a clean start these two actions agree.

An A step advances $p$ by one. A G step takes $p$ to $1-p$. Both toggle its parity. An externally authorized inverse reverses the specified action. In particular G as a physical operation is its own inverse. Its logical forward and backward commands may still owe distinct numerical changes.

<!-- page -->

## A3 · Which paths meet?

**Lemma 19.2.** If $A^t jx$ is clean and $t$ is even it equals $jx$. For odd $t$ it equals $jDx$ with $x$ in $\{0,3,48,51\}$.

To see the odd case, apply the reflection R to the clean output. Since $RA^t=A^{-t}R$, this gives $A^{2t}jx=jx$. An odd $t$ therefore implies $A^2jx=jx$. Cleanliness at step one is exactly $Fx=0$. For even steps 2 and 4 the arrays of high outputs have kernels of dimensions four and five respectively. On these kernels the low matrices equal identity. This last finite linear check is proved in [Time.lean](proof/Time.lean) by the two column squarings and the high-zero implications. Step six follows by reversing step two. Step zero is immediate.

Only clean 3 and 48 share an A orbit as different clean points. There are two fixed starts, fourteen with period two, sixteen with period four and thirty-two with period eight. These counts follow by taking fixed kernels of $A,A^2,A^4$ restricted to the six axes. The reachable set therefore has size
$$
                    2+14\cdot2+16\cdot4+32\cdot8-2=348.
$$

Two further consequences are useful. First, the distinct actions of the full maps on 768 of 1,024 possible inputs cannot be detected by testing only fresh ingress. Second, the score $H(x)=51\cdot x$ is exactly conserved by both physical actions on **all** inputs when read on the low part. This follows from the fixed vector $j51$, since $J51=51$, or the direct bit identities. Conservation does not imply that the remaining low coordinates are the next numerical query.

<!-- page -->

## A4 · Exact prediction while the physical signal survives

Keep the physical state $z$ and the currently owed clean operand $y$. Initially $(jx,x)$. At a successful advance $U$ use
$$
                         (z,y)\longmapsto (Uz,Dy).
$$
A failed attempt has no such update. These are permutations on the reached pairs because they are injections on a finite forward-closed set. The minimal logical state for the full unit-reader menu alone is 64. The six basis readers recover $y$. Requiring the live signal as well gives the following sharp sizes.

| Issued advances | Live points | Joint states | Largest fiber over the live point |
|---|---:|---:|---:|
| G only | 124 | 436 | 4 |
| A only | 348 | 436 | 4 |
| G or A | 348 | 1300 | 4 |

**Theorem 19.3.** All three need exactly two more binary bits with the physical point retained and privately available. For the mixed case, write the live point as $A^p jx$. By 19.2 the initial $x$ is unique except at 3 and 48, where $y$ is already the low part. On a nonfixed orbit the parity of $p$ is fixed by the point. Thus at most the four possibilities $D^{p+2i}x$ occur, since $D^8=I$. Conversely pairs of G steps keep that very point and realize each of them. The two fixed starts owe just one value each. At 1 the four alternatives are $1,9,2,10$.

For either individual generator, use the pairs $(U^t jx,D^t x)$ for $t=0,\dots,7$. Deduplicate, or take the least common multiple of the two periods per start and remove the duplicated 3,48 orbit. For A alone the largest fiber is attained at 21, whose A period is two and D period eight. [Explicit transitions](data/continuation.json) give each new address by ranking $y$ within its current live fiber. The fixed-width product includes unused addresses. Each command extends to a permutation on them.

<!-- page -->

## A5 · What it takes to execute this controller

A particularly simple mixed implementation on nonfixed orbits chooses the least clean representative $x_0$ of each A orbit. Let $p_0(z)$ be the parity of the offset from that representative. Store $q$ modulo four with
$$
                         y=D^{p_0(z)+2q}x_0 .
$$
Start with $q=0$ including at 48 if the representative is 3. On either forward advance increment $q$ when the old parity is one. Reverse by the opposite update from the reconstructed predecessor. On the two fixed orbits use the identity. Surplus codes on shorter orbits are harmless. This four-code realization attains the worst added width. The ranking in A4 also attains the smaller reachable state count.

A sealed control circuit may evaluate these finite functions by comparisons against spanning calibrated axes, Boolean control and XOR into blank target wires. In a basis with nondegenerate pairing the comparisons determine the input. Compute a required next address, exchange, then use the inverse function on the new value to uncompute the old scratch. For an in-place physical advance keep the old value by the actual inverse computation or use its reconstructible predecessor controls. This assumes clean routed classical control and permission to use the full live point privately. It gives a finite implementation with charged temporary registers. A pure F18 word on the base alone cannot realize D, by the nonzero form defect.

For a more limited total future menu with observable refusal, start with the reached pairs and split by all immediately owed observations, including private restoration demands. Split again by successor classes for every issued command until stable. Induction on words gives exactly indistinguishability for the menu. When every command is a permutation, its induced map on classes is onto, hence a permutation. A partial, unobservable refusal or an absorbing failure is outside this argument. For full physical return with arbitrary comparison access and every numerical reader the distinctions used in A4 are already necessary at the current cut.
