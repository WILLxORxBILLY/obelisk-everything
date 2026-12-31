# 46 · A common first hit can exhaust all common choices

[Frame calculation](REPORT-45.md) · [Price solver](aperture/common.py) · [Complete census](evidence/ap-twins.txt)

In the twins, supply the four shared sites as an unordered set and prepare $23$. Exactly one of those sites, $16$, compares positively. Give the device the genuine paired turn at that contact. The actual cut is now $(7,16)$ in both worlds. All ordinary aggregate experiments still agree. Yet the remaining eligible elementary contributions are

$$\{1,2,4\}\qquad\text{or}\qquad\{7\}.$$

A command that simply moves 7 achieves the declared final pair $(0,23)$ in both. In the cube it has replaced three actual legs by a generated actor. The even simpler witness at the complementary cut $(16,7)$ has a one-turn and a three-turn explanation. Without a clock neither cut supplies a count. Which side of the cut is retained matters.

Here we price controllers that can issue a **literal profile** to a corresponding live gate, with no trial of illegal actors, no revelation of the hidden frame by a router, and only the genuine paired state visible afterwards. An instruction interpreted privately on the unknown graph, for example the two-hop batch rule of 45, has strictly more access. The following result says when ordinary feedback alone can replace that access.

## Static information theorem

Fix an initial view, a finite symmetry group $H$ preserving it, and the invariant family $\mathcal A$ of distinct nonempty eligible supports. Every actor is a distinct value within a support. One step must use a remaining actor once. A committed command changes the visible pair by a function of the command and current pair alone, independent of the hidden support. Delivery is exact, and a full pass must end with no residual site. The device may retain every observation and command. No extra tests are available.

Allow a supplied initial side symbol, with an action of $H$ and an equivariant compatibility relation to possible installations. Every installation has at least one compatible symbol and the controller must succeed for **each** compatible symbol. This permits an oriented preparation to have several alternatives. It does not assert that a symmetric machine can select one. Count attained symbols at this fixed public view. Write $H_A$ for the setwise stabilizer of $A$ and $G_A$ for its permutation image on $A$.

| Task | Minimum number of symbols |
|---|---|
| Select one deterministic legal hit, then stop | Minimum size of an $H$-invariant set meeting every support |
| Complete each installation with a nonempty equivariant menu, safe under all continuing choices | $|\mathcal A|$ |
| Complete each installation by deterministic equivariant single hits | $\displaystyle\sum_{A\in\mathcal A}|G_A|$ |

**One hit.** The image of an equivariant selector is an invariant hitting set. Supply one actual member of such a set compatible with the support for attainment. This construction prices the missing orientation explicitly. It is not a derivation of that member.

**Full service.** If two supports share a symbol, all legal choices must work on both. Every common choice preserves equality of observed histories, and the remaining sets lose the same member. Different supports stay different. No successful common word exists because the set of letters of a completed word must equal each support. The argument covers arbitrary retained memory. Thus symbols for different supports are disjoint. Conversely, supply just the support as symbol, and permit any remaining member. Remaining membership can be read from the paired delivery by the dual test in 44 when the frame itself is given. Even if only the active subset is supplied, it is independent, so the delivered subset is uniquely recoverable in its span. The full remaining set is equivariant and decreases with every step.

**Deterministic order.** Each symbol now determines a whole order, since the updates reveal no hidden information. Over a fixed support the output orders must include an entire orbit under $H_A$. Its size is $|G_A|$ because a permutation fixing an ordered enumeration fixes all its members. Take one order for each orbit representative of supports and transport it by $H$. Its translates attain the sum. These are static reference alternatives. A compiled ordering is charged through its orientation. With an initially invariant state and no side input, repeated deterministic updates cannot create a missing distinction.

### Exact prices for Dynamics

| Visible grounding | Stationary input | First hit | Full menu | Deterministic pass |
|---|---:|---:|---:|---:|
| Shared four as a set | 23 | 1 | 2 | 3 |
| Shared four as a set | 60 | 2 | 2 | 4 |
| Shared four as a set | 255 | 4 | 2 | 16 |
| Ambient only | 23 | 24 | 100 | 792 |
| Ambient only | 60 | 32 | 176 | 896 |
| Ambient only | 255 | 64 | 176 | 12,288 |

These are alternative counts. One means no side bit. The first column of prices requires a deterministic single choice. A menu can require fewer symbols despite its longer job. At 23 the four common sites permit the unique first turn. A single additional bit distinguishing the two supports suffices for the menu. For example, at the identified site 16 its actual installed degree is three or five. A threshold comparison would supply that bit if the apparatus can inspect the contact list. The observer of only the four common pins has no such reading. Under the remaining symmetry the cube leaves 2 and 4 are exchangeable, whereas the two active sites of the other frame are distinguished by membership in the common four. The deterministic price is $2+1$.

At 23 without pins, the 176 frames yield just 100 different active sets. The three support orbits have sizes 12, 64, 24. Their stabilizer images have sizes 2, 6, 16, so the ordered cost is $24+384+384=792$. The computation enumerates all orbits on individual eligible profiles too and tests every union against every support. At 255 each full frame is exposed by a pass and the two orbits each cost 6,144 ordered alternatives. These orientation prices refer to the given group and side signal model. They do not require that the full frame be recovered as a goal.

## General operational test when new answers are possible

The static theorem uses a common response to each legal command. With new measurements, apply the following finite test instead. It makes precise when repeated local interrogation can remove the apparent need for side information.

Let the true states include all residual obligations, actual bindings and failures relevant to the next step. Permit a finite set of commands with possible actual outcomes and returned observations. A delivered command and its response are visible to the decision rule. Hidden internal motion must be included in the outcome model including a possible failure to return. A command is safe only if physically permitted in **all** still compatible states, with no forbidden acceptance, and with at least one outcome per state. A possible indefinite unpaid internal delay counts as failure. Condition on continued committed operation for the transitions of interest. No fairness filter is applied.

For an observable history retain its set $K$ of possible true states and subgroup $P$ fixing that history. Work in a fixed coordinate convention for the finite group action. Update $K$ by taking every compatible actual successor and restricting to the returned observation. Update $P$ by intersecting with the stabilizers of the issued command and observed answer. Include previous evidence if a change of coordinate convention would otherwise erase it.

1. Seed with pairs where release is legitimate in every state of $K$ and every required answer agrees. A structured output must be realizable and fixed under $P$.
2. Adjoin a pair when some nonempty $P$-invariant set of safe commands has **all** its possible observable successor pairs already admitted. For a deterministic controller require a singleton. Use successive layers, never a greatest fixed point.
3. The least admitted layer is the optimal worst-case number of further commits to certified release, with layer zero for immediate release. Outside the union no such guarantee exists.

**Proof.** Induct on layers and transport the certified menus across relabelings of histories. The stabilizer condition makes this well defined. One may retain the actual history for the existence argument. Conversely any equivariant policy gives such a menu at every reached history. A winning tree in this finite, finitely branching model has finite height, since otherwise an infinite unpaid branch exists. The compatible-state construction cannot splice inconsistent hidden branches into a counterexample. Every finite observable prefix has a realizing concrete path, and finite branching gives a consistent realization for an infinite branch. Induction on height now admits the start. A memory restriction needs its own realizability check. If the policy has only a quotient of the views, use that quotient as its actual observations.

For a fixed permitted relation without choice of guard, require **all** permitted commands in the second step. This recovers [Observer 37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e7a586671e8b169f9df62ab42c286c8183b8a60e/new/observer-composition/REPORT-37.md) on full information. The synthesis version can choose to forbid an inverse. The installed version cannot ignore one. An equal-valued shadow carrying the same responses through every test remains a possible state at release. A command synthetically labeled “serve” changes none of these tests.
