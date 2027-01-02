# Three ways to fail at twelve losses

A previous result counted 63 ambiguous and 168 uniquely determined but stalled twelve-parent losses. There is a third failure, disjoint from both. **Three more twelve-loss patterns leave all signs determined and all missing parents directly regenerable, yet make two different real states indistinguishable by every surviving single turn.** Allowing two turns removes that failure. The first obstruction that survives arbitrary turn sequences then occurs at sixteen losses.

The numbers refer to distinct named parents in the same fixed three-cell basis. Parent signs are calibrated for state identification. The tests of calibration separately ask whether the surviving signs determine the missing ones. For the state experiment, surviving turns may be applied in succession to reproducible copies of a state without intermediate measurement, followed by local product comparisons. No regenerated gate is automatically installed. Allowing such installation would be an additional way out.

## 1 · Compute the three targets on exactly the same survivors

Let E be the missing parents, S the survivors and H the nine initially hidden symmetric words.

1. **Sign determination.** The answer is unique just when $(1,a)$ for $a\in S$ span all seven binary dimensions. A defect of one leaves two calibrations. This is the punctured affine code calculation of [the cost chapter](Price.md).
2. **Signed production.** In the 28 sets of four dual-frame parents, repeatedly restore the single missing member of any block. A residual set meeting no block just once cannot start. This is [the stopping-set proof](Twelve.md), under exactly its direct signed operation.
3. **Real-state identification.** For a surviving skew generator a write $t_a(h)=h+B(a,h)a$. The local observations of the transformed state can read the coefficient of h precisely when $t_a(h)$ contains no J. These maps are signed coordinate permutations on the symmetric basis. Consequently full identification is equivalent to every one of the nine hidden coordinates having a permitted route out. If h has no route, the two physical states $(I+W_h)/8$ and $(I-W_h)/8$ collide. Conversely a route gives the coefficient, with a known sign. No cancellation between different unknown coefficients is possible.

The third question needs the same matrix representation as the first two, plus a state to be interrogated. It does not assume that an algebraic label, an observable and a physical turn are interchangeable.

## 2 · Exactly three extra losses at size twelve

For a hidden word h define $M_h=\{a:t_a(h)\in H\}$. A single turn is insufficient for h exactly when every survivor belongs to $M_h$. Its complement consists of all turns reading h.

For h=JJI a turn a reads h iff a=h+p with p a J-free word having $B(p,h)=1$. Exactly one of the first two letters of p must be X or Z. Choose its position in two ways, the letter in two, and the last in three, giving twelve. For JJX the last letter Z adds one to the parity. With last letter I or X there are eight choices. With last letter Z there are five choices since neither or both of the first two letters must be nonidentity. Total thirteen. Permutations of cells and interchange of X and Z give the other cases.

Hence only the three placements of JJI can fail after exactly twelve losses. The corresponding missing families are distinct. For JJI the erased addresses are

    11  15  19  23  25  26  29  30  43  51  57  58

The survivors have affine rank seven. Four blocks can fire immediately, including $\{9,22,43,52\}$ with only 43 missing. Direct return restores all twelve. The other two sets are obtained by permuting cells.

| Exact class at twelve losses | Count | Calibration unique | Direct production completes | All real states readable at depth one |
|---|---:|:---:|:---:|:---:|
| Hidden calibration | 63 | No | No | Yes |
| Stalled with unique signs | 168 | Yes | No | Yes |
| Hidden state direction | 3 | Yes | Yes | No |
| All three tests pass | 30,421,521 | Yes | Yes | Yes |

The last column always takes the surviving transformations as known. The first row means an ambiguity about signs *elsewhere*. The sum is $\binom{28}{12}=30{,}421{,}755$.

## 3 · How a second encounter reveals exactly the lost sign

Use the JJI loss pattern above. Both turns 37 and 22 survive. In low-bit-first notation their axes are XIJ and IJX respectively. The second notation follows by decoding label 22 into its X and Z masks. Follow the actual address calculation

$$27\ \xrightarrow{37}\ 62\ \xrightarrow{22}\ 40.$$

The first change maps JJI to ZJJ. The second maps ZJJ to ZIZ with a minus in the nominal orientation. The final ZIZ comparison therefore separates the two states perfectly. The intermediate comparison alone is silent. Changing a known control orientation changes the decoder's known sign. This is a constructive distinction between observability after a common continuation and the original instantaneous record.

## 4 · Exact threshold for arbitrary continuation

For distinct h and u in H, the 36 unordered pairs yield the following finite table by direct binary evaluation.

| Intersection size | 8 | 9 | 11 |
|---|---:|---:|---:|
| Pairs | 15 | 12 | 9 |

Suppose h survives unseen for two successive turns and there are at least twelve available axes. Every axis misses h. If some a moves h to a different hidden u, every permissible second axis must also miss u. This would put all the survivors inside an intersection of size at most eleven. Therefore every surviving turn fixes h. That property protects h forever.

The skew axes fixing a given hidden h are exactly those with $B(a,h)=0$. There are twelve for each h by direct counting. Equivalently add h to any skew vector pairing to one. Its square changes to zero, so the half-space of size 32 on which the linear functional is one splits equally between skew and symmetric labels. Hence 16 of the 28 skew generators move h and 12 fix it. This proves the following statements.

* Thirteen surviving turns guarantee full state recovery at depth at most two. Thus any fifteen losses are tolerable.
* With twelve survivors, the only permanent obstructions are the nine different sets of axes orthogonal to a hidden h. Every other twelve-survivor set succeeds by depth two.
* In each exceptional case the sixteen missing parents form the support of the single affine function $B(-,h)$. The survivors have affine rank six. Their sign records now also admit two calibrations.

This identifies the same function in two different experiments. Its support is a coherent sign change invisible to the survivors, and its zero set is the exact set of controls protecting an unreadable physical coefficient against every continuation. **The shared obstruction is the polar comparison itself.**

[Executable proof of the finite cases](failure.py) · [Full nine-coordinate results](failure.log) · [Native recovery records](receipts/failure.json) · [Two calibrated turns and unknown state](Splus.md)
