# What do the encounter measurements say about the common double and return?

[Encounter proof](README.md) · [All-length calculation](decision.py) · [Results](decision.log) · [Earlier definitions](../otherness/README.md)

Use the [16 rules](README.md) and the same target as in the previous four-charge example. Start at $c$, with A presenting $a$ and B presenting $b$. The target concerns what this device *would* do at $c$. The diagnostic trials below can decide it using only starts $a,b$. In this model equality of current charge is equality of futures. Different charges have different comparison rows now, and equal charges update identically forever.

* D says AA, BB and ABAB have the same effect from every state reachable from $c$.
* R says that for some finite instruction word $w$, possibly empty, $wAA$ restores $c$.
* L says AA from $c$ is distinguishable from idle.

The tests are terminal binary comparisons of two words. The first letter initializes the current charge. Each later letter gives an active presentation. Measurements have no access to intermediate values. Each trial can use a fresh preparation. These are extra experimental capabilities. The proof does not supply a mechanism to implement them.

## Exact answer

In addition to $U=J(ab,ba)$ and $V=J(ab,aba)$, measure

$$W=J(ababa,babab).$$

| $UV$ | Positive response | D | R | L |
|---|---|---:|---:|---:|
| 00 | Erase | $1-W$ | 0 | 1 |
| 10 | Keep | 1 | 1 | 0 |
| 11 | Copy | 0 | 0 | 1 |
| 01 | Third | $W$ | 1 | 0 |

**R is exactly the influence of the current charge on positive pairs.** Indeed $R=U\oplus V$ and $L=1-R$. This identity is specific to these 16 rules, this preparation and this readout. In particular, an observable double that can be undone is impossible here. A missing sign of the kind required by the [quaternion theorem](../foundation/README.md) requires an enlargement or change of this model.

### Proof

For the erase and copy responses, once the starting $c$ is left, the subset $\{0,a,b\}$ is closed under both instructions. Thus no nonempty word returns. Keep fixes $c$ under both instructions. Third makes AA restore $c$ by $c\to b\to c$. This proves the R and L columns without assuming recurrence.

* **Erase.** When $i=0$, all nonempty instruction words from $c$ end at 0 and 0 is absorbing. D holds. When $i=1$, AA and BB end at $a$ and $b$ respectively, so D fails. The alternating trials end at $ia,ib$, hence $W=i$.
* **Keep.** The only reachable state from $c$ is $c$. D holds.
* **Copy.** From $c$, AA and BB end at $ha,hb$. If $h=1$ they differ. If $h=0$, ABAB ends at $b$ while AA ends at 0. D always fails.
* **Third.** From $c$, AA and BB restore $c$. ABAB ends at $a$ when $h=1$ and at 0 when $h=i=0$. In the remaining case $h=0,i=1$ the rule is addition, so all three words fix every charge. For the comparison $W$, the first three letters of $ababa$ give $b$. The fourth gives $hb$, and the fifth gives $c$ if $h=1$ and $ia$ otherwise. Exchange $a,b$ for the other word. Exactly the addition case yields $W=1$.

For the three rules that always change, D and R both hold exactly in the addition case. Even in this case the two translations commute and AA already acts as idle. In the larger 16-rule family D and R also both hold for keep. Across the 16 rules there are 6, 3, 2 and 5 cases of $(D,R)$ equal to 00, 01, 10 and 11 respectively.

## Why three comparisons are minimal with two starting charges

Allow arbitrary finite histories of $a,b$, even words of one letter representing an untouched reference. Allow the second question to depend on the first answer. Each question compares two endpoints with $J$. All four truth pairs occur. A successful tree of depth two has exactly four leaves, so the first question must split the truth pairs into two groups of two. Every implementation of a given truth pair must give the same first answer.

Here and below the pair 11 means $(D,R)=(1,1)$, and likewise for the other three. Discard questions with both words untouched since their answers are fixed. The erase rule with $h=i=0$ then gives 0 on the first comparison, so pair 10 must answer 0.

**Suppose 11 answers 1.** Keep with $h=i=0$ forces different initial letters and no recurrence of either word's initial letter within that word. Otherwise one endpoint is trapped at 0. The two words must therefore have the form $ab^m,ba^n$ in some order, for $m,n\ge0$.

If both exponents are positive, copy with $h=1$ returns distinct last letters, so 00 must answer 1. Copy with $h=i=0$ would be trapped at zero by adjacent repeats. This forces $m=n=1$. But addition sends $ab,ba$ to the same charge, contradicting 11 answering 1. If one exponent is zero, copy with $h=1$ gives the same last letters, so 00 answers 0. The only possible split is then exactly the bit R.

**Suppose 11 answers 0.** Both 00 and 01 must answer 1. Copy with $h=i=0$ requires alternating words with different last letters. Erase with $h=0,i=1$ requires both lengths odd, since it alternates active and zero. Third with $h=i=0$ is trapped at zero on any alternating word of length at least four. The only lengths left are one and three. With lengths one and three and different last letters, the words are $a,bab$ up to exchange. The third rule gives the same charge on both, contradicting 01 answering 1. With both lengths three, addition gives distinct charges on $aba,bab$, contradicting 11 answering 0.

**The only remaining candidate is R first.** On its positive branch the second comparison must separate 11 from 01. If it is positive on 11, keep with $h=i=0$ again forces $ab^m,ba^n$. The third rule alternates between the initial and third charges along each such word without ever invoking $h$ or $i$. Thus addition and the other third rules agree on that comparison. If it is positive on 01, third with $h=i=0$ must avoid all equal-input steps on both paths, because 0 absorbs. Then addition has the same trajectories and answers 1 on 11 as well. Both possibilities fail. Three fixed comparisons attain the lower bound.

### Independent exhaustive check over unbounded histories

Represent each word by its vector of 16 terminal charges, one for each possible rule. Appending a letter updates that vector deterministically. Start with every two-letter word and close the finite set of vectors under appending either input until it stops growing. Induction gives all lengths. There are 192 reachable vectors and 185 distinct binary question columns. None is a possible first split. Adding the untouched founders gives 187 columns and only R splits evenly. The positive R branch has no successful second question. [Code](decision.py) · [Log](decision.log).

## The exact value of the third charge as a reference

Grant the additional ability to start a trial at $c$, and allow an untouched $a$ as a reference as above. Presentations are still restricted to $a,b$. Use

$$P=J(a,ba),\qquad Q=J(a,cabab).$$

Then $R=P$ and D holds exactly when $P=Q$. Indeed $P$ reads the first influence directly. The terminal charges of $cabab$ in the erase, keep and copy cases are $ib,c,b$ respectively. In the third case they are $a$ for $h=1$, 0 for $h=i=0$, and $c$ for addition. This gives the decoder immediately. Four truth pairs require at least two binary answers.

The table already singles out $c$. Preparing it is a different capability. On the erase, keep and copy rules the set $\{0,a,b\}$ is closed when the only presentations are $a,b$. The third rule produces $c$ immediately. The observation that would generate the missing reference is itself contingent on the response law. The three-test protocol does not assume it.
