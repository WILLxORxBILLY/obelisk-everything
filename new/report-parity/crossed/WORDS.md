# When does the signed answer agree?

**For the dictionary product, the square of the crossing actor decides.** This gives a direct counterexample in the earlier [thirty-reading problem](../futures/README.md), with the sign already in each reading. It needs no trace register and no new multiplication table.

Use the [existing right turn](../futures/Turns.lean) on the dictionary's `SignedWord`. Write $B(x,a)$ for the change of sign on reversing $xa$. Let $R_a x=xa$ if $B(x,a)=1$, and $R_a x=x$ otherwise. The carried actor is the whole word $R_a y$, including its phase. This compares the following two **results** at the same starting target.

$$L=R_a(R_y x),\qquad U=R_{R_a y}(R_a x).$$

This is a specific reading of a product on positive comparisons. The original [profile law and word laws](../../../framework-20261223/checks/OblBridge.lean#L117) are given separately. The algorithm branch also separates [profiles](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/checks/lean/Chain.lean#L115) and [word multiplication](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/checks/lean/Chain.lean#L9485). A profile turn alone does not specify a rule for transporting a phase.

## Exact sign discrepancy

Write $a^2=(-1)^{q(a)}I$. For $a=i^p X^u Z^v$, $q(a)=p+u\cdot v\bmod 2$. Then

$$U=(-1)^d L,\qquad d=B(x,y)B(x,a)B(y,a)(1+q(a))\pmod 2.$$

**The same equation holds after every common continuation**, with the same $d$. Every right turn commutes with negation. The dictionary sign bit therefore detects the discrepancy at once and after every suffix. In the only potentially failing case all three pairs anticommute. Then $xy$ commutes with $a$, while $xa$ anticommutes with $ya$. Thus $L=xy$ and $U=(xa)(ya)=-xy a^2$. [GroupCross.crossed](GroupCross.lean) proves all cases directly from `SignedWord.mul` in any number of cells. [SignedFutures.after](SignedFutures.lean) proves persistence.

Take **any collection closed under active products**. All crossed sign futures in it agree if and only if every actor with an active partner in it squares to $-I$. Indeed take any such partner $x$ and set $y=xa$. This belongs to the collection and makes all three comparisons positive. Just **one test** per such actor suffices. The converse holds even for continuations outside the collection. See `bank` and `all_suffix_bank`. A central actor on the whole dictionary is exempt because it never fires.

On one wire take $x=Z$, $a=X$, $y=ZX$. Then $L=X$, $U=-X$. The [native calculation](native/WORDCROSS.md) also fixes $x,y$ and changes just $a$ to $iX$, giving $L=U=X$. Zero wires cannot give a positive comparison.

## Implications for the fifteen gaps

The [real two-wire example 11](../makers/native/FOUR.md) consists of both real signs over every nonzero mask. It is closed under active products. All future distinctions survive by the [fourth power calculation](../futures/Turns.lean). There are **2,304 failures among 27,000 ordered signed triples**. Nine nonzero masks have positive square (three choices of a nonzero X-mask with two orthogonal Z-masks each, plus three pure Z-masks). For each such $a$ there are eight choices of $x$ with $B(x,a)=1$. The two independent equations on $y$ then have four solutions. All eight input sign choices fail. This count follows from the formula by hand. The earlier [608 minimum](../futures/DISTANCE.md) concerns all minimum tables, a larger family. Here the witness uses the dictionary product itself.

For a pair of active actors in a closed collection passing the test we get $a^2=b^2=(ab)^2=-I$ and $ab=-ba$. The group they generate in the ambient dictionary has precisely the eight elements $\pm I,\pm a,\pm b,\pm ab$. The relations reduce every product to that list and the four masks are distinct. Thus the local quaternion group follows **conditionally**. Neither full crossed sign equality nor this choice of signed turn is a consequence of the unsigned profile equation.

For comparison, the historical [twice-turn proof](../../../framework-20261223/checks/TwiceTurn.lean#L10) uses a product-preserving action and [distinguishes unsigned naming](../../../framework-20261223/checks/TwiceTurn.lean#L59). The [scan](../../../framework-20261223/checks/TwiceTurnScan.py#L10) represents actors by signed Hermitian Pauli words $A$ and sends an anticommuting $P$ to $iAP$. Under $P\mapsto-iP$ this is right multiplication by $-iA$, since $(-iP)(-iA)=AP$. Every such actor already squares to $-I$. The scan's exact signed crossing agrees with the criterion. It cannot justify applying that conclusion to raw real words with both square types.

## Separate test with unsigned actors

[Squares](SQUARES.md) treats an involutive target bit with silent steps fixed. There is no signed actor in that problem. Testing just the four-positive squares on the fifteen profiles leaves 25 free bits in the update table. Fourteen correspond to endpoint sign names. Eleven further independent triangle measurements are needed for full crossing. This explains how apparently extensive positive tests and even all adjacent braids can miss actual trace distinctions.
