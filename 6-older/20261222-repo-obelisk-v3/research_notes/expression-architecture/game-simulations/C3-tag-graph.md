# C3. The graph that "share at least one tag" makes, and how pairs are drawn from it

Lane C3, fourth pass (BRIEF-4 with the BRIEF-2 contract). 2026-11-30.

Marks: no mark = read in full; `[abstract]`, `[secondary]` (known only through another source
read in full, named), `[partial]` (sections named were read, the rest not); `[derived]` = my own
arithmetic or proof, shown, with the script that checks it; `[mine]` = my setting-beside.

Scripts for every `[derived]` number (stdlib Python, run with `python3 -I`, seeds fixed):
`/private/tmp/claude-501/-Users-will-Developer-obelisk-v3/032cd83c-539a-41ea-96ac-75eff00f78d4/scratchpad/c3calc/calc.py`
(exact combinatorics) and `.../c3calc/sim.py` (one sampled population each, n = 300). The
scratchpad is temporary; the numbers below are the record.

## Read in full

| Source | URL | What was read |
|---|---|---|
| Frieze and Karoński, *Introduction to Random Graphs*, Ch. 10 "Intersection Graphs" (author PDF) | https://www.math.cmu.edu/~af1p/BOOK.pdf | §10.1 Binomial random intersection graphs (pp. 215–225), §10.3 exercises on G(n,m,p), §10.4 Notes on all intersection-graph models (pp. 235–238). §10.2 (geometric graphs) skimmed only. |
| Rybarczyk (2011), "Equivalence of a random intersection graph and G(n,p)", *Random Struct. Alg.* 38 | https://arxiv.org/abs/0910.5311 | Abstract and §1 Introduction (statement of Fill–Scheinerman–Singer-Cohen's theorem and conjecture). `[partial]` for the proofs. |
| Bloznelis (2013), "Degree and clustering coefficient in sparse random intersection graphs", *Ann. Appl. Probab.* 23(3) | https://arxiv.org/abs/1303.3388 | §1, §2.1 (degree), §2.2 (clustering) to Lemma 3. `[partial]`: §3 proofs and passive-graph section not read. |
| Newman (2001), "Who is the best connected scientist? A study of scientific coauthorship networks" (arXiv preprint later split into *Phys. Rev. E* 64, 016131 and 016132, "Scientific collaboration networks I and II") | https://arxiv.org/abs/cond-mat/0011144 | Abstract, §I, §V "Weighted collaboration networks" (the weighting that appears in paper II). Other sections skimmed. |
| Lieberman, Hauert, Nowak (2005), "Evolutionary dynamics on graphs", *Nature* 433:312–316 — manuscript version | https://legacy-www.math.harvard.edu/archive/153_fall_04/Additional_reading_material/evolutionary%20graph%20theory.pdf | Full main text, figure legends. This is a pre-print manuscript hosted on a course page; wording may differ from print. Supplementary material **not** read. |
| Hindersin and Traulsen (2015), "Most undirected random graphs are amplifiers of selection for Birth-death dynamics, but suppressors of selection for death-Birth dynamics", *PLoS Comput. Biol.* 11 | https://arxiv.org/abs/1504.03832 | Entire paper including Supporting Information proof. |
| Galanis, Göbel, Goldberg, Lapinskas, Richerby (2017), "Amplifiers for the Moran process", *J. ACM* 64 | https://arxiv.org/abs/1512.05632 | Abstract, §1.2 passage on the isothermal theorem, §8 "A clarification of the isothermal theorem". `[partial]` for the rest (95+ pages). |
| Angluin, Aspnes, Eisenstat, Ruppert (2007), "The computational power of population protocols", *Distrib. Comput.* 20 | https://arxiv.org/abs/cs/0608084 | Abstract, §1, §2.1, §4 (unified framework and fairness), §5.1 (two-way model). `[partial]` for the rest. |

Cited only: Riolo, Cohen and Axelrod (2001), read in full by lane G4 (`G4-tags-and-signals.md`, S1).

## Part I. What the sources say, in their terms

### I.1 Random intersection graphs: the exact models

**State space and construction (binomial model).** Frieze and Karoński §10.1: vertices
V = {1..n}, attribute set M = {1..m}; each S_k ⊆ M is formed "by selecting each element of M
independently with probability p"; "two vertices i and j are adjacent in G(n, m, p) if and only if
S_i ∩ S_j ≠ ∅" (p. 215). Equivalent generator: a bipartite random graph on (V, M); i and j are
joined "if and only if they share a common neighbor (in M)" (p. 216).

- Edge probability: "the probability that there is an edge {i, j} in G(n, m, p) equals
  1 − (1 − p²)^m ... however, in contrast with G_{n,p}, the edges do not occur independently of
  each other" (p. 216).
- Range of interest (asymptotic, n → ∞): empty w.h.p. if p = o((n√m)^{-1}); complete w.h.p. if
  p = ((2 log n + ω(n))/m)^{1/2}, ω(n) → ∞ (p. 216).

**Uniform and general models.** §10.4 Notes: in the uniform model "each S_k has fixed size r and
is randomly chosen from the set M", notation G(n, m, r), introduced by Eschenauer and Gligor and by
Godehardt and Jaworski (p. 236). General model G(n, m, P): "P(S_v = S) = P(|S|)/C(m,|S|)", i.e.
size drawn from P, then a uniform subset of that size; with overlap threshold, "if the edge is
inserted if |S_i ∩ S_j| ≥ s, s ≥ 1, the respective graph is denoted as G_s(n, m, P)" (p. 237).
Bloznelis (2013, §1) calls the threshold version the "active intersection graph": two subsets
"adjacent whenever they share at least s common elements"; size-s subsets are "joints" that
"serve as witnesses of established links". Inhomogeneous model: attribute i chosen with its own
p_i (Nikoletseas, Raptopoulos, Spirakis; p. 237).

**What is proved (all asymptotic in n, m → ∞; none applies to fixed m = 12).**

1. *Equivalence with G(n, p̂)* (Frieze–Karoński Thm 10.1, attributed to Rybarczyk and to Fill,
   Scheinerman, Singer-Cohen). Hypotheses: p = o(1/(n m^{1/3})), any graph property P,
   p̂ = 1 − exp(−m p² (1−p)^{n−2}). Conclusion: P(G_{n,p̂} ∈ P) → a iff P(G(n,m,p) ∈ P) → a.
   Mechanism in the proof: w.h.p. no attribute has more than two holders, "P(∃w ∈ M ... s.t.
   deg(w) > 2) ≤ m C(n,3) p³ = o(1)" (p. 219). Rybarczyk's introduction states the original
   theorem: "for m = ⌊n^α⌋ and α > 6 graphs G(n, p̂) and G(n,m,p) have asymptotically the same
   properties", with the conjecture for 3 ≤ α ≤ 6 that she proves (arXiv 0910.5311, §1). The
   original Fill–Scheinerman–Singer-Cohen (2000) paper: `[secondary]` via these two.
2. *Monotone properties* (Thm 10.4, Rybarczyk): m = n^α, α ≥ 3, sandwich G_{n,(1±ε)p̂}.
3. *Small subgraphs* (Thm 10.5, Karoński–Scheinerman–Singer-Cohen 1999): for fixed H and
   m p² → 0, P(H ⊆ G(n,m,p)) → 0 or 1 as p/τ(H) → 0 or ∞, τ defined through clique covers of H.
   Corollary 10.6: for K_h, the threshold switches at α₀ = 2h/(h−1) between the cover "one
   attribute shared by all h" and "one attribute per edge". The 1999 paper itself: `[secondary]`.
4. *Connectivity, uniform model* (Notes, Rybarczyk): if r² n/m = log n + ω(n) then "similarly as
   in G_{n,p}" disconnected/connected w.h.p. as ω → −∞/+∞, P(connected) → e^{−e^{−c}} when
   ω → c (p. 236). Giant component threshold r(r−1)n/m ≈ c, c = 1 (p. 236).
5. *Degree* (Bloznelis Thm 2.1, active graph, s = O(1), sparse regime |D_i| = O_P(m^{1/2}
   n^{−1/(2s)})): degree of a typical vertex → a Poisson mixture, P(d = k) → (k!)^{−1}
   E((Zμ)^k e^{−Zμ}); "the more variable is the sequence of realized values X_1, ..., X_n, the
   more irregular is the sequence of vertex degrees".
6. *Clustering* (Bloznelis Lemma 2–3): clustering is defined as α = P(v′ ∼ v″ | v′ ∼ v, v″ ∼ v).
   For uniform set size x, with (x−s)² = o(m−x), α_s(m, δ_x) = C(x,s)^{−1} + o(1); in general
   α = a₁/a₂ + o(1), a_k = E C(X,s)^k (the displayed formula is partly garbled in my text
   extraction; the δ_x case is the a₁/a₂ case). Interpretation in the paper: "the clustering
   coefficient is nonvanishing whenever the sizes of random sets are stochastically bounded".

**Measured results / cost / failure modes.** These are theorems; no simulations or costs are
reported in the parts read. Documented limits: Bloznelis Example 2 shows the degree limit "may
fail when s = s_m grows to infinity 'sufficiently fast'".

### I.2 Bipartite (affiliation) view and weighted projection

The generator above is the bipartite graph expression–tag; the meeting graph is its one-mode
projection. Newman (§V) weights a projected tie by shared affiliations, discounted by their size:
"w_ij = Σ_k δ_i^k δ_j^k / (n_k − 1)", n_k the number of coauthors of paper k, single-author papers
excluded. Rationale, hedged in his own words: it "is obviously only a rough approximation ...
in the absence of other data, it is the obvious first approximation to make". Property:
Σ_{j≠i} w_ij = Σ_k δ_i^k, "just equal to the number of papers they have coauthored with others"
(eq. 5). Bloznelis (§1) cites Newman et al. for the point that "the clustering property of some
social networks could be explained by the presence of such a bipartite graph structure".

### I.3 Evolutionary graphs: the update order and the isothermal condition

**State space.** A graph on N vertices with weights W = [w_ij]; each vertex holds one of two
types (fitness 1 or r). State = subset of mutant vertices (2^N states; Hindersin–Traulsen,
Methods).

**Transitions.** Lieberman et al.: "an individual i is chosen for reproduction with a probability
proportional to its fitness. The resulting offspring will occupy vertex j with probability w_ij",
W row-stochastic. Hindersin–Traulsen name the two orders:
- Birth-death (Bd): chosen "from the whole population with a probability proportional to its
  fitness ... places its offspring randomly in one of its neighboring nodes. Thus, selection is
  global." Weights 1/k_i on outgoing links.
- death-Birth (dB): "a random individual is chosen to die. One of its neighbors is selected with a
  probability proportional to its fitness ... Thus, selection is local." Normalised over incoming
  links.

**Proved.**
- Well-mixed reference differs by order (HT eqs. 3, 5, no self-replacement):
  φ_Bd = (1 − 1/r)/(1 − 1/r^N), φ_dB = ((N−1)/N)·(1 − 1/r)/(1 − 1/r^{N−1}). "dB is a suppressor
  of selection compared to Bd" (Fig. 1 legend).
- Isothermal theorem (Lieberman, main text): temperature T_j = Σ_i w_ij; the main text states
  "an evolutionary graph has fixation probability ρ₁ if and only if all vertices have the same
  temperature", equivalently W doubly stochastic. **Correction:** Galanis et al. §8 prove
  "There is an evolutionary graph that is not isothermal, but has fixation probability
  ρ_reg(r, n)" (Prop. 12, a 3-vertex weighted example), and say the belief "seems to have come
  from an informal statement ... in the main body" while "the formal statement in the
  supplementary material ... is correct". Forward direction: "all n-vertex connected isothermal
  graphs do have fixation probability ρ_reg(r, n)". They also record (citing Broom and Rychtář)
  that an undirected graph with w_uv = 1/d⁺(u) "is isothermal if and only if it is regular".
  A 2024 preprint (arXiv 2403.12598) `[abstract]` argues the theorem "has never been proven
  completely" because the projected process "does not need to be Markovian", and gives a
  martingale proof of a more general version.
- Isothermal result does not hold for dB: HT, "the isothermal theorem does not hold for dB",
  citing Kaveh, Komarova, Kohandel 2015 `[secondary]`. For the cycle under dB:
  φ°_dB − φ^M_dB = −r²(r−1)²/(4(r²+r+1)(3r²+2r+3)) at N = 4, and φ^M_dB > φ°_dB for all r ≠ 1,
  all N (SI proof): the cycle under dB is "neither an amplifier nor a suppressor".
- Lieberman et al. (main text): one-rooted graphs give fixation 1/N for all r; multi-rooted give
  0; star amplifies r to r² for large N; "circulation" (equal in- and out-weight sums under an
  edge-chosen-by-weight-times-fitness rule) iff ρ₁; for games, "the general question of whether
  a population on a graph is vulnerable to invasion under frequency-dependent selection is
  NP-hard" (proof in supplement, not read).

**Measured (HT).** Set-up: Erdős–Rényi G(N, p), N = 4, 10, 14, undirected and directed (500
graphs in Fig. 4); a single mutant on a uniform random node; exact fixation probabilities from
the absorbing chain's fundamental matrix (I − Q)^{−1}R at r ∈ {0.75, 1, 1.25, 1.5, 1.75}.
Result: under Bd "the vast majority of graphs are amplifiers"; under dB "Up to size 14, we have
not found a single amplifier with our procedure". Hedge kept: "as most graphs have fixation
probabilities close to the well-mixed case ... these effects may not be particularly strong".
Cost: "in our case of N = 14, we consider a matrix of ≈ 2.7·10^8 entries"; state count up to
2^N. Failure modes stated: misclassification possible because only five r values are used;
"the fixation probability could in principle have different asymptotics for large r". In games
(cited, not shown): "the Bd update cannot promote cooperation, whereas the dB update can", and
mixing in "a minimum of dB updating" makes the result resemble pure dB (Zukewich et al.,
`[secondary]`). Lieberman: simulations "based on 10^4 − 10^6 runs" (Fig. 4 legend).

### I.4 Scheduling pairs: population protocols and fairness

**State space and transition** (Angluin et al. §5.1): finite state set Q; "δ : Q × Q → Q × Q, a
joint transition function"; configuration = multiset Pop(Q). Agents are anonymous: "it is
impossible for them to adopt distinct identities". Pairs are "chosen by an adversary".

**Fairness** (§4): "An execution c₀, c₁, ... is fair if for all c′ ∈ C, either there exist
infinitely many j such that c_j → c′ or there exists j such that c_j = c′" — paraphrase of the
garbled extraction; their gloss: it "implies that a global configuration that is infinitely often
reachable in a fair execution must occur infinitely often". It is "an attempt to capture useful
probability 1 properties in a probability-free model". §15 shows a weaker local fairness
"severely limits the power of the model".

**Random scheduler** (§2.1): in probabilistic population protocols "a uniform random choice of
pairs to interact replaces the fairness condition"; every semilinear predicate in "an expected
O(n² log n) interactions". On restricted interaction graphs: "the all-pairs interaction graph has
the least computational power, in the sense that it may be simulated in any other connected
interaction graph" (summarising Angluin et al. 2004/2006, `[secondary]`).

**Pairings per generation in a tag model** (Riolo et al., cited only, via G4): the cooperation
result changes between 2 and 3 pairings per generation (G4 note, S1).

### I.5 Arithmetic for twelve tags `[derived]`

All numbers below are mine; sources' theorems above are asymptotic and say nothing about m = 12.

**Two independent uniform k-subsets of 12 tags.** P(disjoint) = C(12−k, k)/C(12, k).

| k | P(share ≥ 1 tag) | expected degree, n = 100 | n = 1000 |
|---|---|---|---|
| 1 | 1/12 = 0.083 | 8.3 | 83 |
| 2 | 7/22 = 0.318 | 31.5 | 318 |
| 3 | 34/55 = 0.618 | 61.2 | 618 |
| 4 | 85/99 = 0.859 | 85.0 | 858 |
| 5 | 257/264 = 0.973 | — | — |
| 6 | 923/924 = 0.9989 | — | — |
| ≥ 7 | 1 (two 7-subsets of 12 must meet) | n − 1 | n − 1 |

Mixed sizes k₁, k₂: P = 1 − C(12−k₁, k₂)/C(12, k₂); e.g. (1,6) 0.50, (2,4) 0.58, (3,6) 0.91.

**Sizes drawn at random.** k uniform on {1..12}, independent: P(meet) = 0.887. k uniform on
{1..4}: 0.433. Binomial (each tag independently with probability p): P(meet) = 1 − (1 − p²)^12;
P(empty set, meets no one) = (1 − p)^12; E|S| = 12p:

| p | P(meet) | P(empty) | E|S| |
|---|---|---|---|
| 0.05 | 0.030 | 0.540 | 0.6 |
| 0.10 | 0.114 | 0.282 | 1.2 |
| 1/6 | 0.287 | 0.112 | 2.0 |
| 0.25 | 0.539 | 0.032 | 3.0 |
| 1/3 | 0.757 | 0.008 | 4.0 |
| 0.5 | 0.968 | 0.0002 | 6.0 |

**Degree law.** For fixed k and independent uniform k-subsets, the degree of a given vertex is
exactly Binomial(n − 1, q), q from the table (others are independent given S_v, and q does not
depend on S_v by symmetry). Relative spread sd/mean = √((1−q)/((n−1)q)): k = 3: 0.079 at
n = 100, 0.025 at n = 1000. So the graph is near-regular for fixed k, and not regular when sizes
vary: in one sample (n = 300) degree sd was 37 (k ~ U{1..12}), 34 (k ~ U{1..3}), 57 (binomial
p = 0.25, with 7 isolated empty-set vertices).

**Structure that holds for every n (deterministic).**
- The meeting graph is the union of at most 12 cliques, one per tag (the holders of tag t form a
  clique). So its edge clique cover number is ≤ 12.
- Any set of pairwise non-meeting expressions with non-empty tag sets has size ≤ 12 (pairwise
  disjoint non-empty subsets of 12 tags). Independence number α(G) ≤ 12.
- k = 1 for all: the graph is a disjoint union of ≤ 12 complete graphs; every meeting has overlap
  exactly 1.
- Diameter of a connected component ≤ 23: on a shortest path v₀…v_L a tag cannot sit in v_i and
  v_j with j ≥ i + 2 (that would be a shortcut), so each tag lies on at most 2 path vertices;
  each vertex carries ≥ 1 tag, so L + 1 ≤ 24. (Loose bound.)
- Isolation: for fixed k, P(vertex isolated) = (1 − q)^{n−1}: k = 2, n = 100: 3.4·10^{−17}.
  With binomial sizes, empty sets are isolated with probability (1−p)^12 each.

**Clustering, exact** (fix S_v, enumerate all pairs of neighbours' k-sets): P(i ∼ j | i ∼ v,
j ∼ v) for k = 1..6: 1.000, 0.592, 0.673, 0.862, 0.974, 0.999, against unconditional q of 0.083,
0.318, 0.618, 0.859, 0.974, 0.999. Clustering exceeds density only for k ≤ 3; for k ≥ 4 the
graph is close to complete and the two coincide.

**How much "share at least one" restricts.** Density = P(meet). With 3 tags each, 38% of pairs
cannot meet; with 4, 14%; with 5, 3%; with 7 or more, none. With sizes uniform over 1..12, 11%.

**Restrictions that make the graph sparser, with their properties** (reported, not chosen):
- *Overlap ≥ t* (the G_s / "active" model of §I.1). Fixed k, P(|S∩T| ≥ t):
  k = 3: t=1 0.618, t=2 0.127, t=3 0.0045; k = 4: 0.859, 0.406, 0.067, 0.002;
  k = 6: 0.999, 0.960, 0.717, 0.284, 0.040, 0.001. The graph is then a union of ≤ C(12, t)
  cliques (one per shared t-subset, Bloznelis's "joints"); the ≤ 12 independence bound no longer
  holds.
- *Jaccard ≥ 1/2* (|S∩T|/|S∪T|): k = 1..6 → 0.083, 0.015, 0.127, 0.067, 0.046, 0.284; not
  monotone in k because the admissible overlap jumps in integer steps.
- *Meeting probability increasing in overlap* (e.g. f(o) = 1 − (1 − ρ)^o, or Newman-style weight
  Σ_{t ∈ S∩T} 1/(n_t − 1)): the support graph is unchanged; only the sampling law over it
  changes. Under Newman's weight, a tag held by many expressions contributes little to each pair.
- *Small tag sets*: k = 1 gives 12 isolated cliques; binomial p ≤ 0.1 gives density ≤ 0.11 but
  ≥ 28% empty sets that meet no one.

### I.6 Drawing a meeting pair `[derived]` except where cited

Let G be the meeting graph, d_v degrees, E the edge count.

| Rule | P(pair {u,v}) | Note |
|---|---|---|
| E1 uniform over edges | 1/E | each vertex takes part at rate ∝ d_v |
| V1 uniform vertex, then uniform neighbour | (1/n)(1/d_u + 1/d_v) | each vertex initiates at rate 1/n; neighbour biased to high degree |
| T1 uniform tag (held by ≥ 2), then uniform pair of its holders | (1/12′) Σ_{t∈S_u∩S_v} 1/C(n_t, 2) | 12′ = number of such tags; pairs with large overlap and rare tags favoured |
| W uniform over pairs weighted by f(|S_u ∩ S_v|) | f(o_uv)/Σ f | E1 is f ≡ 1 on o ≥ 1 |

Measured in one sample each (n = 300, `sim.py`): mean tag-set size of an edge endpoint exceeds
the vertex mean (k ~ U{1..12}: 7.05 vs 6.64; k ~ U{1..3}: 2.27 vs 1.98; binomial 0.25: 3.57 vs
3.06) — the friendship-paradox form E[d²]/E[d] > E[d] (273.5 vs 268.3; 104.2 vs 91.5; 184.0
vs 164.0). Overlap distribution of the drawn pair differs by rule: binomial 0.25, overlap 1 is
66.9% of pairs under E1 and 47.6% under T1; overlap 2 is 26.1% vs 36.6%.

Under Bd with w_ij = 1/d_i on this graph, temperatures T_j = Σ_{i∼j} 1/d_i averaged 1 with sd
0.16, 0.38, 0.34 in the three samples: not isothermal, as expected from Galanis et al.'s
"isothermal iff regular" for undirected graphs with these weights. These are Moran-on-graph
statements about two-type replacement; they are reported here only as the cited conditions.

### I.7 Implementation `[derived]`

- *Representation.* A tag set is a 12-bit mask (4096 possible sets). Meeting test: `a & b != 0`;
  overlap: popcount(a & b); Jaccard: popcount(a&b)/popcount(a|b). O(1) each.
- *Counts by type.* c[a] = number of expressions with mask a. All structure depends only on c.
- *Degrees in O(12·4096 + n).* Let Z[x] = Σ_{a ⊆ x} c[a] (subset-sum, "zeta" transform:
  for each tag i, for each x with bit i, Z[x] += Z[x ^ (1<<i)]). Then for non-empty S_v,
  d_v = n − 1 − Z[M \ S_v]. Edge count E = ½ Σ_a c[a]·(n − 1 − Z[~a]) over non-empty a. Checked
  against brute force on three samples; n = 100,000 expressions: 0.01 s in pure Python for the
  transform.
- *Insertion / tag change.* Adding mask b: c[b] += 1 and Z[x] += 1 for the 2^{12−|b|} supersets
  x of b; changing an expression's tags is a delete plus an insert. Total ≤ 4096 updates.
- *Inverted index.* L_t = list of holders of tag t. Neighbours of v = ∪_{t∈S_v} L_t. Uniform
  neighbour without enumerating the union: pick t ∈ S_v with probability ∝ |L_t| − 1, pick u
  uniform in L_t \ {v}, accept with probability 1/|S_u ∩ S_v|; accepted u is uniform over
  neighbours (each u is proposed once per shared tag). Uniform edge: pick v with probability
  ∝ d_v, then uniform neighbour. Or: draw uniform pairs and reject non-meeting ones; expected
  draws = 1/density (1.6 at k = 3, 1.0 at k ≥ 7).
- *Enumeration of eligible pairs.* Σ_{a≠b, a&b≠0} c[a]c[b]/2 + Σ_{a≠0} C(c[a], 2): O(4096²)
  ≈ 1.7·10^7 mask pairs once, independent of n; listing them explicitly is O(E) ≤ O(n²).

## Part II. Beside his words

- "the rule is that nothing moves without at least one change in tag configuration" — `[mine]`
  In the bitmask form a tag configuration is the count vector c over 4096 masks; a change of one
  expression's tags is one delete plus one insert, costing ≤ 4096 updates to Z (§I.7).
- "Two expressions meet when they share at least one tag" (BRIEF-4's wording of his rule) — `[mine]`
  Beside it: this is the s = 1 intersection graph of Frieze–Karoński §10.1/§10.4 with m = 12
  fixed; the asymptotic theorems of §I.1 assume m → ∞. The finite facts: union of ≤ 12 cliques,
  at most 12 pairwise non-meeting expressions, density 0.318/0.618/0.859/1 for 2/3/4/≥7 tags
  each (§I.5).
- "they always stay two" — `[mine]` Beside it: in every model read here the pair's two vertices
  remain two vertices; Lieberman's and HT's update replaces a vertex's type, not the vertex; in
  population protocols δ maps a pair of states to a pair of states.
- "importantly i want this to be treated like a markov process" — `[mine]` Beside it: HT compute
  fixation from the absorbing chain (I − Q)^{−1}R over 2^N states; the 2024 preprint
  (`[abstract]`) notes the projection to mutant counts "does not need to be Markovian"; the
  pair-drawing rule of §I.6 is part of the one-step kernel, and E1, V1, T1 give different
  kernels on the same graph.
- "expressions don't impose their adjudication on other expressions" — `[mine]` Beside it:
  Bd and dB differ in who is chosen first: in Bd the chosen individual's offspring displaces a
  neighbour; in dB the vacated vertex draws from its neighbours. HT show the same random-graph
  ensemble is mostly amplifiers under one and suppressors under the other.
- "tags are not a timely status. they are fundamental." — `[mine]` Beside it: in the
  intersection-graph literature the attribute sets are the generator and the graph is derived
  from them (Frieze–Karoński: the bipartite graph "is treated as a generator").

## Formal pieces for the specification `[mine]`

Each piece: definition or statement, hypotheses, source.

**D1 (tag configuration).** M = {0..11}. A population is a finite set X of expressions with
S : X → 2^M. Equivalently c : 2^M → ℕ, c(a) = |S^{-1}(a)|. Source: Frieze–Karoński §10.4
(general model G(n,m,P)) with m = 12.

**D2 (meeting graph, threshold s).** G_s(S) = (X, {{u,v} : u ≠ v, |S_u ∩ S_v| ≥ s}). His rule is
s = 1. Source: Frieze–Karoński p. 237; Bloznelis §2 ("active intersection graph").

**P1 (finite structure, s = 1, any n).** G_1 = ∪_{t∈M} K(L_t); edge clique cover ≤ 12;
α(G_1 restricted to non-empty S) ≤ 12; component diameter ≤ 23. Hypothesis: |M| = 12.
Source: `[derived]` §I.5.

**P2 (edge density, fixed size k).** For S_u, S_v independent uniform k-subsets,
P(u ∼ v) = 1 − C(12−k, k)/C(12, k); = 1 for k ≥ 7; degree ~ Binomial(n−1, q). For independent
Bernoulli(p) tags, P(u ∼ v) = 1 − (1 − p²)^12 (Frieze–Karoński p. 216, with m = 12).

**P3 (asymptotic equivalence, does not cover m = 12).** If p = o(1/(n m^{1/3})) then G(n,m,p)
and G(n, p̂), p̂ = 1 − exp(−m p²(1−p)^{n−2}), have the same limiting probabilities for every
graph property. Source: Frieze–Karoński Thm 10.1; Rybarczyk 2011.

**D3 (degree by zeta transform).** Z(x) = Σ_{a⊆x} c(a); for S_v ≠ ∅, d_v = |X| − 1 − Z(M \ S_v).
Source: `[derived]` §I.7.

**D4 (pair kernels).** On a graph G with edge set E:
E1: π(u,v) = 1/|E|; V1: π(u,v) = (1/n)(1/d_u + 1/d_v); T1: π(u,v) = (1/|M′|) Σ_{t∈S_u∩S_v}
1/C(|L_t|, 2), M′ = {t : |L_t| ≥ 2}; W_f: π(u,v) ∝ f(|S_u ∩ S_v|). Source: `[derived]`.
Property: E1 = V1 iff 1/d_u + 1/d_v takes the same value on every edge — true for regular G
(both then equal 2/(n d)), and also for biregular bipartite G such as a star, so "regular" is
sufficient, not necessary.

**D5 (weighted projection).** w_uv = Σ_{t∈M} 1[t∈S_u] 1[t∈S_v]/(|L_t| − 1); Σ_{v≠u} w_uv =
#{t ∈ S_u : |L_t| ≥ 2}. Source: Newman 2001 §V eqs. 4–5 (tags in the role of papers).

**D6 (update orders on a graph, two types, fitness f).** Bd: choose i with probability
f_i/Σf, then j ∼ i with probability w_ij. dB: choose j uniformly, then i ∼ j with probability
∝ f_i w_ij. Source: Hindersin–Traulsen, Methods; Lieberman et al.

**T1 (isothermal, forward direction).** Hypotheses: W row-stochastic, Bd update, graph
connected, Σ_i w_ij = 1 for all j (doubly stochastic). Conclusion: fixation probability of a
uniformly placed single mutant = (1 − 1/r)/(1 − 1/r^N). Converse false (Galanis et al.
Prop. 12). For undirected G with w_ij = 1/d_i, the hypothesis holds iff G is regular (Galanis
et al. §8, citing Broom–Rychtář). Not valid under dB (HT, citing Kaveh et al.). Completeness of
the original proof disputed (arXiv 2403.12598, `[abstract]`).

**T2 (update order).** Hypotheses: undirected Erdős–Rényi graphs, N ≤ 14, constant fitness,
single mutant at uniform node, no self-replacement, classification at r ∈ {0.75,…,1.75}.
Finding (numerical, not a theorem): Bd → almost all amplifiers; dB → no amplifier found. Exact
statement for the cycle under dB: φ^M_dB > φ°_dB for all r > 0, r ≠ 1, all N. Source: HT.

**D7 (fairness).** An execution is globally fair if every configuration reachable infinitely
often occurs infinitely often. A uniform random scheduler on pairs replaces this. Source:
Angluin et al. 2007 §4, §2.1.

## Looked for and not found

- Any result on random intersection graphs with a fixed, small attribute set (m = 12) and
  n → ∞; every theorem read takes m → ∞ with n.
- Karoński–Scheinerman–Singer-Cohen 1999 and Fill–Scheinerman–Singer-Cohen 2000 in open full
  text (OpenAlex: no OA copy).
- Bloznelis, Godehardt, Jaworski, Kurauskas, Rybarczyk 2015 survey (Springer chapter; no OA copy
  found).
- An open copy of the Lieberman et al. supplementary information.
- A source comparing edge-uniform vs vertex-then-neighbour pair sampling for game dynamics on
  intersection graphs specifically.

## Not read

- Karoński et al. 1999; Fill et al. 2000 (both `[secondary]` via Frieze–Karoński and Rybarczyk).
- The 2015 survey chapters (both "Models" and "Properties").
- Bloznelis, Jaworski, Kurauskas, "Assortativity and clustering of sparse random intersection
  graphs" (arXiv 1209.4675): downloaded, not read.
- Kaveh, Komarova, Kohandel 2015 (dB and the isothermal theorem): `[secondary]` via HT.
- Broom and Rychtář 2008: `[secondary]` via Galanis et al.
- Ohtsuki, Hauert, Lieberman, Nowak 2006 (b/c > k on graphs); Zukewich et al. 2013 (mixed Bd/dB):
  `[secondary]` via HT.
- Feld 1991 (friendship paradox): not read; the inequality E[d²]/E[d] ≥ E[d] is stated above as
  arithmetic.
- Angluin et al. 2004/2006 original population-protocol papers (`[secondary]` via the 2007
  paper).
- Riolo, Cohen, Axelrod 2001: not re-read here; cited through G4.
