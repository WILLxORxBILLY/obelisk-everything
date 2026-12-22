# Lead session's own working synthesis (agent-written, 2026-11-11; before reader notes came back)

Status: my own reasoning plus three papers I read in part. To be checked against the eight
reader files (ACT-H, ACT-M, ACT-N, SURF, LAWS, PLACE, SRC-1, SRC-2) before anything is reported.

## Papers I read myself
- Lynn, Cornblath, Papadopoulos, Bertolero, Bassett 2021, "Broken detailed balance and entropy
  production in the human brain", arXiv 2005.02526. [PART: abstract, sections II to VI,
  appendices E to H]. Method: coarse-grain a multivariate activity series into k states by
  hierarchical clustering; count transitions; entropy production = sum P_ij log(P_ij/P_ji).
  Coarse-graining can only lower it, so any positive value is a lower bound. Brain is near
  balance at rest; motor task 20x rest; high memory load 2x low load. Works on any multivariate
  time series; needs every transition seen at least once (k=8 pooled, k=3 per subject).
- Nartallo-Kaluarachchi, Asllani, Deco, Kringelbach, Goriely, Lambiotte 2024, "Broken detailed
  balance and entropy production in directed networks", arXiv 2402.19157. [PART: sections I,
  III, IV, V, VI, start of VII]. Entropy production of walks/OU/Ising on a network grows with
  how directed and hierarchical the network is (irreciprocity, trophic directedness,
  non-normality). 97 real networks. A first-order autoregressive fit to a multivariate series
  gives both an entropy production rate and a directed network with TROPHIC LEVELS (a height
  read from net flow direction, no reader). Applied to brain imaging and NYSE prices.
- Heaberlin & DeDeo 2016, "The evolution of Wikipedia's norm network", arXiv 1512.01725.
  [PART: sections 1 to 5, appendices A, B]. 1,976 norm pages, 17,235 links, 15 years. Core norms
  (neutral point of view 2001, verifiability 2003, consensus 2004 ...) were written when the
  population was under 3% of its peak, dominate the network and persist: "highly conservative".
  Pages self-tag as policy / guideline / essay / proposal (graded expectation of adherence).
  Editors cite norms on talk pages to settle disputes. Centrality tracks number of editors
  (r=0.72) far better than page views (r=0.32).

## Ideas to test against the readers' notes
1. Every sign-blind stand-in is a second moment, a response, or a dependence measure; none is a
   mean of signed positions. Activation cannot be had by averaging stances.
2. One abstract form covers four routes: how much what actors do depends on where A stands,
   whichever way. Apathy = independence. Routes: (i) unsigned differential response to
   disturbances bearing on A (event-study; the control-theory "test for the controlled
   variable"); (ii) second-order recognition (what actors take co-actors to be oriented by;
   coordination-game elicitation; invocation of A as a warrant by both sides); (iii) unsigned
   second moment of stance with an explicit apathy mass (importance, don't-know share, two-sided
   stakes); (iv) priced consequentiality (conditional prices, implied volatility at event dates).
   Killers: tracks raw mention volume (then it is attention); tracks net support (then valence);
   equal for a placebo statement; nonzero where A is known not to be in force.
3. Accept/reject records make "arrives = sent back + taken in" an accounting identity. The
   testable content is elsewhere: reflectance rising with cumulative absorbed work at a patch
   (hardening), reflectance by height, interior change proportional to absorbed not arrived, a
   ceiling, a threshold. A real conservation test needs a common currency for "sent back".
4. Systems with an explicit, written, fixed A and complete records of every arrival and its
   fate: Wikipedia (five pillars; policy/guideline/essay tags; full revision and revert history),
   open-source projects with charters, on-chain governed organisations, legal systems with a
   written constitution. Legal hierarchy of norms (constitution > statute > regulation) is a
   ready-made height; review outcomes are a ready-made compatibility label.
5. Flows between fixed places test balance directly: detailed balance means n_ij = n_ji.
   Net flow direction gives an order, hence trophic level (height) and an input for the
   order-only cone test. Any sustained net circulation rules out all three relaxational lattice
   laws as sufficient.
6. (c) versus (a)/(b) is a conservation question; watch for closure artefacts in share data.
   (a) versus (b) is potential versus mobility: not identifiable from a stationary profile alone;
   needs the field measured independently, a relaxation after a kick, or flow records.
7. "Threshold" may be a rate threshold (arrivals faster than the interior can rework) rather
   than a level threshold. Level thresholds give critical slowing down beforehand; rate-induced
   and noise-induced ones need not. (Ashwin et al. 2012, arXiv 1103.0169, abstract only so far.)
8. A known-answer calibration domain outside human society: tissue patterning, where local
   regulation reading a gradient (c-like) and transport/sorting (a-like) are both known
   mechanisms with public time-course data. Run the law-discrimination procedure there first.
9. Convergence test for activation: two unrelated routes on the same A and windows must agree
   with each other more than either agrees with mention volume or with net support.
