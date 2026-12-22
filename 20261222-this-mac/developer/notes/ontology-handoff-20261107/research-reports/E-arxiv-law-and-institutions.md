# E. arXiv: law and institutions

Agent-written, 2026-11-07. Sources: arXiv only, found through alphaXiv, Lune and the arXiv API, each id confirmed on arxiv.org. "Full" means full text read in part or whole. "Abs" means abstract only.

## 1. Katz, Coupette and colleagues

Complex Societies and the Growth of the Law, arXiv:2005.07646 (full, selected sections). US Code 1994 to 2018: tokens 14.0M to 21.2M (+51%), hierarchy nodes 452K to 828K (+83%), cross-references 58.0K to 88.6K (+53%). Germany: +64%, +34%, +81%. Law is modelled as a hierarchy graph (tree of titles, chapters, sections, subsections) plus a reference graph. Growth is about 1.5x in 25 years, near linear. Hierarchy nodes are counted in total, not per level. Hierarchy and cross-references act as substitutes: Americans add structure, Germans add references.

Measuring Law Over Time, arXiv:2101.11284 (full, selected sections). Adds the CFR and German regulations, 1998 to 2019. US regulations: tokens 43.9M to 84.3M (+92%), nodes 1.4M to 2.7M (+91%), references +159%. USC nodes grew about 4% a year to 2010, then 2%. In- and out-degree distributions are plotted log-log but not fitted. US in-degree is more skewed than out-degree; Germany the reverse. The reference graph is "rocket" shaped: a large in-only component of much-cited sections, a small out-only component. Statutes sit above regulations, so references are upward, downward or lateral. No per-level counts.

Properties of the United States Code Citation Network, arXiv:0911.1751 (full). 59,988 sections; largest component 34,674 nodes, 85,921 edges. Power law plausible for out-degree (alpha 3.5, p = 0.58, one decade of range) but not in-degree (alpha 2.68, p = 0.084). Degree per word is log-normal both ways. Companion: arXiv:1003.4146 (abs).

A Century of Evolution in the Complexity of the US Legal Code, Jeong, Holehouse, Yoon, Kempes, West, Youn, arXiv:2507.14342 (structured summary of the full text, not the PDF). US Code 1926 to 2023. Hierarchy trees from 1994: maximum depth 11 levels, with per-title depth, breadth, leaf count and branching factor. Growth is mostly breadth, not depth. Heaps' law holds, beta about 0.47. Vocabulary entropy falls over time. This is the only arXiv source with level-by-level tree metrics.


## 2. Citation networks and fan-out

- 0911.1751 above: in-degree is the heavier tail, driven by a few hubs (26 USC 501, 5 USC 552).
- Leicht, Clarkson, Shedden, Newman, arXiv:0706.0015 (abs): US Supreme Court citations; community structure, no degree result in the abstract.
- Ovcharov, arXiv:2605.15362 (abs): 100.7M Ukrainian decisions, 502M edges, degree power law alpha 1.57. Alpha below 2 is unusual; treat with care.
- Kojaku et al., arXiv:2501.15552 (abs): US case law citations behave like science and patents; heavy-tailed delayed recognition.
- Lee et al., arXiv:2410.04493 (abs): 4M US opinions 1800 to 2000; case volume grows faster than population, exponent 1.7.

Implication. Where in-degree is heavy-tailed and out-degree is not, most downward fan-out passes through a few hub rules. A per-level count then rests on a handful of nodes. That matches the very uneven ratios in the Kelsen count.

## 3. Institutional grammar

- Frantz and Siddiki, IG 2.0 Codebook, arXiv:2008.08937 (abs); Frantz, IG Parser, arXiv:2505.13393 (abs). Regulative and constitutive statements, three levels of expressiveness. No counts.
- Brandsma et al., arXiv:2505.00479 (abs): regulatory statements in 180,000 EU acts, 1952 to 2023, 80 to 84% accuracy. Built for regulatory density; no counts in the abstract.
- Frey and Sumner, arXiv:1804.10312 (abs): 5,000 Minecraft communities; rules grow in number and scope with size.
- Van Koevering, Liu, Kleinberg, arXiv:2609.38433 (abs): subreddit rules 2011 to 2023; scale predicts rule adoption; one-way bureaucratization.

No arXiv paper counts rules per hierarchical level in a polity or an organization.

## 4. Norm hierarchies

- Haeusler and Rademaker, arXiv:1803.07543 (abs): Kelsen plus intuitionistic description logic; validity as a logical relation, no counts.
- Esterhuyse, Muller, van Binsbergen, JustAct, arXiv:2502.00138 (abs): laws, consents and agreements as layered policy.
- Norm emergence review, arXiv:2412.10609 (abs); Social Practices formalization, arXiv:2206.06088 (abs); institutional power versus ability, arXiv:2610.37342 (abs).

These formalize validity, not concretization. None predicts how many rules a norm spawns.

## 5. Horn versus cone with six points

- Clauset, Shalizi, Newman, arXiv:0706.1062 (full, selected sections). With n near 100, power law, log-normal and exponential cannot be told apart (their Fig. 4.1). With ample data the exponential is the easiest alternative to reject; log-normal against power law is nearly hopeless. Their likelihood-ratio test reports when data are insufficient.
- Broido and Clauset, arXiv:1801.03400 (abs): about 4% of some 1,000 networks are strongly scale-free.
- Voitalov et al., arXiv:1811.02071 (abs): regularly varying tails, consistent estimators.
- Serafino et al., arXiv:1905.09512 (abs): finite size hides power laws.
- Virkar and Clauset, arXiv:1208.3524 (abs): binning loses power. Gerlach and Altmann, arXiv:1904.11624 (abs): correlated data inflate rejections. Goldstein, Morris, Yen, cond-mat/0402322 (abs): log-log line fits are biased.

Applied. Six levels are six points. By the CSN standard that is not a test. Worse, horn (log N linear in d) and cone (log N linear in log d) differ only if d has a metric. With ordinal levels 1 to 6, log d spans 1.8 while log N spans about 11 decades, so a cone fit needs an exponent near 15. That is a horn relabelled. The question is undecidable until depth is measured, not ranked.

## Verdict

Untouched above the document: no arXiv paper counts instruments per Kelsen level. Weakened inside the document: degrees are log-normal (0911.1751), growth is 1.5x in 25 years (2005.07646), trees grow in breadth with maximum depth 11 (2507.14342), vocabulary follows Heaps' law with beta 0.47. Consistent on unevenness: heavy-tailed in-degree means a few hubs carry the fan-out.

One measurement: node count per depth level in the US Code and CFR hierarchy trees (Jeong et al. data, 1994 to 2023, 11 levels), joined to the reference graph of 2101.11284 so each regulation hangs under the section that authorizes it. Fit log N against depth with the CSN likelihood ratio, exponential against power law. Eleven or more metric levels is the first count that can tell horn from cone.

