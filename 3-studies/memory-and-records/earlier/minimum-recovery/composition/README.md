# How otherness composes without a clock

**For Obelisk's four Boolean rules, the smallest comparison that can be joined without privileging a naming has four values.** One says the two rules agree. Each of the other three identifies a pairing of the four rules. Joining the comparisons cancels the common argument. The resulting operation is the Klein four-group law.

There are two questions here. What follows from two comparisons with a common argument? Which comparisons will actually be made? The theorem answers the first. All three arguments can be specified at once.

## One bit

Let $D$ be a binary comparison on any set. Suppose $D(x,x)=0$ and at least one comparison has value 1. Ask whether a single function $f$ can satisfy

$$
f(D(a,b),D(b,c))=D(a,c)
$$

for every triple, including repetitions. This asks whether the two bits suffice. We do not assume such a function exists.

Choose $u,v$ with $D(u,v)=1$. The triples $(u,u,u)$, $(u,u,v)$ and $(u,v,v)$ force $f(0,0)=0$ and $f(0,1)=f(1,0)=1$. Now $(u,v,u)$ must give 0. Thus $D(v,u)=1$ and $f(1,1)=0$. These are all four entries of XOR.

Fix any reference $u$ and write $h(x)=D(u,x)$. The same triple identity gives

$$
D(x,y)=h(x)\oplus h(y).
$$

Conversely that equation makes the middle bit cancel. The assignment $h$ is unique up to flipping all its bits. Thus **one bit suffices exactly for a split into two classes**. Either class may contain many objects. Symmetry follows. For ordinary inequality on a set with at least two elements, the condition holds exactly when there are two elements. [Lean proof](OneBit.lean)

On three distinct objects, $(a,b,a)$ and $(a,b,c)$ give the same two inequality answers and opposite conclusions. Single-bit sufficiency therefore cannot be postulated as a consequence of arbitrary otherness.

## Four rules

Take the two possible answers to a binary distinction. The full list of Boolean functions of the answer is 00, 01, 10, 11. Each label lists the outputs on the two possible inputs. In the case of ordinary inequality these also exhaust the Boolean pair questions invariant under all renamings, by [Rules.exactly_four](../../otherness/Rules.lean). Taking this full list as the object of study is a construction. We compare the four rules by ordinary inequality.

### What must a report retain?

Write $R(a,b)$ for any report, even one that distinguishes the order of its inputs. Require only that the pair of reports $R(a,b), R(b,c)$ determine the truth of $a\ne c$ on **all** triples. The common $b$ is an identified argument. Its name is withheld from the decoder. There is no assumption of a group, a symmetric report, associativity, linearity or a trajectory.

**Lower bound.** For a fixed $b$, all four $R(b,c)$ must be different. If $R(b,x)=R(b,y)$ for distinct $x,y$, adjoining the same $R(x,b)$ would make $(x,b,x)$ indistinguishable from $(x,b,y)$. The same proof applies to a fixed second argument. Four possible values are necessary even if the target is one bit.

**Construction.** Report equality as 0. Each unequal unordered pair occupies one edge of a four-element set. Pair its remaining two elements. This gives a unique partition into two pairs. The three possibilities are shown below. Their names are conventional.

| Report | One pair | Complementary pair | Binary coordinates |
|---|---|---|---|
| X | 00 with 01 | 10 with 11 | 01 |
| Z | 00 with 10 | 01 with 11 | 10 |
| Y | 00 with 11 | 01 with 10 | 11 |

Two equal nonzero reports sharing the middle element use the same partner of that element. Their outer endpoints agree. Two different nonzero reports give two different partners. The outer pair belongs to the third pairing. Equality acts as an identity. In coordinates, $R(a,b)=a\oplus b$ with XOR on each truth-table entry, and

$$
R(a,b)\oplus R(b,c)=R(a,c).
$$

Every pair of reports $p,q$ occurs, for example in the triple $(p,00,q)$. Thus the operation recovering the full report is uniquely determined on the entire table. An operation recovering just inequality reads whether the two reports differ. There is no preferred origin among the rules. The zero **report** means agreement of any rule with itself.

### What makes this the unique coarsest record?

A naming convention can change the names of the reports. It must preserve which reports are equal. Precisely, for every permutation $g$ of the four rules we ask that

$$
R(a,b)=R(c,d)\quad\Longrightarrow\quad R(ga,gb)=R(gc,gd).
$$

This is an explicit condition on the comparison experiment. It is weaker than invariance of individual output values. The latter would collapse every unequal pair to a single answer. The condition treats the rules as an unlabelled set, with no preferred cyclic order or logical operation on their names.

Suppose two pairs have different reports in the pairing construction. Across their four slots some label occurs exactly once and some label is unused. To see this, if all four labels occur the edges are complementary. If no label occurs once, the multiplicities are four or two plus two. In each of those cases the pairing reports agree.

Exchange the singleton label with the unused one. One input pair stays unchanged and the other changes in exactly one argument. If an alternative report had tied the two pairs, the renaming condition would keep them tied, contradicting injectivity in that argument. Thus **every** sufficient report respecting renamings determines the pairing report, however large its alphabet. The pairing report itself respects renamings because disjointness and equality survive them. At the four-value minimum, all such records agree up to a renaming of their outputs. [Lean proof](FourRules.lean)

**Removal test.** Number the four rules 0,1,2,3 in a chosen cycle. The directed difference $b-a$ modulo four also composes by cancellation. The pairs (0,1) and (1,2) both give 1. Interchange labels 2 and 3 and their readings become 1 and 2. This solution uses structure beyond the unlabelled comparisons. It also has an element of order four, whereas every nonzero pairing cancels with itself.

**Shared argument.** Even on two labels, readings on unrelated pairs cannot identify the outer comparison. For example (0,1) with (1,0) and (0,1) with (0,1) give two differences each, yet their outside values have opposite equality answers. Specifying the overlap is essential.

## What is recovered for Obelisk?

The [v6 dictionary](../../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean) labels the four rules by the same two-bit coordinates. The [older cycle construction](../from-otherness/Cycles.lean) gives six oriented four-cycles. Comparing any rule with the result of the square of one of those cycles gives exactly its unsigned charge. The two orientations have the same square. The [Lean bridge](Charge.lean) verifies this correspondence after the minimality proof. The four-value derivation needs no cycles or sign convention as inputs. It does not recover an orientation or a multiplication of signed lifts.

### All compatible substitutions

For a map $f$ on rules, ask whether $R(fx,fy)$ depends only on $R(x,y)$. Its induced map is necessarily $L(x)=f(0)\oplus f(x)$ by setting one argument to zero. Cancelling the common $f(0)$ shows that the condition is equivalent to $L$ preserving XOR. Thus the eligible substitutions are precisely the affine maps $f(x)=L(x)\oplus t$. There are four choices of $t$ and four choices for each of two basis images, giving 64. Among them 24 are permutations, 36 have two outputs and four are constant. [Lean characterization](Contexts.lean) · [Exact enumeration](verify.log)

This class is closed under substitution. Both the family containing only identity and the family of all permutations meet this closure condition and respect the comparison. The algebra cannot identify which family is physically available. If one instead asks for a single function of a lone rule that commutes with every renaming, only identity is possible. If it moved $x$ to $y$, a swap fixing $x$ but moving $y$ would contradict that requirement. This last statement concerns four rules with no further input. It makes no statement about position and velocity, free fall or a clock.

## The earlier count experiment

[Four fixed additions](Additions.md) answers the previous question about records of counts, separately. If one grants binwise addition, a fixed known reference of total $s$, and exact comparison scores, adding $s$ copies of each bin in four separate comparisons recovers every count. Any three fixed additions admit two different positive integer records with identical replies. These are four real or rational readings. The four possible values in the pairing theorem above are a different minimum.

## Verification

Run the following in this directory with a built v6 checkout, its Lean dependencies and Python with SymPy.

```sh
bash check.sh /absolute/path/to/obelisk-v6
python3 -B verify.py
python3 -B additions.py
```

[Lean replay](check.log) checks eleven modules including four in this directory. The proof of minimality uses the four-rule coordinates and a finite lemma about label multiplicities. The lower bound works for arbitrary report types. The independent [finite search](verify.py) enumerates every four-valued candidate left after row and column injectivity, fixing the first row by renaming outputs. Its [log](verify.log) also checks the directed rival and all 256 substitutions. The separate [count check](additions.py) uses polynomial identities and exact fractions. Its general lower bound is a written proof.
