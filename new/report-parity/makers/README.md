# Can a maker be recovered by firing again?

Fix one active triple of meanings $X,Y,Z$. Each can have many distinguishable readings. Given readings $x,y$ of different meanings, write $x*y$ for a reading of the third. No operation on a silent pair enters this study. The product is a record of an ordered construction. Nothing here removes either participant or tells either one when to act.

Three questions differ.

1. **Recovery.** Given $x$ and $x*y$, can one determine $y$? Given $y$ and $x*y$, can one determine $x$?
2. **Order.** For the same two readings, is $x*y\ne y*x$?
3. **Return.** Does the existing operation itself give $y*(x*y)=x$?

The first two properties together **do not imply the third**. The smallest counterexample has six states. These are two readings over each of three meanings in one plane. The [earlier six](../six/README.md) were six unsigned directions in **two** planes, selected in a different problem.

[Proof and replay index](INDEX.md) · [Native example](native/MAKERS.md)

## The smallest possible reading

Assume at least one active pair. The output gives the third meaning. Each meaning has at least two readings, since reversing a fixed pair that produces that meaning changes the output. Holding a reading of the third meaning fixed injects either of the other two fibres into the other. They are therefore equipotent, even for infinite sets. At the minimum, choose names 0 and 1 separately in each fibre.

Each ordered pair of meanings now has a two-by-two truth table. Its rows and columns must both be permutations by recovery. Therefore the entire table is determined by the entry at $(0,0)$.

$$i_e*j_f=k_{e\oplus f\oplus c_{ij}},\qquad
c_{ji}=1\oplus c_{ij}.$$

The second equation follows from order. The three bits $A=c_{XY}, B=c_{YZ}, C=c_{ZX}$ are free. All eight choices work. This derives the bit and the XOR law from minimality, recovery and order. No sign or group has been supplied.

## What is left after cancelling the makers?

Let $w=x*y$ and keep $y$. The unique decoder of $x$ uses the bit of $w$, the bit of $y$ and $c_{ij}$. Firing $y*w$ instead uses $c_{jk}$. For $x=i_e$ and $y=j_f$,

$$y*(x*y)=i_{e\oplus c_{ij}\oplus c_{jk}}.$$

For the table 001 we get $Y_0*Z_0=X_0$, then $Z_0*X_0=Y_1$. The intended maker was $Y_0$. Its identity is recoverable by an ordinary decoder. The [native calculation](native/Makers.obl) reproduces the error and its correction.

Write $R_c(x)=x*c$ for different meanings, and $R_c(x)=x$ otherwise. These permutations project to F18 on meanings. On a different meaning, two successive uses of a fixed actor add one of three bits,

$$s_X=1+A+C,\qquad s_Y=1+A+B,\qquad s_Z=1+B+C\quad\text{in }\mathbb F_2.$$

Their sum is one. **At least one actor direction must have order four.** Either all three do, or exactly one does. A nontrivial fourth-order action is thus forced at the minimum before imposing any symmetry or transport law. In the latter case the observed order of the turn identifies a preferred meaning.

| Forward bits | Directions of order four | Successful returns among 24 active inputs |
|---|---|---:|
| 000, 111 | X, Y, Z | 24 |
| 010, 101 | X | 8 |
| 001, 110 | Y | 8 |
| 100, 011 | Z | 8 |

Changing the names of the two states separately over each meaning changes all three forward bits by the same bit. Hence there are four cases over named meanings and two up to renaming meanings.

## A precise selection test

At this minimum, the following conditions are equivalent.

* Every active pair returns its maker in one more firing.
* Every right turn carries every active product, $R_c(x*y)=R_c(x)*R_c(y)$.
* Every direction has order four on the two other meanings.
* Each meaning can be moved by some relabeling preserving active products, allowing the signs to be renamed too.
* $A=B=C$.

The last condition leaves the quaternionic partial table, up to renaming. The other tables give dihedral controls. Both admit associative signed realizations. [Triad](Triad.lean) checks the equivalences and [Bridge](Bridge.lean) connects them to arbitrary minimal readings. In the nonuniform case the exceptional direction is fixed by every symmetry. In the uniform case cycling the three meanings preserves the whole table. Requiring a symmetry of the **lifted readings** introduces a test beyond symmetry of the three bare meanings.

## Scope

The register gives a binary comparison and a turn on meanings. The hypotheses that a record is composable, that the makers are separately recoverable and that a fixed reversal is distinguished are tests on a finer reading. The bare profile cannot read this extra distinction. No selection of a reading, clock, direction, group law on silent pairs or physical interpretation follows here.

## Two group questions

[Completions and turn histories](COMPLETION.md) distinguishes the universal group of the active partial products (order eight) from the actual group of right turns (order 24 or 48). A common word that flips all six readings while fixing their meanings exists precisely in the dihedral cases. The shortest such word has four actors.

## Beyond the minimum

[Arbitrary state sets](FIBRES.md) gives a converse to the framework's return lemma. Cyclic return and three families of exchanges force addition with $a+a=0$ and one common displacement recording the difference between orders. Two explicit nine-state examples isolate what fails without the hypotheses.

## All fifteen gaps

[Thirty readings](EDGES.md) connects the minimum on one triangle to the actual six sites. Ten path equalities suffice to glue the twenty triangles with cyclic return. A faithful group realization then generates exactly 64 elements, and a central square root of the common sign is unavoidable. The [native example](native/VOLUME.md) exhibits the other two lifts of each gap and their opposite squares.

## Recognizing group realizability

[The path test](COLOURS.md) drops cyclic return. The two possible bracketings of already defined products agree exactly for tables admitting faithful group realizations. The six sites then split into two colour classes, possibly with one empty. The parity of the class size determines whether 32 elements suffice or 64 are necessary.

## What six turns already decide

[Four cases and one path](SIXTURNS.md) starts with the original six internal turns on the thirty readings. The cases have identical actions for those actors. The [native path comparison](native/FOUR.md) detects precisely when the two planes can be exchanged by a symmetry of the readings. This is also exactly when a faithful group realization exists.

## A criterion without transport

[When symmetry forces the table](SYMMETRY.md) assumes only that a symmetry of the minimum reading can move any gap to any other. Counting around one vertex and then around five sites forces the entire quaternionic solution. Keeping the distinguished origin changes the answer. Even all 72 bank symmetries allow a reading with cyclic return and no successful transport. The [complete count](logs/census.txt) covers all 203 possible partitions into components of successful edges.
