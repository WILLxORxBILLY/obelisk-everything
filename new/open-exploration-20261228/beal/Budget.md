# One fewer request is impossible from five pairs onward

[Independent count theorem](Proof.md) · [Small sizes](Budget.py) · [Output](proof.log)

Under the [same choices](Experiment.md), **the smallest cap attaining the tail lower bound is 2m−1 for m=1,2,3,4 and 2m for every m≥5.** This lower bound permits arbitrary real probabilities and requires only domination. The upper bound matches the entire conditional law.

For m≤4, before 2m−1 requests the largest attainable mass at zero is below 0.419422 < C. For m=5 use the nonnegative statistic with values (431,435,0,371,371,371) in ascending j. Its expectation is at most 371 at every length 0 through 9. Domination would give at least C(866+371(1/21+1/315+1/9765))>371. [Budget.py](Budget.py) checks these inequalities without rounding.

For m≥6 write M=2^m, q=1/M, s=2/(1+q), a=(1−q)/2, b=(1−3q)/2 and N=2m−2. Put

    β=(a/b)^N/3,    D=β(1+q)/(1−q),    F(j)=2^j [1−β (−1)^(j−m)].

By Bernoulli's inequality (b/a)^N≥1−4(m−1)/(M−1)≥43/63, so β<1/2 and D<0.52. Hence F≤M up to m and F≥M beyond m. A dominating law moves just the tail mass to the first m+1 positions. Its expectation of F is at most the infinite law's expectation, which equals 2 by the product evaluations at 2 and −2.

But the two elementary modes from [the kernel](Proof.md) give

    Eₜ F = s + (M−s)[a^t − D(−b)^t].

This decreases separately on odd and even counts. For even counts use 1−a² > D(1−b²) and a≥b. At N and N+1 the two values coincide by the choice of D. This common minimum through N+1 is s+(M−s)a^N(a+b)/(1+b). The increment above s divided by 2−s equals

    (4/3)(1−q)^N(1−2q) ≥ (4/3)(1−2mq) > 1.

Thus every independent mixture supported through 2m−1 has expectation strictly above 2. The test would fail for a path-dependent stopping policy, since conditioning on such a count can bias the law of the actors.
