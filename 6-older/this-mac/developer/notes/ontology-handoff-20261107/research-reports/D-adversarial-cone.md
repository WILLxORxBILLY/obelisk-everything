# D. The adversarial case for the cone (agent-written, 2026-11-07)

Task: argue that N(y), the count of distinct facts representing the axiom at depth y, grows as a power of depth (cone), not exponentially (horn), or that the question is ill-posed. "Verified live" means fetched today; "from memory" means not.

## 1. Distinct items grow sublinearly

Heaps' law: distinct words in a text of n words number V = K n^beta, beta about 0.4 to 0.6 for English (Wikipedia, "Heaps' law", verified live). Tria, Loreto, Servedio and Strogatz, "The dynamics of correlated novelties", Sci Rep 2014: a Polya-urn model with an expanding "adjacent possible" predicts Heaps' law for the rate of novelties and Zipf's law for their distribution, confirmed on Wikipedia edits, tags, texts and music listens (OpenAlex abstract, verified live). Wherever representations are new types drawn from a growing space, growth is a power law with exponent below one.

Where this fails: Heaps' law is growth in time against total activity, not growth across levels at one time. The horn claim is about the cross-section profile. The analogy holds only if depth tracks accumulated elaboration.

## 2. Law accumulates near-linearly, and the bottom count is scope

RegData U.S. 4.0 User's Guide (McLaughlin, Nelson, Powers, Warlick, 2021): CFR restrictions were 409,520 in 1970 and 1,082,486 in 2020 (verified live). That is 2.6x in 50 years; two points fit a line and a 1.9 percent exponential equally, but the full series is usually drawn as near-linear with a flat 1990s (from memory). Katz, Coupette, Beckedorf and Hartung, "Complex societies and the growth of the law", Sci Rep 2020: US federal statute tokens grew 51 percent 1994 to 2018, structural elements 83 percent, US Code chapters 2000 to 2723, "an average growth of 30 Chapters per year"; topic clusters "grow linearly with respect to their size" (arXiv HTML, verified live).

Scope: Bettencourt, Lobo, Helbing, Kuhnert and West, PNAS 2007: socioeconomic quantities scale with city population as N^1.2, infrastructure as N^0.8 (OpenAlex abstract, verified live). Woodward separates invariance under intervention from how widely a generalization holds; "invariance comes in degrees" (de Regt's NDPR review of Making Things Happen, verified live); his 2000 BJPS paper has a section "Invariance, qualitative predicates and scope" (title seen in search; text not fetched; the independence claim is from memory). If scope is barred from the geometry, a bottom count that grows with population and years must be divided out before any shape is read from it.

## 3. Spatial embedding caps growth at a power

Balls in Z^d grow as r^d; a finitely generated group has polynomial growth exactly when it is virtually nilpotent; free groups, pure branching, grow exponentially (Wikipedia, "Growth rate (group theory)", verified live). Anything laid out in finite-dimensional space at bounded density has N(r) at most C r^d. If depth from the apex is a real distance, the cross-section is polynomial.

Where this fails: West, Brown and Enquist, Science 1997, derive quarter-power scaling from a space-filling fractal network with size-invariant terminal units and minimised energy (OpenAlex abstract, verified live). But branches per level in their network still grow geometrically; the power law is in whole-organism quantities, not count per level. The spatial cap binds the total N, not the per-level profile, unless depth is itself a metric distance.

## 4. Only types belong in N

Peirce: twenty occurrences of "the" on a page are twenty tokens of one type (SEP, "Types and Tokens", verified live). Acts of compliance are tokens; their number is population times time, which is scope. Type counts by document tier at one time: 1 constitution; 54 US Code titles (Law Revision Counsel guide, verified live); about 2,700 chapters (Katz et al., verified live); about 53,600 sections (community tracker, verified live, unofficial); about 1.08 million CFR restrictions (RegData, verified live). Successive ratios: roughly 54, 50, 20, 20. A horn needs a constant or rising ratio. A falling ratio is sub-exponential. The data lean toward falling, but these tiers are document levels, not the y coordinate.

## 5. Well-posedness

y is continuous; levels are discrete; the model gives no binning rule. "Represents the axiom" has no identity criterion; Searle's "X counts as Y" (The Construction of Social Reality, 1995, from memory) says when a status exists, not when two statuses are one. The cube is bounded, so every growth law saturates; a cone and a clipped horn coincide on a short interval. Stumpf and Porter, Science 2012: "Most reported power laws lack statistical support and mechanistic backing" (OpenAlex abstract, verified live). Clauset, Shalizi and Newman 2009 demand likelihood comparison against alternatives, not a straight line by eye (from memory).

## 6. Verdict

Strong: measured growth of law is near-linear in time; distinct-item growth in every studied domain is a power law below one; bottom-level counts scale with population, which the ontology excludes. Weak: all of this measures growth in time or population, not the profile across depth; the spatial cap binds the total, not the profile.

Decisive test: one polity, one date. Count types only, at three or more levels spanning two orders of magnitude in N. Divide by population to strip scope. Compute ratios N(k+1)/N(k). Constant: horn. Falling, with log N straight against log k: cone. Repeat across polities of different size; if the bottom ratio moves with population, it was scope.

Note: Woodward 2000 full text was not fetched (Firecrawl out of daily credits).
