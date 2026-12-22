# Emergent Mind pass: the case against the horn

Agent-written, 2026-11-07. Source: Emergent Mind API (arXiv index) only, 35 calls (25 searches, 10 lookups). Abstracts only; no full text read. Every paper below came from the API; citation counts are the API's.

## Theme 1. Sublinear growth of distinct items

- 1310.1953, The dynamics of correlated novelties, 2013, 220 cites. A Polya urn with triggering, where each novelty enlarges the space, gives Heaps' law in four human data sets. The adjacent possible expands, yet distinct types grow as a power, not an exponential.
- 1811.00612, Zipf's, Heaps' and Taylor's laws are determined by the expansion into the adjacent possible, 2018, 66 cites. Heaps' law follows from the expansion rule itself. The literature's own model of an expanding possibility space is a cone.
- 1002.3861, Zipf's law leads to Heaps' law, 2010, 149 cites. Heaps' law is a derivative of Zipf's law in finite systems. Any level with Zipf frequencies has sublinear type growth.
- 1212.2616, Languages cool as they expand, 2012, 233 cites. The need for new words falls as the corpus grows.

## Theme 2. Legal and regulatory corpora

- 1003.4146, A mathematical approach to the study of the United States Code, 2010, 71 cites. Models the Code as a hierarchical tree plus citation network across three snapshots. Reports growth in structure, interdependence and language over time; no per-level fan-out in the abstract.
- 2005.07646, Complex societies and the growth of the law, 2020, 55 cites. US and German statutes over 25 years; large expansion, driven by welfare and tax law. Growth in time, not by depth.
- 2101.11284, Measuring law over time, 2021, 38 cites. 1998 to 2019; the US system is increasingly regulations, Germany statutes. A time series, not a depth profile.
- 1501.05237, Network analysis in the legal domain (EU), 2015, 89 cites. Sixty years of EU legislation; complexity measured by references, not levels.
- 1204.3769, Ontogeny of the UDC, 2012, 15 cites. Main classes stable over the scheme's whole life; auxiliaries vastly more complex. Growth comes by adding modifiers at the bottom, not by widening every level.

No API paper reports counts per level for a legal hierarchy. The 54, 50, 20, 20 ratios in the brief appear in no abstract found.

## Theme 3. Depth versus span in real hierarchies

- 1403.3228, Fractal multi-level organisation of human groups in a virtual world, 2014, 63 cites. 400,000 players; each group layer is three to four times the one below. The ratio is small and there are about five layers, indistinguishable from the brief's US Code numbers.
- 1905.02629, Random self-similar trees: a mathematical theory of Horton laws, 2019, 14 cites. Geometric fall-off of branch counts per order holds for random trees. A constant branching ratio says nothing about the mechanism that built the tree.
- 1303.2503, On the origins of hierarchy in complex networks, 2013, 172 cites. Real hierarchies are scored on treeness and feedforwardness; most are not clean trees. If facts have shared children, N(d) is not a tree width.
- 1203.0788, Evolution of Wikipedia's category structure, 2012, 34 cites. Mostly stable, with periodic reorganizations. Levels get redrawn, so a depth index is not stable in time.
- 2406.05185, Tree balance in phylogenetic models, 2024, 9 cites, with 1302.1440, Five statistical questions about the tree of life, 2013, 26 cites. Real trees are imbalanced; one N(d) averages over very different subtrees.

## Theme 4. Telling exponential from power law in sparse data

- 0706.1062, Power-law distributions in empirical data (Clauset, Shalizi, Newman), 2007, 9083 cites. Fit by maximum likelihood, test fit, compare rivals by likelihood ratio. Five or six levels give no power to reject either shape.
- 1801.03400, Scale-free networks are rare, 2018, 883 cites. Nearly 1000 networks; only 4 percent show strong power-law evidence once the log-normal is a rival. A claimed exponential needs a rival fit, not an analogy.
- 1208.3524, Power-law distributions in binned empirical data, 2012, 284 cites. Binning, which is what levels are, degrades shape discrimination.

## Theme 5. Scaling with population is scope

- 1604.07876, Explaining the prevalence, scaling and variance of urban phenomena, 2016, 128 cites. The diversity of factors present in a city grows logarithmically with population.
- 1210.7335, Professional diversity and the productivity of cities, 2012, 112 cites, and 1405.3202, The systematic structure and predictability of urban business diversity, 2014, 59 cites. Distinct occupations and business types grow sublinearly with population. Bottom-level breadth is a population effect.
- 1807.07887, Complex economic activities concentrate in large cities, 2018, 509 cites. Which activities exist depends on city size; bottom types are indexed by scope, not depth.
- 1804.10312, Emergence of integrated institutions in self-governing communities, 2018, 36 cites. 5000 online communities; rules grow in number and breadth with population.
- 1301.1674, Constructing cities, deconstructing scaling laws, 2013, 437 cites, and 1604.02872, Is this scaling nonlinear?, 2016, 132 cites. Exponents change with how the unit is bounded; N(d) will move with the boundary.

## Conclusion

Strongest case against the horn. Every quantitative model of type growth the API returns, from Heaps and Zipf to the urn with triggering and the urban diversity papers, gives power-law or logarithmic growth of distinct types. No abstract reports exponential growth of types at any level of a legal, taxonomic or organizational hierarchy. The one body of work showing a constant ratio per level, Dunbar-style layers and Horton laws, has small ratios, about five levels, and a proof that random trees produce the same pattern.

Where it genuinely bites. Measurability: real hierarchies are not trees (1303.2503), levels get redrawn (1203.0788, 1204.3769), and trees are imbalanced (2406.05185), so N(d) is hard to define. Inference: with five or six depth values, Clauset-style tests cannot separate exponential from power law from log-normal (0706.1062, 1801.03400, 1208.3524).

Where it only measures time or population. The legal growth papers (2005.07646, 2101.11284, 1501.05237) and all urban papers measure growth in years or headcount. None gives a depth profile. They refute "law grows exponentially in time" and "bottom counts are intrinsic", not "N(d) is exponential in d".

Decisive measurement. Take one codified corpus with a fixed level scheme (the US Code or the UDC). Count distinct types per level at several dates. Normalize bottom counts to population or to the regulated base to hold scope fixed. Fit exponential, power-law and log-normal to the level profile with likelihood ratios, the Clauset, Shalizi, Newman procedure. Falling ratios across levels reject a pure horn. A ratio stable in time but falling across levels shows saturation, not exponential growth.
