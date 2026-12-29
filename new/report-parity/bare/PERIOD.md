# One carrying turn forces even outside fibres

Use the single-pair [Reading][reading]. Products of states with different meanings have the third meaning. Require $x*y\ne y*x$ for each such active pair. Fix one meaning $i$ and a map $T$ on states that

* exchanges the other two meanings,
* fixes every state over $i$,
* satisfies $T(x*y)=T(x)*T(y)$ on active pairs.

Either placement of a single carrying actor of meaning $i$ meets these hypotheses. Symmetry of the table, generation from seeds and carrying by other actors are unnecessary.

## Any return time is divisible by four

Take a state $x$ outside the fixed fibre. If $T^n x=x$, then $n=2m$ since the outside meanings alternate. Suppose $m$ were odd. The states $x$ and $y=T^m x$ would be active, and $T^m$ would interchange them. Their product has meaning $i$, hence

$$x*y=T^m(x*y)=y*x.$$

This contradicts order distinction. [Period.Lift.period](Period.lean) proves the divisibility for every return time. It uses neither injectivity nor finiteness.

## A direct count with one finite fibre

Assume also that $T$ is injective. Let $U$ be one finite outside fibre of size $n$. The double $d=T^2$ permutes $U$. Each cycle of $d$ has even length by the preceding argument. Here is the independent counting proof used in [Period.Lift.even](Period.lean).

On $U\times U$ compare the two products

$$A(x,y)=x*(Ty),\qquad B(x,y)=(Ty)*x.$$

They are distinct. Both lie in the fixed fibre, so carrying gives

$$A(dy,x)=B(x,y),\qquad B(dy,x)=A(x,y).$$

List all the values $A(x,y)$ in any order. The first equality ensures that every $B(x,y)$ is in the same list. Mark a pair with 1 if its $A$ occurs before its $B$ and 0 otherwise, using first occurrences. The permutation $(x,y)\mapsto(dy,x)$ complements that bit. There are equally many marked and unmarked pairs, so $n^2$ is even and $n$ is even. The auxiliary list is used only in this count.

For the actual right turn $x\mapsto x*c$ on active inputs, recovering the first maker suffices for injectivity. For the left turn it suffices to recover the second. The theorems `right_even` and `left_even` use the corresponding one-sided hypotheses. Thus an odd outside fibre precludes that actor carrying. In particular, with the common finite fibre size and two-sided recovery of the [census](CENSUS.md), odd size rules out every actor on either side. A symmetry that also moves states of meaning $i$ evades the fixed-product argument.

[Proof](Period.lean) · [Eight dependency reports](logs/Period.log). With Lean 4.15.0 on PATH, run `python3 -IB verify.py Period` from this directory to compile the pinned framework file and the proof.

[reading]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L35
