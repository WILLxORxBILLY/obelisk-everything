# What determines the response to an encounter?

[Try the comparisons](index.html) · [Proof of the sharp test bound](Three.md) · [Two outgoing charges and the braid law](Pair.md) · [Exact checks](verification.log) · [All history lengths](decision.log)

**The response is determined by which of the two input distinctions survive.** In the four-charge model, each distinction can independently survive or disappear. Two binary comparisons of encounter outputs recover both facts. There is no unique answer before observing anything. If every encounter must change the current charge, one of the four possibilities drops out and the other three remain.

The strongest obstruction concerns the sign. In this entire model, **a reproducible return exists exactly when the double already looks idle** at the starting charge used in the [preceding question](../otherness/README.md). No selection among these rules can yield both a return and a detectable double. That conclusion holds even if one supplies the full addition rule.

## What the original words supply

The [source record](../../axiom-backend/EVIDENCE.md) says “it is just charge and otherness” and “the dualities emerge”. Mere distinction specifies no event, no output count, no ordered roles and no machine for repeating an encounter. Even the [guarded table](../../../obelisk-v7/core/ObeliskV6/Bridges/RefinementTable.lean#L59) is extra structure. It is the explicit example behind the annotated claim.

There is a general obstruction even if the static description is made arbitrarily rich. On any fixed structure containing a distinguished pair of different inputs, both projections $(x,y)\mapsto x$ and $(x,y)\mapsto y$ respect every simultaneous renaming. Give them the identical static record. They disagree on that pair. Thus no amount of extra static detail entails an ordered response if there is no condition linking that detail to the response. For a single unordered output one must reason with the exchange symmetry separately. The last section does so.

Use the guarded table to test the stronger claim that an actual change of charge resolves this obstruction. The silent charge 0 compares positively to nothing. The three active charges compare positively exactly when different. Write $J$ for the binary comparison. Pick any positive pair $a,b$. Write $c$ for the remaining active charge. The names have no absolute meaning. On this table $c=a+b$ in the two-bit representation. Addition here is a way of describing the table. No instruction to add is presumed.

The original model has one current charge $x$, one incoming active charge $q$ and one output $T(x,q)$. Assume a deterministic local rule, with no hidden state, that respects every permutation of the active names. The same rule is used whenever the same inputs occur. These assumptions specify the scope of the proof. They already grant more than a bare distinction.

## A complete classification

At $(0,q)$ or $(q,q)$ the two other active names can be exchanged without moving the input. Each output must therefore be 0 or $q$. Write $T(0,q)=i q$ and $T(q,q)=h q$ for two independent bits. On a positive pair the only permutation fixing both entries is the identity. Every ordered positive pair is obtained by a unique renaming from every other. The following four choices are therefore exhaustive and all extend for every $i,h$. There are 16 rules.

Define the influence of the first input by comparing $T(a,b)$ with $T(c,b)$. Define the influence of the second by comparing $T(a,b)$ with $T(a,c)$. These variations keep the encounter positive. On this set, a positive comparison means that varying the indicated input changes the response.

| Response on $a,b$ | First matters | Second matters | $U$ | $V$ | Can change the current charge at every step? |
|---|---:|---:|---:|---:|---|
| 0 | 0 | 0 | 0 | 0 | Yes |
| Keep $a$ | 1 | 0 | 1 | 0 | No |
| Copy $b$ | 0 | 1 | 1 | 1 | Yes |
| Third $c$ | 1 | 1 | 0 | 1 | Yes |

The last column requires $i=1,h=0$ in every “Yes” row. For a positive encounter, with influence bits $e_1,e_2$, the response is exactly $e_1 a+e_2 b$. This is proved by the four rows. It is not a linearity assumption. All four rows respect the same static information. By the [Obelisk recovery criterion](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), no algorithm reading only that information can be correct for every rule. An algorithm can prescribe a particular response by convention, but that cannot establish necessity.

**Demanding that both inputs matter on positive encounters is equivalent here to selecting the third charge.** It would be circular to use that demand as a derivation. Variation somewhere on the whole table is too weak. The copy rule with $i=1,h=0$ depends on both variables globally, yet discards the first on every positive pair.

## Determine the two influences without preparing the third charge

Assume trials can be prepared with copies of $a,b$ and their outputs compared. A word starts at its first charge and presents each following charge from left to right. Thus $[ab]=T(a,b)$ and $[aba]=T(T(a,b),a)$. Write $J(u,v)$ for the comparison of the two terminal charges $[u],[v]$ whenever $u,v$ are words.

$$
 U=J(ab,ba),\qquad V=J(ab,aba).
$$

The two measurements give $e_1=U\mathbin{\oplus}V$ and $e_2=V$. Here is the entire calculation, including the possible effects of the unobserved cases.

| Response | $[ab]$ | $[ba]$ | $[aba]$ |
|---|---|---|---|
| Erase | 0 | 0 | $i a$ |
| Keep | $a$ | $b$ | $h a$ |
| Copy | $b$ | $a$ | $a$ |
| Third | $c$ | $c$ | $b$ |

The first three columns of charges give the two answer columns above by direct comparison. The two answers recover the response on *every* positive pair by renaming. No external active name, selected sign, arithmetic gate inside the device or calibrated terminal readout is needed. The experiment does use repeated preparations and the ability to compare two outputs. A single binary answer cannot distinguish four possibilities, or even the three that always change. If an untouched input can serve as a reference, $J(ab,b)$ and $J(ab,a)$ measure the two influences directly.

There is a useful shorter certificate for one particular possibility. **$J(ab,abb)=1$ if and only if the response on positive pairs is the third charge.** In the four rows the two charges being compared are respectively $(0,ib),(a,a),(b,hb),(c,a)$. This test leaves $i$ and $h$ completely free. In particular it does not establish the common double.

## One comparison can certify the entire addition rule

$$
 J(aaba,aba)=1 \quad\Longleftrightarrow\quad T(x,q)=x+q
 \quad\text{for every }x\text{ and every active }q.
$$

If $h=1$, the first two letters reduce to $a$ so the endpoints coincide. If $h=0,i=0$, the longer word is trapped at 0. Otherwise $h=0,i=1$ and $[aaba]=[ba]$. In the erase, keep, copy and third rows the resulting pairs are $(0,a),(b,0),(a,a),(c,b)$. Only the last compares positively. That row together with $h=0,i=1$ is the entire addition table for active incoming charges.

The converse follows by direct substitution. A negative result does not identify a unique alternative. This is a measurement proposal. Using the positive result as an axiom would assume precisely what is being tested. No physical result was supplied.

This uses five updates counted separately along the two histories. [Exhaustive check](verify.py) eliminates all 516 ordered pairs of nonempty words in $a,b$ using fewer total updates, including untouched inputs, either ordering and both possible answers. This bound concerns one raw terminal comparison, not circuits with shared intermediate data.

## What can be learned about all 16 rules?

The two measurements $U,V$ settle the positive response. $J(aa,bb)$ gives $h$. If $h=0$, use $J(aaa,bbb)$ to read $i$. If $h=1$ and the response erases, use $J(aba,bab)$ to read $i$. In the other three cases with $h=1$, zero is unreachable from active starts. Changing the rule at zero then leaves every experiment from those starts unchanged, by induction on the length of the word.

There are exactly 13 distinguishable classes. Four binary comparisons are optimal in the worst case. Even a fixed list suffices, as [verified](verification.log) by enumerating the 16 rows. One such list is $J(aa,bb),J(ab,ba),J(aaa,aab),J(abb,baaa)$. The shorter adaptive recipe above needs no word longer than three letters.

## What if neither participant has a role?

For one common output on an unordered positive pair, exchanging $a,b$ leaves only 0 and $c$ fixed. If a single *active* output is independently guaranteed, $c$ is forced. The [earlier result](../../next-from-otherness/README.md) covers richer spaces. A silent outcome or no event remains possible without that guarantee. On a bare set with only inequality and at least four names, swapping outsiders and exchanging insiders leaves no invariant single name at all.

For **two** outgoing charges there is a different obstruction. A deterministic symmetric encounter preserving a positive pair can only keep the two charges or exchange them. Producing a different positive pair requires more structure. [The separate proof](Pair.md) derives a directional braid rule from a three-place comparison test and shows why it does not solve the sign problem.

## Verification and scope

Run `python3 -B verify.py` and `python3 -B decision.py` here with Python 3.9 or newer. Both use the standard library. [The verification output](verification.log) covers all six ordered positive starts, local rules, comparison tests and two-output extensions. [The decision output](decision.log) checks all reachable states and closes the space of question types under both extensions. [Three.md](Three.md) gives the independent all-length proof. The [exploration directory](exploration) contains preliminary searches only. The results rely on the written arguments and the two standalone checks. No frozen input, prior fixture or kernel build is needed. The interactive model runs locally in a browser. [Optional browser checks](check_view.py) cover all 16 simulations and 243 possible settings at two screen sizes. [Browser results](browser.log) · [Preview](preview.png). These are mathematical deductions and exact finite computations, with no claim that a physical device has produced a particular answer.
