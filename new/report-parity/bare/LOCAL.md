# When both seeds carry but later actors fail

**Six reached states are necessary and sufficient** if a reading may lose information. This holds for right carrying alone, and also when the seeds carry on both sides and a later actor must fail on both. The smallest example can respect exchange of the seeds.

Here “the seeds carry” tests each of $x,y$ as actor on **every** active pair of reached readings. For a fixed actor $c$, the turn $T$ must satisfy $T(s*t)=T(s)*T(t)$. Its active branch uses $s*c$ on the right or $c*s$ on the left. The silent branch fixes the target. Only the [original two seeds and their legal products](README.md) are used.

## The example

Read the meaning and one bit. Mark the leaves $x,y$ and their direct products $x*y,y*x$. All other legal trees are ordinary. The update marks an output exactly when it has meaning $Z$ and both inputs are marked. Thus the update uses only the two current readings.

All six states occur. Write $z=x*y$. The ordinary states of meanings $X,Y,Z$ are represented by $z*y,z*x,x*(z*x)$ respectively. Swapping $x,y$ and their meanings preserves the rule.

Every actor of meaning $X$ or $Y$ carries on both sides. For example an $X$ turn fixes its own fibre, takes $Z$ to ordinary $Y$, and takes $Y$ to $Z$. A product transformed by the turn is always ordinary. A product of transformed inputs is ordinary too, since the only possible transformed $Y$ is ordinary. Meanings agree by the profile law. The $Y$ case follows by exchange.

Either $Z$ actor fixes $x*y$, whereas turning $x,y$ first gives two ordinary readings and hence an ordinary product. This fails on both sides. Loss is visible at the seeds themselves, since the $x$ turn identifies the two $Z$ readings. [LocalSplit.lean](LocalSplit.lean) verifies the marker, generation, successes, failures and loss.

## Lower bound by hand

Suppose one fibre is a singleton $\{a\}$ and a carrying actor has another meaning $C$. Its turn $T$ fixes that whole fibre $C$, sends $a$ to some $b_0$ in the third fibre $B$, and sends every $b\in B$ to $a$. For every $u\in C$,

$$u*a=T(u*b)=T(a)=b_0,\qquad a*u=T(b*u)=b_0.$$

Also $b*a=T(b*a)=a*b_0$ and $a*b=T(a*b)=b_0*a$. Put $b=b_0$ to see that these two constants coincide. Thus every active product depends solely on its output meaning. Every actual turn then carries on both sides.

With fewer than six reached states some fibre is a singleton. At least one of the two seeds has another meaning, so even just right carrying by both seeds rules out any failure.

## All minimal examples with a right failure

At size six the fibres must each have size two. Suppose both right seed turns carry. If both are bijections, their inverses preserve active products as well. Conjugation by any such automorphism $F$ sends $R_b$ to $R_{F(b)}$. Since $s*t=R_t s$ on active inputs, induction from the seeds makes every reached right turn an automorphism. Hence a right failure requires a nonbijective seed turn.

Say $R_x$ is nonbijective. It exchanges the two outside fibres at the level of meanings, and at least one of the two maps is constant. Its square is therefore constant on each outside fibre. The square carries products and fixes $X$ pointwise. Applying it to all products of meanings $Y,Z$ shows they give one $X$ answer per order. Applying $R_x$ once interchanges the orders and fixes these answers, so they agree. Denote the unique made answer by $x'$. Now $R_y$ takes all $Z$ readings to $x'$, so the same argument gives a unique made $y'$. Generation forces $x'\ne x$ and $y'\ne y$.

For $u$ of meaning $X$ and any $b$ of meaning $Z$, apply $R_x$ to $u*b=b*u=y'$. This gives $u*y'=y'*u=R_x(y')$. Applying $R_y$ analogously gives a single value for both orders with $x'$ and any $Y$ reading. These constants coincide at $x'*y'$. Thus every $Z$ output is ordinary except possibly the two direct seed orders.

Exactly three choices remain up to renaming fixing the seeds. Mark just $x*y$, just $y*x$, or both. All three generate six states. The same argument as in the example proves carrying by all $X,Y$ actors and failure by both $Z$ actors on a marked seed order. Only marking both allows exchange of the seeds.

## Independent finite check

Run `python3 -IB local_seed.py` here for [the log](logs/local_seed.txt). The [script](local_seed.py) fixes each seed as the first label in its fibre. Through five states it enumerates all 808 active tables, of which 613 are generated. Exactly four generated tables pass both right seed tests. All four carry on both sides everywhere.

At sizes $2+2+2$ the script partitions the $2^{24}$ tables by the two right seed columns. Each assignment determines the two turn maps, so a cell value forces its images under both maps. Branching on remaining cells and discarding contradictions leaves 44 tables. Ten are generated. Two carry everywhere on both sides, two carry everywhere on the right alone, and six labelled tables fail on both sides at both $Z$ actors. The six are exactly the three choices above with either labelling of $Z$. The lower bound and classification are hand arguments with this separate finite check.

## Why recovery changes the answer at every size

[Local.lean](Local.lean) proves that when the second maker is recoverable given the first and the product, **the two right seed actors suffice**, even with no finite bound assumed. They are tested on every reached active pair. The conclusion then gives left carrying as well by [the signed table](RETURN.md).

For the proof write $s,t$ for the two seeds in either order. The two seed equations give $s*(t*s)=(s*t)*s$ and $t*(s*t)=(t*s)*t$. Apply the $t$ turn to $s*(t*s)$ of meaning $t$. This gives
$$(s*t)*s=(s*t)*((t*s)*t).$$
Cancel the common first maker. Now $(t*s)*t=s$, so $s$ belongs to the image of $R_t$. The seed $t$ is fixed. As $R_t$ carries, its image is closed under active products. It is therefore onto the generated part. The same holds with $s,t$ exchanged. This localizes the [source round argument][round] to just the two actors.

No cancellation is needed after this. If $R_t$ carries, it satisfies $R_t R_s=R_{R_t s} R_t$ on silent and active inputs alike. When both $R_s,R_t$ are onto and carry, the equality gives surjectivity of $R_{R_t s}$ and transports the product law to it by taking preimages under $R_t$. Induction now covers all actors. This argument also shows why a promise of surjectivity of the two seed turns would suffice in place of recovery.

[Native failure with loss](native/LOCAL.md) · [Replay and scope](INDEX.md)

[round]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L76
