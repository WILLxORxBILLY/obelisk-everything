# Which simultaneous substitutions are available?

Fix the four rules $00,01,10,11$. Their [minimal report](../composition/README.md) is $R(a,b)=a\oplus b$ with values $0,X,Z,Y$ in this order. A substitution $g$ assigns a new rule to each rule. The same $g$ acts on every occurrence, including a shared argument. This is a comparison between two labellings of the same diagram. It involves no clock, trajectory or update rule.

Two questions are independent. One asks which triples of rules coexist. The other asks which simultaneous substitutions are available on those triples. Here we grant **all 64 input triples** to both models. They disagree on the second question.

## A conditional classification

For a stronger test, grant three additional conditions on the proposed collection $H$ of substitutions.

1. Every substitution is a bijection.
2. Identity, inverses and composites belong to the collection.
3. Renaming the rules by any permutation $h$ preserves the collection, so $hHh^{-1}=H$.

The third condition allows a renaming that is unavailable as a physical substitution. It also allows a renaming to exchange the names of reports. These conditions are restrictions on candidates. They do not follow from inequality alone.

There are exactly four such collections. The table gives their induced actions on the three nonzero reports. The zero report always stays zero.

| Collection | Substitutions | Available actions on X, Z, Y | Substitutions per action |
|---|---:|---|---:|
| Identity | 1 | Identity | 1 |
| Translations $V_4$ | 4 | Identity | 4 |
| Even permutations $A_4$ | 12 | Identity and both three-cycles | 4 |
| All permutations $S_4$ | 24 | All six permutations | 4 |

**Exhaustion.** A renaming preserves cycle type, and any two permutations of the same type are related by renaming the entries of their cycles. Besides identity there are 6 transpositions, 3 double transpositions, 8 three-cycles and 6 four-cycles. Thus $H$ contains entire classes. Its size divides 24 because its cosets partition the group into sets of equal size. The only possible sums including identity are 1, 4, 12 and 24. Each sum selects exactly the collection shown. The three nonidentity translations are precisely the double transpositions. If any rule can be exchanged for a different rule, at least the four translations are available under these conditions. If any pairing can change, all twelve even permutations are available.

**Projection.** A permutation carries a pairing to another pairing. Its induced action is $L_g(p)=g(00)\oplus g(p)$, since one representative of report $p$ is $(00,p)$. The action respects both the join and composition of substitutions,

$$
L_g(p\oplus q)=L_g(p)\oplus L_g(q),\qquad
L_{g\circ h}=L_g\circ L_h.
$$

The first equality follows by applying $g$ to a triple whose two reports are $p,q$ and cancelling the middle label. Exactly the four translations $g(x)=x\oplus t$ act trivially. Each action therefore has four lifts in the full group. This gives $24/4=6$ actions for $S_4$ and $12/4=3$ for $A_4$. The latter subgroup must consist of identity and the two three-cycles because no transposition has order dividing three. If every *named* pairing must be held fixed individually, only the first two rows qualify.

## What one and two probes can reveal

Compare $A_4$ and $S_4$. With **one pair of inputs**, even observing both output labels leaves exactly the same possibilities under either collection. Prescribing those images consistently leaves at least two unused output labels. Swapping two unused labels pairs each even completion with an odd one. Consequently normalized counts agree as well. A probability claim would additionally need a sampling model.

With **two reports under the same substitution**, a difference is detectable exactly when the inputs are distinct and nonzero. A zero report or a repeated report gives at most one nontrivial image. Two distinct nonzero images determine the entire permutation of the three pairings. The even collection allows three ordered outputs and the full collection allows six.

For example, the triple $(00,01,11)$ has adjacent reports $X,Z$ and outer report $Y$. Exchanging the rules 01 and 10 gives the triple $(00,10,11)$ with reports $Z,X$ and the same outer $Y$. No even substitution produces that report exchange. Four substitutions in the full collection do. The test uses equality of pairing names across the two descriptions, and requires no preferred orientation. If only the joined output is kept, the test collapses back to one report.

Thus a witnessed exchange of two nonzero reports excludes the even collection. Failure to see an exchange in finitely many trials cannot establish its unavailability. The static algebra gives no certificate that such an exchange physically occurs.

[Exact checker](menus.py) · [Output](menus.log). Run `python3 -B menus.py` here. The standard-library checker generates all 30 subgroups by adjoining one generator at a time, tests every conjugation, checks all 64 triples under all 24 substitutions, and compares the single and joint probes.
