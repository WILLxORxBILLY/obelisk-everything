# The Single Orbit Theorem

[Lean checks](Grid.lean#L209) that a chosen set of tests distinguishes the represented grid numerators exactly when its adjacent digit pairs cover all but at most one position. The statement applies to every odd length $n\geq 3$ with a chosen reference test at position zero.

For $n=33$, [the sharp bound](Grid.lean#L232) is **16 tests**. Testing the digit positions $0,2,4,\ldots,30$ covers positions 0 through 31. Every smaller selection misses at least two positions.

## What the proof checks

Let $M=3^n-1$, $D=M/2$ and $A$ be the integer with $n$ ternary digits $d_0,\ldots,d_{n-1}$, most significant first. A code has $b\in\{0,1\}$ and $0<A<M$. [The grid equation](Grid.lean#L158) proves that $A+2b$ is divisible by four exactly when some $0<j<D$ satisfies $4j=bM+A$, under these digit and bit constraints.

The [test at position t](Grid.lean#L67) supplies $(b_t,d_t,d_{(t+1)\bmod n})$, where $b_0=b$ and $b_{t+1}=(b_t+d_t)\bmod 2$. The test positions are known.

* The reference supplies $b$. [One missing digit](Grid.lean#L20) is uniquely determined by the modulus because each place weight is odd and the digit ranges from zero through two.
* With two uncovered positions, put a single 2 at either one and zeros elsewhere. Choose $b=1$. Every half-bit stays one and all selected digit pairs equal $(0,0)$. [The collision](Grid.lean#L187) is between distinct grid numerators.

## Scope

Lean starts with the coded tests. The elementary bridge to the circle is a written argument. Given $0<j<D$, divide $4j$ by $M$. The quotient is zero or one. The remainder is nonzero since $M$ is 2 modulo 4, and its padded ternary expansion gives $A$. Now $2j/D=b+A/M$. Tripling the coordinate modulo one shifts the periodic ternary expansion by one digit and updates the half-bit. Multiplication by 3 is invertible modulo $D$, so any selected test can serve as the reference. For odd $n$, steps of two digits visit all positions. The proof does not assume or establish that an observer with arbitrarily renamed readings can read the digits.

## Replay

Run from this directory with Lean and Mathlib already built in the dependency checkout.

~~~sh
bash replay.sh /Users/will/Developer/obelisk-v6
~~~

[The replay log](check.log) records the revision, Lean version, source hash and 14 axiom reports. Dependencies are confined to `propext`, `Classical.choice` and `Quot.sound`.
