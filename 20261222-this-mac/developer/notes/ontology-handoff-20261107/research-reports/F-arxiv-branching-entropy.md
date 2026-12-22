# F. arXiv check of the horn argument (branching and entropy)

Agent-written, 2026-11-07. Sources: arXiv only, via alphaXiv, OpenAlex (arXiv filter) and arXiv abstract pages. Firecrawl was out of credits. "Abstract" means I read the abstract page only. "Full text, parts" means I read sections of the extracted text, not all of it.

## 1. Growth of groups and graphs: confirmed, with a qualification

What decides polynomial versus exponential, in plain terms: whether the generators commute enough. Gromov's theorem says a group has polynomial growth exactly when it is virtually nilpotent, built from a few layers of commuting pieces, so a ball of radius n holds about n^d elements. Kleiner (arXiv 0710.4593, abstract) proves it without Lie-group machinery. Shalom and Tao (arXiv 0910.4148, abstract) sharpen it: a polynomial bound at one large radius already forces virtual nilpotency.

Qualification. For groups the dichotomy is not exhaustive. Grigorchuk's survey (arXiv 1111.0512, abstract) covers intermediate growth, faster than any polynomial and slower than any exponential. Bartholdi, Grigorchuk and Sunik (arXiv math/0510294, abstract) introduce branch groups on rooted trees, where those examples live. So the horn argument should not lean on "Gromov's dichotomy." It does not need to. A rooted tree with b >= 2 children at every node has N = b^d by counting alone.

Hierarchical social networks: Deppman (arXiv 2507.13849, abstract) models layers from about 5 growing by a fixed factor to about 150. Tandon et al. (arXiv 2507.11159, abstract) report self-similar scaling of hierarchical communities and claim entropy falls as the hierarchy deepens.

Sharpest citation: Shalom and Tao, arXiv 0910.4148.

## 2. Branching in bounded space: qualified

Kovchegov and Zaliapin (arXiv 1905.02629, full text, parts: sections 1 and 6.5) state the Horton law: N_K / N_(K+1) = R, so N_K is proportional to R^(-K), with R about 4.55 in their river example. That is exponential per level, exactly the horn. Allometric power laws do not come from the count per level. They come from the ratio of two geometric laws, for example branch number against branch length, each with its own Horton exponent. Their critical Tokunaga model (arXiv 2106.02991, abstract) derives Horton laws, Hack's law and power-law link distributions from one parameter. Dodds, Rothman and Weitz (arXiv physics/0007096, abstract) find the data do not clearly favour 3/4 over 2/3 and call the network derivations unconvincing.

Does the bounded cube behave like the bounded body? Only partly. The body argument needs a space-filling tree, invariant terminal units, and a volume that scales with mass. The cube supplies only a bound, which turns a horn into a prism but does not produce a power law. A power law appears only when N(d) is plotted against another quantity that also scales geometrically with depth.

Sharpest citation: Kovchegov and Zaliapin, arXiv 1905.02629.

## 3. Entropy of rules: confirmed, with two qualifications

Topological entropy is the limit of log p(n) / n, so polynomial complexity gives zero entropy by definition. Espinoza (arXiv 2305.03096, abstract) treats linear complexity as the heart of zero-entropy symbolic dynamics. Greenfeld, Moreira and Zelmanov (arXiv 2408.03403, abstract) prove that every non-decreasing submultiplicative function growing at least linearly is the complexity function of some subshift.

Qualification one: zero entropy is wider than polynomial. It covers every subexponential rate, including stretched exponentials. "Polynomial means zero entropy" is true; the converse is false. A rule with zero entropy rate can still have a super-polynomial N(d).

Qualification two: counting types may land in that middle. Debowski (arXiv 2512.13491, abstract) derives Heaps' law from Zipf's law and Hilberg's hypothesis from Heaps' law: block entropy grows like n^beta, sublinear, with a possibly vanishing entropy rate. So a Heaps exponent beta < 1 is read on arXiv as sub-extensive entropy, not as a rescaled positive rate b^(beta d).

Kolmogorov counting: Shen (arXiv 2405.09304, abstract). Grammars: Wang (arXiv 2610.33111, abstract) shows word counts alone do not fix a grammar's class.

Sharpest citation: Greenfeld, Moreira and Zelmanov, arXiv 2408.03403.

## 4. The adjacent possible: growth in time, not depth

Tria, Loreto, Servedio and Strogatz (arXiv 1310.1953, full text, parts: abstract, main text, supplement 1.1 and 1.2) define D(N) as the number of distinct elements in a sequence of length N, and N equals the number of urn draws t. Growth is in time. Depth does not appear. Heaps' law with beta < 1 emerges when reinforcement rho beats triggering nu; growth is linear when triggering wins. Zipf and Heaps exponents are tied by beta = 1 / alpha.

A per-level re-reading would have to identify one draw with one new instance, and then it describes the count of types in the whole system over time, not N(d) at a fixed depth. Follow-ups stay in time: arXiv 1701.00994, 2401.10114, 2605.01821 (all abstract).

Sharpest citation: Tria et al., arXiv 1310.1953.

## 5. Maximum entropy in social systems: not found as saturation

Bialek et al. on flocks (arXiv 1107.0604, abstract) and Schneidman et al. on neurons (arXiv q-bio/0512013, abstract) fit the least-structured distribution consistent with pairwise correlations. Lee, Broedersz and Bialek (arXiv 1306.5004, abstract) do the same for the US Supreme Court and recover its tendency to unanimity. Mora and Bialek (arXiv 1012.2242, abstract) find these fitted models sit near criticality. All fix the number of bearers and describe the distribution over states at one level. None models growth across depth, and none reads a saturated hierarchy as a maximum-entropy state. The nearest thing is Kovchegov and Zaliapin, section 6.5: the entropy rate of trees sampled uniformly under a Horton constraint, as a function of R.

Sharpest citation: Lee, Broedersz and Bialek, arXiv 1306.5004.

## Summary

1 confirmed for trees, qualified for groups. 2 qualified: exponential per level confirmed, power laws need a second geometric scale. 3 confirmed, qualified: zero entropy is wider than polynomial, and Heaps points to sub-extensive entropy. 4 qualified: the model runs in time, not depth. 5 not found: no published model reads saturation as maximum entropy.
