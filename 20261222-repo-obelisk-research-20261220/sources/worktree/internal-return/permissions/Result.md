# When does regeneration force an interaction?

**Mutual regeneration alone leaves the interactions underdetermined.** A stronger requirement can force a complete family of moves. In the most informative case, seven surviving distinctions select two fields without either field being supplied. Their symmetry also forces all seven possible direct first returns if any are enabled. The construction uses a specified algebra of products. Its existence cannot make a physical device execute a product.

[Cycle calculation](cycle.txt) · [Signed operator replay](cycle_native.log) · [Loss and symmetry checks](verified.txt) · [Prior construction](../renewal/Result.md) · [Replay](replay.sh)

![One of the 2,880 cycles and its return products](Cycle.svg)

## What the model grants

Use the earlier binary six-dimensional algebra. A label is $x=(u,v)$ with three bits per block, printed as $u+8v$. Addition is XOR. Let $q(x)=u\cdot v$ and $B(x,y)=q(x+y)+q(x)+q(y)$. The 28 labels with $q=1$ are called parents. The unsigned representatives $W_x=X^u Z^v$ obey

$$W_xW_y=(-1)^{v_x\cdot u_y}W_{x+y}.$$

A signed parent $P_x=\pm W_x$ squares to $-I$. Two factors commute exactly when $B=0$. Among the 35 nonzero labels of square $+I$, a label is reliable when all six decompositions into commuting parents give the same signed product. A mixed label has at least two disagreeing routes. A specified product always has a definite sign.

In the [completed model](../order/Result.md) there are 120 possible pairs of complementary three-dimensional totally singular subspaces. Their 14 nonzero points are exactly the reliable labels. In coordinates adapted to one pair they are the pure axes $A$. The other 21 are mixed. The 128 calibrations per pair have signs $P_x=(-1)^{c+L(x)} W_x$ with $L$ linear. The reliable lifts are $H_s=(-1)^{1+L(s)}W_s$. We use this classification from the earlier study. For a fixed pair, odd products with the same output transform together under every calibration change.

Inputs are surviving signed parents. No stored axis, target sign or chronological order is supplied. Closure means available results may be reused and retained. This assumes composability. The stages below describe dependencies. They supply no dynamics, measurement mechanism or clock.

## The seven-cycle determines a completion

Start with the signed parents whose labels occur around this cycle.

$$38 — 15 — 29 — 57 — 50 — 44 — 19 — 38.$$

Neighbors anticommute. Every other pair commutes. The edges are read from the signs of exchanging factors. The cycle has no starting position or chosen direction.

**First move.** Consider a direct return by the product of distinct, mutually commuting surviving parents, with no auxiliary sign. An even product has $q=0$. A singleton copies its input. A commuting set in this cycle has size at most three. Exactly seven triples commute, the rotations of any one of them. Each pair within each triple has a mixed sum in the completion constructed below. A rule using just the intrinsic cycle and respecting relabeling must enable all seven or none. Even for signed data the canonical all-positive example has the cyclic symmetry in adapted coordinates. A single output cannot be chosen deterministically from the symmetric example without extra structure. Enabling all outputs does not require a serial choice.

**Construction without preassigned fields.**

1. Multiply each commuting triple directly. $P_{29}P_{38}P_{50}$ gives the lift at 9. The seven output labels are 9, 23, 26, 37, 46, 51 and 60. They pairwise anticommute. With the first seven they form a set of 14 parents.
2. Count the unordered commuting pair decompositions among those 14. Exactly 14 labels occur once, seven twice and seven three times. Keep each sole product. These 14 labels split into two complementary three-spaces after adjoining zero. Counting uses the incidence of the labels and does not require evaluating ambiguous products. At this point being seen once is a selection criterion. Reliability is checked after completion.
3. For every commuting retained product $H_s$ and available parent $P_y$, form $(-I) H_s P_y$. Any parent square supplies $-I$. The 84 routes agree at every target. They give two routes to each of the 14 already present and four to each of the 14 missing parents. Recompute all 210 pair reports. Exactly the 14 single occurrences have become unanimous across all six routes each.

In particular a three-input gate can compute a unique output even when no separate signed value can consistently be assigned to any of its pair sums across contexts. This does not require a mixed label to be stored or individually observable.

**The planes can also be read directly from the cycle.** Write the seven vertices as $x_i$ modulo seven. The two sets of nonzero points are

$$\{x_i+x_{i+1}+x_{i+3}\}_i,\qquad \{x_i+x_{i-1}+x_{i-3}\}_i.$$

Reversal exchanges them. For the example these are the multiples of eight from 8 through 56 and the integers 1 through 7. This is a formula for incidence, not a request to multiply noncommuting inputs.

**Why unique.** The commutation matrix is the adjacency matrix of the seven-cycle over the binary field. Its kernel consists of constant vectors since $a_{i-1}=a_{i+1}$. Its rank is six, so the labels span and their only nonzero relation is their total sum. Every cycle identification thus extends linearly and preserves $q$ by the common generator values and mutual pairings. This reduces the geometric check to one example. Rotation fixes just one of the 120 unordered complementary pairs, checked by generating all totally singular three-spaces and testing every disjoint pair. The displayed formula realizes that fixed pair. Hence any deterministic choice of a completed pair respecting cycle symmetries has to give this one.

The seven augmented vectors $(1,x_i)$ are independent since the only label relation has odd size. Every choice of seven signs therefore extends **once per pair** by an affine sign change. The product construction commutes with those changes, so it suffices to test the positive input signs on each cycle. [The exhaustive check](cycle.py) visits all 2,880 induced cycles once up to rotation and reversal. Each of the 120 pairs occurs 24 times.

**What would be lost by calling this historical recovery.** The same seven signed parents fit 120 distinct completions. For the example, the number of triples giving the correct signed parent for each candidate completion has this distribution.

| Correct direct returns out of seven | Compatible pairs |
|---:|---:|
| 0 | 7 |
| 1 | 35 |
| 2 | 49 |
| 3 | 28 |
| 7 | 1 |

Thus symmetry of the selected pair and simultaneous exactness of all seven returns independently select the same completion. Neither can recover a different original pair from identical input. If one drops the prior classification, the construction still produces the fields and validates their reliability. The uniqueness statement concerns completed pairs.

## Why ordinary regeneration cannot force this

Fix the incidence of one completed pair for the following comparisons. Hold the unknown signs and the supplied survivors fixed.

**Direct multiplication.** At most four distinct parents can mutually commute. Their span is totally isotropic for the nondegenerate alternating form $B$, hence has dimension at most three, and $q$ restricts to a linear form with at most four ones there. Only three inputs can produce a different parent in a single simultaneous product. Among 420 commuting triples, 112 are correct and 308 give the negative. If $a+b=c+d$ is reliable, $P_aP_b=P_cP_d$ gives $P_aP_bP_c=-P_d$. The converse in the completed case is established in the [previous derivation](../renewal/Result.md) and checked again here.

There are two orbits of correct directed returns under the 168 paired basis changes, both preserved under exchange of the fields. For target $d$, count the inputs $x$ with $v_d\cdot u_x=1$. The count is three for 28 returns and one for 84. Each family alone provides a return for every parent, and its dependency graph connects every parent to every other. At 9 the first family gives $(29,43,63)$ and the second gives $(18,36,63),(22,43,52),(29,38,50)$. The second family's three disjoint routes are mandatory for immediate repair with any two helpers unavailable. The first family is then optional.

**Best possible loss tolerance.** Two different calibrations can agree on 16 parents, for example when their signs differ by $B(9,x)$. They cannot agree on 17, by enumeration of the 126 nonconstant affine hyperplane sections. No scheme using only these data can guarantee recovery after 12 erasures. All 112 direct returns together suffice for any 11 losses. The [enumeration](hunt.txt) finds no nonempty missing set of size at most 11 with no possible first return, and 231 such sets at size 12. Any stalled run leaves such a set.

Within this direct product class all 112 are compulsory at 11 losses. Each is the only possible first return for some erased set of size 10 or 11. [All witnesses](forced.json) are checked individually. For example erasing $9,11,18,22,26,38,39,41,44,51$ forces the first family's return at 9. Erasing $9,11,15,26,29,37,38,41,43,50,57$ forces $(18,36,63)$ at 9.

**A competing construction with zero mixed intermediate labels.** Allow binary multiplication at commuting nodes when the result stays within parents or reliable axes. Compose results and use a surviving parent square for a sign correction. Parent times parent gives the correct axis when allowed. Axis times parent or axis times axis gives the negative desired lift when allowed. These rules are uniform over the 128 calibrations. One raw example even avoids a repeated input.

$$P_9=(P_{41}P_{57})((P_{26}P_{29})P_{30}).$$

The intermediate labels are 16, 7 and 25. The last intermediate is $-P_{25}$ and the final sign is correct. Commutation is required at each binary node. The five original factors need not all commute.

[Enumeration](flats.cpp) finds 36,959 closed parent sets. It starts at the empty set and closes after adjoining each possible next parent. It skips a branch if closure introduces a previously absent smaller parent. Every closed target is reached by successively adding its least missing member, which also makes the path unique. The 158 maximal proper sets consist of 63 of size 16, 63 of size 12 and 32 of size seven. The larger two classes are exactly the affine hyperplane sections. This proves the same 11-loss guarantee using no mixed label. Each maximal proper set also fails under the direct triples alone. By monotonicity every seed recoverable by the direct system is recoverable by the binary system. The converse fails for $9,11,13,18,19,25,36$, which reaches only 12 parents by direct triples and all 28 by binary composition.

## The stronger demand that changes the answer

Require recovery from **every** seed distinguishing all 128 calibrations for the fixed pair and containing a commuting pair. Keep the binary system and ask what direct returns must be added.

Of the 32 exceptional maximal sets, all have full augmented rank. Eight have no commuting pair, so commuting products cannot start a new label. The other 24 are exactly the cycles selecting this pair. Each uses every nonzero projection once on each side. Consequently no commuting pair produces a reliable axis. Squaring produces only a scalar. No binary move in the restricted system can leave the seed. These are the only outstanding cases since a distinguishing set needs at least seven members and cannot lie in an affine hyperplane section.

Each cycle admits seven direct returns. **Any one** unlocks the rest by binary composition. In the example adding 9 gives successive parent counts $7,8,8,11,11,17,25,28$. Each of the 84 directed returns helps exactly two cycles. The other 28 help none. Thus at least 12 labelled additions are needed, and a [matching](repair.json) attains 12. If the permissions must respect paired basis changes, the entire orbit of 84 is the unique least addition. This is stronger than ordinary regeneration and uses the specified binary and direct product operations. It derives an obligation on possible interactions from a recovery criterion. A physical mechanism enabling those interactions remains an independent question.

## Verification scope

Run `./replay.sh` here with the sibling studies and installed Obelisk tools available. [Replay record](replay.txt) · [Native Core receipts](native.log) · [Cycle products](cycle_native.log) · [Finite checks](verify.py) · [Maximal sets](maximal.txt). The pinned Core operator verifies the 294 binary products, 210 sign corrections, 168 five-factor trees, 112 direct returns and the worked cycle's products. The finite reader and local decoder distinguish all 128 calibrations on the seven survivors for a fixed pair. [Lean 4.36.0](Probe.lean) checks the general first-exit, mandatory move, data collision and double sign implications [with these axiom reports](lean.txt). The finite classifications use exact code and written arguments. This is a separate study outside the live proof registry.
