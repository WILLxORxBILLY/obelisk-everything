# Which original question is being asked?

The word *state* has a view attached to it. The [updated branch comparison](../BRANCHES.tsv) matters here. During this study three of eight Claude tips advanced relative to the [previous snapshot](../../futures/BRANCHES.tsv). The framework added ten reachable commits, the language two and Turok one. No commit on the prior side was lost. The other five tips still matched. The [Turok addition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2c745cf025ab1b9f7714e62dcbe7923488dc2461/framework-20261223/checks/turok/obl/Explain_1_Stage2.obl) concerns counts of triples in a code table.

## The least start is a positive case

The framework distinguishes [charge conservation at Step 61](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L141), [what the bare process reads at Step 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L149) and [the least state view at Step 97](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L443). With only two meanings supplied, retaining all products in that view, **every crossed construction has the same future state, even after every legal prefix**. A positive act fills the closed triangle. Otherwise there is no new meaning. This uses the present three inputs to the two [programs](../state/Retained.lean), including actor preparation. A third letter from outside the present world is unavailable.

[Bare.least](../state/Bare.lean) proves it for the original `Start.two`. More generally `Bare.future` strengthens the [all-triples criterion](../state/SILENT.md) to every legal prefix. Its proof uses `Start.three_closed`. The original State, Bit and Start modules at `9e2ebc5e` remain identical at `7c929b8e`.

[The one-edge counterexample](../state/README.md) is a statement about larger starts. The four masks are independent since $XI,IX,ZI,ZZ$ also give $IZ=ZI+ZZ$. They may all be assigned charge one. In the dictionary take $iXI,iIX,iZI,iZZ$, each squaring to $-I$. Every active product still squares to $-I$ since $(xy)^2=-x^2y^2$ for an active pair. The target words then agree even with signs by [the square theorem](../WORDS.md), while the retained comparisons still differ 11 to 10. The distinction persists within this charged realization. The framework's [EveryWorld](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/EveryWorld.lean) also uses a path of four to test a law allowing only certain pairs. Our two programs concern legality and the record left by each. No new law selects a pair.

## What a turn on a single reading must preserve

[OneOpposite.Reading](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/OneOpposite.lean#L5) takes a meaning and an operation on readings, with the correct meaning for active products. The same file separately introduces [`Carries`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/OneOpposite.lean#L32). The active equation with actor on the right says

$$R_a(x*y)=(R_a x)*(R_a y).$$

The new [Charged.second_iff](Charged.lean) shows this field is **equivalent** to equality of all crossed results with actor on the right, including silent cases. The same holds separately for the first side. Testing every question on the final reading after every suffix is equivalent again, by the identity question with empty suffix. For an arbitrary reading, invoking `Carries` to obtain that equality uses precisely the property at issue.

There is an important positive realization. The framework already proves [`the_sign_meets_it`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/OneOpposite.lean#L199) from its `Signed` hypotheses on the **charged** meanings. [Charged.charged and fire_answers](Charged.lean) now give the corresponding future theorem on that domain. In particular, the real positive-square X counterexample is outside that domain. The historical [Step 116](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L575) is a paper argument about made things, with both carrying equations assumed. Neither this replay nor that statement proves that all trace questions respect crossings.

## An inevitable failure for a different original convention

The language branch's [Order.price_one_pair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/checks/Order.lean#L23) fixes a bilinear price whose two orders differ by the comparison, with X and Z questions, so both square to $+I$. The only two prices differ by renaming the sign of J.

[Price.forced](Price.lean) proves that **both** prices give $+X$ and $-X$ for the crossed right products at $x=Z,a=X,y=xa$. The name of $y$ is recomputed using that price. The two answers remain opposite after every common suffix. Thus choosing the other allowed sign convention cannot repair this failure. The native [one-wire program](../native/WORDCROSS.md) uses the dictionary convention.

[Next.f22_exact](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/checks/Next.lean#L64) identifies machine equality with equality after all continuations for the supplied behaviour. [Price.separate](Price.lean) proves inequality in that very machine for the sign behaviour. [NextReturns.exact_test](NextReturns.lean) transfers the [two optimal pairs](../RETURNS-LOWER.md) to equalities of that machine's states for arbitrary unsigned trace observations. The next act is determined once the behaviour is given. This supplies no universal choice of behaviour.

## Verification

With Lean 4.36.0 on PATH, run `LEAN415=/path/to/lean-4.15.0/bin/lean python3 -IB live/verify.py` from the parent. The [driver](verify.py) builds untouched Git sources at the pinned versions and checks each local dependency log. See the [combined receipt](build.txt), [Charged](Charged.log), [Price](Price.log) and [NextReturns](NextReturns.log). The retained-world extension is in the [separate build](../state/build.txt). The four charged masks above are an application by hand of the square test.
