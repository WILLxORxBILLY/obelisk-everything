# Every finite pattern can have the expected frequency while the bit stays hidden

The [ten starting positions](TEN.md) admit two infinite histories with opposite intrinsic bits. They have exactly the same sequence of ordered individual products when we retain the starting tags and omit their assigned values. The [first 44 acts](LAST.md) already leave just those two tables. Each pair of individuals compatible in **both** histories eventually acts, in both orders.

Now annotate each act from outside with the ordered pair of meanings that interacted on the left and the ordered pair that interacted on the right. These give one letter in a product alphabet of size $M=120^2=14{,}400$. We can arrange that **every specified string of $\ell$ letters has limiting frequency $M^{-\ell}$**, counting overlapping windows. This holds for every finite $\ell$ simultaneously. On either side each specified string of $\ell$ ordered meaning contacts therefore has frequency $120^{-\ell}$.

Those are precisely the limiting frequencies from [uniform sampling of individual pairs](UNIFORM.md) in two independent runs. The sampling almost surely reveals the whole table in each actual individual history. Here it stays undecided forever. The frequencies alone cannot justify inferring the sampling law.

## A stronger statement about entire sequences

Take **any** infinite word on the joint alphabet in which each letter has limiting frequency $1/M$. It need not be random or have any higher order frequencies. We can realize it as above with changes confined to a finite initial segment. From some index onward we copy it **at the original indices**.

A letter has two joint input values $a,b$ and gives one joint output $a+b$. There are 225 possible joint values, each an ordered pair of six-site edges. Each has 64 decompositions, as [checked here](BALANCE.md). Let $C_z(n)$ count outputs of value $z$ in the first $n$ letters of the prescribed word. Then $C_z(n)/n\to 1/225$. Choose a multiple $N$ of $M$, greater than 202,500, so large that for every $n\ge N$ and every $z$,

$$
3n\le 900 C_z(n)\le 5n.
$$

Replace the first $N$ letters by $N/M$ full blocks from [the balanced construction](BALANCE.md#making-the-first-block), beginning with its special first block. This gives exactly $N/225$ new individuals of each value. Use the original letters for all subsequent acts.

On visit $k$ to a letter, starting from zero and counting across the splice, take the two individuals with ranks [`Shell.pick k`](Shell.lean) in the two input values, oldest first within each value. Both ranks are at most $\sqrt{k}$. Availability inside the replacement was verified in [the block proof](BALANCE.md). After $n\ge N$ acts, just before the next visit, $k\le n$ and each value has at least

$$
N/225+C_z(n)-C_z(N)\ \ge\ (3n-N)/900\ \ge\ n/450\ >\ \sqrt n
$$

individuals. Thus all requested ranks exist. Each letter occurs infinitely often. Each ordered rank pair occurs exactly once at that letter. In particular, every common act between individuals that appear is eventually performed, with no repeated ordered product.

The construction describes possible histories externally. The original permission, presence and freshness tests suffice at every step. No expression is given a colour test, a counter or access to the alternative input.

## An explicit word

Fix a lexicographic order. For $j=1,2,\ldots$, concatenate all $M^j$ words of length $j$ once in this order to form a cycle. Append $j^2$ copies of the cycle. For fixed $\ell\le j$, internal windows in a cycle contribute exactly $(j-\ell+1)M^{j-\ell}$ copies of each specified word of length $\ell$. Windows crossing a word boundary number at most $(\ell-1)M^j$ when counted by start. Dividing by $jM^j$ gives a limit of $M^{-\ell}$ for each frequency across full cycles. At a cut inside a cycle, the unfinished part has length at most $jM^j$, negligible against even the previous stage of length $(j-1)^3 M^{j-1}$. Weighted averaging of the complete cycles proves the claim at every prefix length. Changing the initial $N$ letters leaves these limits intact.

This is a different construction from keeping [counts within one at every prefix](BALANCE.md). Arbitrarily long constant words force arbitrarily large count differences. Here each fixed individual's count in each compatible joint partner value and operand order is asymptotic to $\sqrt{n/M}$ by [the row and column formula](Shell.lean). For any rank, even a newly reached one, the count is $O(\sqrt n)$. Each joint value has $n/225+o(n)$ representatives, so the fraction of ready partners immediately decisive on a given side still tends to $56/(56+64)=7/15$ uniformly in the individual. None is used.

## Why the frequencies agree with uniform sampling

Under the external law the conditional probability of each compatible ordered pair of formal parities tends almost surely to $1/(480\cdot256)$ by [the convergence proof](UNIFORM.md#5-reading-the-history). Each ordered meaning contact has $32^2$ lifts, giving $1/120$. Independent left and right histories therefore have next-letter probabilities tending to $1/M$ given the joint past.

To extend this to words of length $\ell$, multiply the indicator of the preceding $\ell-1$ letters by the difference between the indicator of the required last letter and its conditional probability. These are bounded martingale differences. Their average tends to zero almost surely by square summability after division by the time index and Kronecker's lemma. Replacing the conditional probabilities by $1/M$ also costs a vanishing average. Induction gives the desired frequencies simultaneously by countable intersection.

What separates the histories is already visible in [the parities of the original roles](CENSUS.md). The hidden histories approach equal shares on 225 such vectors by the invertible coordinate map. A uniformly sampled history approaches equal shares on 480. The limiting empirical entropies of those populations differ by $\log_2(480/225)=\log_2(32/15)$ bits. These are frequencies of individual trees grouped by leaf parity. No probability law on histories is inferred from empirical entropy.

## Verification and limits

[Stream.lean](Stream.lean) proves the general passage from a sequence of types to runs. In `Stream.both_runs` the premises include the [four permission hypotheses](FAIR.md), an involutive change of starting values, distinct initial leaves, a valid plan, sufficient representatives and complete visits. `advance` proves freshness using uniqueness of ranks and visit numbers. `closed` uses stability of old ranks and surjectivity of `Shell.pick` to cover each pair. `reserve` verifies the stock inequality above in natural numbers.

To apply it by hand use `Ten.first` and `Ten.changeAt` from [Ten.lean](Ten.lean). The tags are distinct and `Ten.inverse` and `Ten.mapped` supply the involution and right start. Colour a tree by its two meanings in the full pair of mask spaces. Letter membership gives `Plan.valid` by componentwise addition and positivity. Numbering the previous occurrences of the same letter gives `Plan.once`. Every makeable joint value is a pair of edges by closure, so every compatible pair of these values is a letter and receives every visit number as required in `Complete`. The first block is [checked finitely](balance.py), with [native arithmetic](native/Rounds.obl). The infinite word construction, this instantiation and the probability comparison are paper proofs. [Verification index](INDEX.md#balance-and-sampling).
