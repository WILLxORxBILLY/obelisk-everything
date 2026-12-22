# B. Hierarchical growth: cone or horn?

Agent-written, 2026-11-07. Read-only; no repo touched. Claims marked "verified live" (checked today) or "from memory".

## The deciding property

Growth is exponential when each new element gets its own fresh children that touch nothing else. A tree with b children per node has b^d nodes at depth d. Growth is polynomial when new elements must sit next to elements already there, in a space of fixed dimension D: a ball of radius r holds about r^D. So: unbounded independent branching gives a horn; finite dimension plus bounded local expansion gives a cone. (Wikipedia "Growth rate (group theory)": Z^d has polynomial growth of order d; free groups of rank 2 or more grow exponentially. Verified live.)

## 1. Trees and branching processes

- Galton-Watson: from one ancestor, expected size of generation n is m^n, m the mean offspring count. Exponential when m > 1. (Powell, Durham lecture notes, Lemma 2.2. Verified live; formula itself from memory, snippet truncated.)
- Rivers: Horton's bifurcation ratio, stream count of one Strahler order over the next, lies between 3 and 5 in real networks. (Gupta and Mesa, NPG 2014 preprint. Verified live.) Tokunaga: side branches of order i joining an order-j stream fall off exponentially in j minus i. (Kovchegov and Zaliapin, arXiv 1905.02629. Verified live.) Both are geometric in order.
- Organizations: Graicunas, "Relationship in Organization", 1933, counts relationships as n(2^(n-1) + n - 1): 44 for 4 subordinates, 1,080 for 8, about 524,000 for 16. (DTIC AD0642234; nickols.us reprint. Verified live.) Headcount with constant span s is s^level. (Arithmetic.) Simon, "The Architecture of Complexity", 1962, defines span as the number of subsystems under each element. (Agre endnotes and hosted PDF. Verified live.)

## 2. Balls in graphs and groups

- Gromov, 1981: a finitely generated group has polynomial growth if and only if it has a nilpotent subgroup of finite index. Degree given by Bass-Guivarc'h: d(G) = sum of k times rank(G_k / G_k+1). (Wikipedia, Gromov's theorem. Verified live.)
- Grigorchuk's group, built 1980, shown of intermediate growth 1984: above every polynomial, below every exponential. (Bartholdi, Grigorchuk, Sunik, arXiv math/0510294. Verified live.)

Plain summary: polynomial means the structure is at large scale a finite-dimensional space; exponential means it opens new directions at every step.

## 3. Biology: branching in a bounded body

West, Brown and Enquist, Science 1997: a space-filling fractal network, n daughters per parent, so level k holds n^k branches; length ratio n^(-1/3) from volume filling; radius ratio n^(-1/2); terminal units invariant with body size. (n^k, n^(-1/3), volume filling, invariant terminals verified live via Price, Enquist, Savage, PNAS 2007, PMC1941814. The n^(-1/2) label from memory.)

Lesson: count per level is exponential in level, but a finite body allows only logarithmically many levels in mass. Against mass the exponential reads as a power law (the 3/4). A bounded space turns a horn into a power law by capping depth, not by changing the branching rule.

## 4. Types versus tokens

Heaps' law: distinct types V = K N^beta in tokens N, beta typically 0.4 to 0.6, sublinear. (arXiv 2607.23273. Verified live; English estimates vary, one note gives 0.67 to 0.75.) Derived from Zipf as beta = 1/alpha. (arXiv 2512.13491. Verified live.)

Bearing: if representations are tokens (acts), N is the raw branching count, exponential. If they are types (distinct rules or kinds), N_types is about (b^d)^beta = b^(beta d). Still exponential in depth, at the slower rate beta times lambda. Types slow the horn; they do not make a cone.

## 5. Deduction from a finite axiom set

- Proof search is a tree with branching b and goal depth D, cost about b^D. (arXiv 2604.06107. Verified live.) Plaisted 1994: common first-order strategies give exponential search spaces even on simple clause sets. (MPI-I-94-233. Verified live.)
- Boolean formulas of size n over k variables number k^n times a Catalan number; Catalan numbers grow like 4^n / n^(3/2). (Zaionc et al.; Genitrini et al. Verified live.)
- Chaitin: an N-bit axiom system cannot exhibit any object of complexity above N plus a constant. (Chaitin, arXiv chao-dyn/9407010; Calude and Jurgensen, math/0408144. Verified live.) Read the other way: a short axiom leaves nearly all 2^n strings of length n consistent with it, so consistent material facts grow exponentially while the axiom stays short.

## 6. Conclusion

By the mathematics, descent from one positing to its instantiations is exponential. Rule-to-instance is a tree relation: each case spawns its own sub-cases and nothing forces cases to share neighbors. Horn, with lambda = ln b.

It is polynomial only if instances are forced into a finite-dimensional space with bounded local density, the lattice side of Gromov's dichotomy. In the cube that constraint comes from the wall, not the rule.

Geometry of the bound. Let each distinct fact take a cell of area a in the unit square, so area is a N and r = sqrt(a N / pi). With N(d) = N(0) e^(lambda d), d measured down from the apex:

- First wall contact, r = 1/2: N = pi / (4a), at d_wall = (1/lambda) ln( pi / (4 a N(0)) ).
- Full plane, N = 1/a: d_full = (1/lambda) ln( 1 / (a N(0)) ).

Horn to d_wall, clipped horn to d_full, cylinder (square prism) below. Example: b = 4, a N(0) = 1/1000 gives d_full about 5 levels. (Arithmetic.)
