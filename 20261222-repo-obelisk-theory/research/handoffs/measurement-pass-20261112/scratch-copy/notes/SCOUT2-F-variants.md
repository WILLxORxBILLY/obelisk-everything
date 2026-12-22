# Scout 2F: populations and learners taking in new variants (agent-written, 12 November 2026)

Scope: two records, scored against the eight criteria in SCOUT2-BRIEF.md. No dataset downloaded,
nothing run. Read depth is marked on every claim: [FULL] whole paper or whole main text,
[PART] the passages carrying the result, [ABSTRACT], [MEMORY] recollection not checked.
Queries: em/q_scout2f2.txt (14 queries, tag scout2f2; results raw/em_scout2f2.out). The arXiv index
was weak for the biology, so the biology was read through PubMed and PubMed Central.
The web-search connector ran out of credits partway through, so open-data landing pages were NOT
checked; every data-availability line below is [MEMORY] or "not checked".

## Findings first

1. Evolution experiments give the cleanest IDENTICAL-PROBE evidence found in any family so far,
   and it comes out on the HARDENING side: the same mutation is less beneficial (or turns harmful)
   in fitter backgrounds. The best single record is the yeast insertion panel: about 94 identical
   insertion mutations put into 42 background strains in 6 environments; the share of those
   mutations that are beneficial in a strain runs from 0% to 63% and falls as the strain's growth
   rate rises (significant in 10 of 12 regressions). Backgrounds are meiotic segregants, so their
   fitness was set by the lottery of a genetic cross, not by the probes. [PART, Ardell et al. 2024]
2. The other sign is real but rarer: a minority of mutations gain from fitter backgrounds
   (Khan 2011: one mutation's interactions went the opposite way; Johnson 2019: "a few mutations"
   such as one in KRI1); potentiation (the citrate trait) opens wholly new routes; the 60,000-generation
   resequencing finds "at least ~16 missed opportunities", a statistical sign that earlier mutations
   open later paths. So criterion 8 is met in the family, but softening is the exception.
3. The fate of individual arrivals is tracked directly. In 60,000 generations of the long-term
   E. coli lines, a mutation that has reached detectable frequency fixes with roughly the probability
   expected if it were neutral among its competitors, and even in the most-hit genes the fixation
   probability "rarely rises above 80%". This is a genuinely MID-RANGE sent-back share (criterion 3),
   and it did not visibly rise in later generations ("substantially lower, even when restricted to
   mutations that arose in later generations"). That is a point AGAINST a simple hardening of the
   realised share, because clonal interference, not the store, sets it. [FULL main text, Good 2017]
4. Forgetting has no good counterpart. In a constant environment fitness does not leak; the
   population keeps its gains (12 lines still rising at 50,000 to 60,000 generations). Loss of
   unused functions is a different quantity (fitness in an environment that is absent), and one
   study found it did not occur for anaerobic growth after 30 years. Plainly: in this record only
   the taking-in side of the law can be tested.
5. Trained networks show the hardening sign strongly (loss of plasticity, warm-start penalty,
   critical periods) and the other sign is ordinary (transfer). But every gradient is applied, so
   "sent back" is not literal. The defensible readings are weak (see section 2.4). This record
   illustrates "what is taken in changes later uptake"; it is not a test of a sent-back share.
6. Neither record has a statute or hard capacity that blocks later arrivals by definition, but in the
   evolution record the outcome is partly fixed by arithmetic: fitness is measured RELATIVE to the
   current population, so a fixed absolute gain is worth less against a fitter competitor. That is
   the strongest objection (section 3).

## 1. Evolution experiments

### 1.1 Mapping
- Place: one evolving asexual population (or one genetic background, in the probe experiments).
- Arrival: a new mutation (or, in probe experiments, a mutation put in by the experimenter).
- Taken in: the mutation spreads and fixes (realised), or is beneficial in that background (potential).
- Sent back: the mutation is lost (drift, clonal interference), or is neutral/harmful in that background.
- Store: adaptation already accumulated, measured as fitness relative to the founding ancestor.
- Unit: one mutation; window: generations (one transfer of a serial culture is about 6.6 to 8 generations).

### 1.2 Identical probes (same mutation, backgrounds of different fitness)
- Khan et al. 2011 (Science 332:1193; doi 10.1126/science.1203801). E. coli, the first five mutations
  to fix in one long-term line, all 32 combinations built. "The larger the expected benefit, the more
  negative the epistatic effect"; diminishing returns, "although interactions involving one
  particular mutation had the opposite effect". Sign epistasis rare. [ABSTRACT]
- Chou et al. 2011 (Science 332:1190; doi 10.1126/science.1203799). Methylobacterium, four beneficial
  alleles; for three of four the benefit "consistently decreased when they were introduced onto more
  fit backgrounds". [ABSTRACT]
- Kryazhimskiy et al. 2014 (Science 344:1519; doi 10.1126/science.1250939). Yeast. Three loss-of-function
  knockouts (plus a control) put into all 13 sequenced founders, the ancestor and four more clones; the
  benefit of each knockout fell with background fitness, with "no idiosyncratic epistatic interactions
  specific to particular genotypes". [FULL main text] Effect sizes per knockout are in figures/
  supplement, not read.
- Wünsche et al. 2017 (Nat Ecol Evol 1:61; doi 10.1038/s41559-016-0061). E. coli genotypes from
  successive steps of one trajectory, evolved in replicate; declining adaptability "best explained by a
  decrease in the size of available beneficial mutations", i.e. same mutations, smaller benefit.
  [ABSTRACT]
- Johnson et al. 2019 (Science 366:490; doi 10.1126/science.aay4199). 1147-plasmid insertion library;
  710 mutations measured in 18 segregants, then a 91-mutation library (plus 5 neutral controls) in 163
  segregants spanning a 22.5% fitness range. 64.4% of the 710 had no detectable effect anywhere. The mean
  effect falls with background fitness (p = 0.03 in the large library); the most frequent single-mutation
  pattern is "increasing cost" (same mutation more harmful in fitter backgrounds), some cross zero
  (beneficial in the least fit, harmful in the fittest), "a few mutations exhibit the opposite pattern".
  Background fitness explains on average 27.8% of a mutation's variation across backgrounds where it
  has power (64 of 80 mutations). [PART]
- Ardell et al. 2024 (Science 386:87; doi 10.1126/science.adn0753). About 94 non-reference insertions
  (plus 5 neutral reference), 42 segregant backgrounds, 6 environments (2 temperatures x 3 pH). Per strain
  the share beneficial ran 0% to 63% and the share deleterious 0% to 59%; 31 to 63 of 94 mutations change
  sign across backgrounds within one environment; the share beneficial rises and the share deleterious
  falls in slower-growing strains, significant in 10 of 12 regressions. The slope of each mutation's
  effect on background growth rate is nearly the same across environments; the environment sets one
  number, the "pivot" growth rate at which most mutations switch sign. [PART]
- Bakerlee et al. 2022 (Science 376:630; doi 10.1126/science.abm4774). All combinations of 10 missense
  mutations (1024 genotypes) in 6 environments; the global fitness-correlated trend emerges from many
  specific pairwise interactions. [ABSTRACT]
- Couce et al. 2024 (Science; PMID 38271521). Insertion mutations in every gene, in E. coli clones spanning
  50,000 generations; "the beneficial tail declined sharply" while the deleterious fraction changed
  little. [ABSTRACT]
- Couce and Tenaillon 2015 (Front Genet 6:99; doi 10.3389/fgene.2015.00099): re-analysis across virus,
  bacteria and yeast datasets finds the same inverse dependence of adaptability on fitness, with "little
  if any degree of idiosyncrasy across systems". [ABSTRACT]

How common is each sign: across these studies most mutations follow diminishing returns or increasing
cost; a minority are flat; a few go the other way. No study read gives a pooled share of "opposite-sign"
mutations; Johnson 2019 Fig. 4A (histogram of slopes) would give it. Not read.

### 1.3 Replicated histories from a reset
- Kryazhimskiy 2014: 432 lines diversified 240 generations; 64 founders chosen to span fitness; 10
  replicates each (640 lines), 500 generations at large size. Mean gain 3.3% at 250 and 6.6% at 500
  generations. Variance in gain: founder identity 34% (250 gen) / 50% (500 gen); of that, founder FITNESS
  explains 31% / 46% and specific genotype only 3% / 4%. Lower-fitness founders adapt faster. Numbers of
  putatively functional mutations did NOT differ between founders (so the slowdown is smaller effects,
  not fewer arrivals taken in). [FULL main text]
- Wünsche 2017: as above, E. coli founders from one trajectory. [ABSTRACT]
- Wiser, Ribeck and Lenski 2013 (Science 342:1364; doi 10.1126/science.1243357): 12 E. coli lines,
  50,000 generations; mean fitness fits a power law, increasing without a visible bound; derived from
  clonal interference plus diminishing returns. [ABSTRACT]
- The long-term lines are frozen every 500 generations, so any point can be revived and re-run
  (a "reset"). [FULL main text, Good 2017]

### 1.4 The other sign: potentiation and contingency
- Blount, Borland and Lenski 2008 (PNAS 105:7899; doi 10.1073/pnas.0803151105). Aerobic citrate use
  evolved in 1 of 12 lines by 31,500 generations. Replays: no citrate users among 8.4 x 10^12 ancestral
  cells nor among 9 x 10^12 cells from 60 clones of the first 15,000 generations; later clones were
  significantly more likely to re-evolve it; a potentiating change arose by 20,000 generations. [ABSTRACT]
- Good et al. 2017 (Nature 551:45; doi 10.1038/nature24287): some genes are hit early and almost never
  late, others the reverse; under-dispersion across lines amounts to "at least ~16 missed opportunities"
  (p ~ 0.003), evidence that earlier mutations open later routes. Purely statistical. [FULL main text]
- How common: one dramatic case (citrate) in 12 lines over 30,000+ generations; statistical signs of
  contingency in a minority of genes. Diminishing returns dominates the fitness-level picture.
  [inference from the above]

### 1.5 Direct tracking of arriving mutations
- Levy et al. 2015 (Nature 519:181; doi 10.1038/nature14279). About 500,000 barcoded yeast lineages,
  two replicates, about 168 generations, bottleneck about 7 x 10^7 cells. About 5% of lineages gained an
  established beneficial mutation; about 25,000 beneficial mutations of >2% effect established by
  generation 112 in one replicate. "Most beneficial mutations will drift to extinction before
  establishing." Key for this question: a mutation of benefit s that arises after the population mean
  fitness has risen by about s can no longer establish; the time limit is shorter for small s. So the
  bar for being taken in rises as the population improves, and mutations under about 2% are almost
  all sent back. [FULL main text]
  Share sent back: by drift alone a new beneficial mutation of benefit s survives with probability of
  order s, so for s of 2% to 10% roughly 80% to 98% are lost (standard theory, [MEMORY], not stated as a
  number in the paper). This is above the 20% to 80% band.
- Good et al. 2017: 12 lines x 1431 metagenomic samples, every 500 generations to 60,000, median
  coverage ~50x. Conditional on reaching ~10% frequency, fixation probability is close to the
  quasi-neutral expectation (fix with probability about equal to frequency), "even when restricted to
  mutations that arose in later generations"; in the most recurrently hit genes it "rarely rises above
  80%". [FULL main text]
- Nguyen Ba et al. 2019 (Nature): repeated re-barcoding to follow lineages over longer runs. [MEMORY]
- Does the kept share change as the population adapts? Levy: the establishment bar rises with mean
  fitness within 168 generations (yes, in the hardening direction, for small-effect arrivals). Good: the
  conditional fixation share among detected mutations is roughly stable late versus early (no clear
  change). Neither study reports a share-versus-fitness curve as such.

### 1.6 Forgetting (leak)
- In the constant environment the store does not leak: fitness keeps rising through 50,000 to 60,000
  generations. [ABSTRACT, Wiser 2013; FULL main text, Good 2017]
- Loss of unused catabolic functions in 12 lines over 20,000 generations, mostly early and attributed
  to trade-offs rather than drift (Cooper and Lenski 2000, Nature). [ABSTRACT, via secondary index]
  But anaerobic fitness had NOT decayed after more than 30 years of relaxed selection (Grant et al.
  2021, Am Nat). [ABSTRACT, via secondary index]
- Conclusion: there is no clean forgetting rate in this record. Only the taking-in side can be tested.

### 1.7 Open data (not downloaded; landing pages not checked because the search connector ran out)
- Long-term E. coli metagenomic reads and code: [MEMORY] public sequence archive plus a public code
  repository; size order of terabytes of reads but processed allele-frequency tables are small.
- Yeast insertion-by-background fitness tables (Johnson 2019, Ardell 2024): [MEMORY] supplementary
  tables and a public code repository; small (thousands of rows). Licence not checked.
- Barcode lineage counts (Levy 2015): [MEMORY] supplementary data; about 500,000 lineages x ~10 time
  points. Licence not checked.
- Kryazhimskiy 2014 founder and evolved-line fitness: supplementary tables (Tables S1 to S8 listed in the
  full text). [PART]

## 2. Trained networks losing the ability to learn

### 2.1 Mapping
- Place: one network (its weights). Arrival: a new task, or a new batch of the same kind.
- Taken in: how much of it is learned (accuracy reached on the new task, or loss reduction per batch).
- Store: what earlier training left in the weights. Forgetting: loss of accuracy on earlier tasks.
- Unit: one task (or one batch); window: tasks, steps or epochs.

### 2.2 Loss of plasticity and its opposite
- Dohare et al. (arXiv 2306.13812; published 2024 in Nature). Continual ImageNet: 2000 (later 5000)
  binary tasks, 30 runs; for well-tuned backprop "performance first improves, then falls substantially,
  ending near or below the linear baseline". [PART] Exact numbers (about 89% early to about 77% by task
  2000) are [MEMORY]. Online Permuted MNIST (3 x 2000 units): accuracy rises then falls across 800
  tasks; up to 25% of units "die" after 800 tasks at step size 0.01; weight magnitude grows; effective
  rank falls. Loss is worst in small networks but present at 10,000 units per layer, and appears even
  when the task changes only every 1M examples. Continual backprop (re-initialising low-utility units)
  removes the loss; on task 5000 it beats task 1. Slowly-changing regression runs in about 15 minutes on
  a CPU. [PART]
- Ash and Adams 2020 (arXiv 1910.08475): warm-starting (train on half the data, then all) versus fresh
  start. ResNet-18 CIFAR-10: 56.2% vs 51.7% (SGD), 78.0% vs 74.4% (Adam); CIFAR-100: 41.4% vs 35.0% (Adam);
  gap shrinks when the first-round data overlaps more with the second. Shrink-and-perturb closes it. [PART]
- Achille et al. 2019 (arXiv 1711.08856): blur for the first t0 epochs; if not removed within 40 to 60
  epochs, final error up to three times the baseline; sensitivity peaks around epoch 30; high-level
  deficits (label permutation, flips) show no critical period. [PART]
- Lyle et al. 2023, Nikishin et al. 2022 (primacy bias), Sokar et al. 2023 (dormant neurons): further
  settings in reinforcement learning. [titles only]
- The other sign: forward transfer, earlier learning speeding later learning, is the ordinary
  pre-training result and is measured in continual-learning metrics (Lopez-Paz and Ranzato 2017;
  Díaz-Rodríguez et al. 2018) and in "Scaling laws for transfer" (arXiv 2102.01293). [titles only]
  Dohare's own curves show it: accuracy RISES over the first tasks before falling. [PART] So both signs
  occur, often in the same run, in sequence.

### 2.3 Trade-off and forgetting rate
- Kalajdzievski 2024 (arXiv 2401.05605): when fine-tuning a 7-billion-parameter model, forgetting is a
  linear function of fine-tuning loss (R^2 0.945 and 0.974 on two datasets), and both follow power laws
  in the number of parameters tuned and the number of steps. [PART] So forgetting tracks how much was
  taken in, not elapsed time; a single exponential rate is not what is reported.
- Toneva et al. 2019 (arXiv 1812.05159): per-example "forgetting events"; 7.62% of CIFAR-100 examples are
  never forgotten; 30% of CIFAR-10 can be removed (ordered by forgetting) without loss. Even two halves of
  the same distribution forget each other when trained alternately. [PART]
- No paper read fits one forgetting rate against several ages of learning; "long memory" versus one rate
  is untested here. [inference]

### 2.4 Is there a "share sent back"?
Every gradient is applied, so no arrival is literally refused. Candidate readings, weakest last:
(a) per-example: the share of a new task's examples the network fails to learn within a fixed budget
    (or that are learned and later forgotten, Toneva); measurable, but it is a performance score, not a
    gate; (b) per-unit: the share of units that are dead/dormant and so cannot take in anything (25%
    after 800 tasks); this is a property of the place, not of the arrival; (c) per-batch: the share of a
    batch's examples with near-zero loss, which contribute almost no gradient. None of these is an
    arrival being sent back in the sense of the claim. Verdict: this record illustrates "what is taken
    in changes later uptake" and supplies a mechanism story (saturation of units, growing weights),
    but cannot test a sent-back share. [judgement]

### 2.5 Reproducible on small hardware
- Slowly-changing regression: about 15 minutes per run on a CPU [PART]; Permuted MNIST with a 3-layer MLP
  is laptop-scale; Continual ImageNet (32x32 downsampled, 2000 tasks x 30 runs) needs a GPU for reasonable
  time. Code is public [MEMORY: a public repository accompanying the Nature paper]. Ash and Adams and
  Achille use CIFAR-scale models, single-GPU. Nothing was run.

### 2.6 Rule or hard capacity?
No rule; but a network has finite capacity, and the dead-unit route is close to "kept work blocks later
work by construction" (a unit driven into the zero region of its activation cannot learn). Continual
backprop shows the loss is not forced by capacity: reset the useless units and plasticity returns.

## 3. Strongest objections

Evolution: "fitter backgrounds give smaller benefits" is partly built into the measure. Fitness is
measured relative to a competitor, and selection on a growth rate has a ceiling; in Fisher's geometric
model, and in the Reddy-Desai regression-to-the-mean account, diminishing returns follow generically from
having moved toward an optimum. So the hardening sign may be a known answer of the bookkeeping, not
evidence about boundaries. Second, the realised sent-back share (fixation) is set mainly by drift and
clonal interference, i.e. by the size of the arrival and by competing arrivals ("kind of arrival" and
"watching"-like crowding), which Levy shows directly. Third, there is no forgetting.

Networks: there is no sending back at all; the "share" has to be invented, and every candidate
reading is a score on a continuum. And loss of plasticity depends heavily on optimiser settings (step
size, weight decay, resets), so the sign is a property of the training recipe as much as of the place.

## 4. Scores against the eight criteria

Scale: yes / partly / no.

| Criterion | Evolution experiments | Trained networks |
|---|---|---|
| 1 Identical probes | YES. Same mutations built into many backgrounds (94 x 42 x 6; 91 x 163; 5 knockouts x 18) | YES. Same task family, same batches, under full control |
| 2 Store varies for unrelated reasons | YES. Segregant backgrounds set by meiosis; founders chosen to span fitness | YES. Store set by the experimenter (number of prior tasks, warm vs fresh) |
| 3 Mid-range sent-back share | PARTLY. Share of probes not beneficial runs 37% to 100% per strain (Ardell); realised loss of detected mutations about 20% to 80%; new mutations >80% lost | NO literal share |
| 4 Not fixed by a rule | PARTLY. No statute or capacity, but relative fitness and an optimum make diminishing returns generic | PARTLY. Finite units; dead units block by construction; but resets show it is not forced |
| 5 Both sides measured | PARTLY. Barcodes see arrivals that establish; arrivals lost before establishing are inferred, not counted; probe panels measure every probe's effect | NO. Arrivals and uptake are measured; "sent back" is not defined |
| 6 Time-resolved, quiet spells, forgetting | PARTLY. Excellent time series (every 500 gen, 60,000 gen), but no leak to measure | YES for time; forgetting measured, but as interference from new learning, not decay over quiet spells |
| 7 Many places or resets | YES. 640 lines; 12 lines x frozen samples; 42 to 163 backgrounds | YES. 30 runs x thousands of tasks, cheap |
| 8 Both signs occur | YES, but lopsided (diminishing returns dominant; potentiation rare) | YES (transfer early, loss of plasticity later) |

Better of the two: evolution experiments, specifically the identical-probe panels (Ardell 2024 and
Johnson 2019), because they give a real share (beneficial versus not) of identical arrivals across
places whose store was set by a lottery.

## 5. Smallest decisive analysis (evolution, probe panels)

Take the published mutation-by-background-by-environment fitness table (about 94 insertions x 42
segregants x 6 environments). For each background-environment cell, call each probe "taken in" if its
effect is significantly positive and "sent back" otherwise, giving a share r per cell. Regress r on the
background's growth rate (the store) in each environment, and compare four fits: (i) r rises linearly
with the store (the hardening law with r = s after rescaling); (ii) r falls (softening); (iii) r is flat;
(iv) r is set by the probe, not the place (a mixed model with probe and background effects, asking
which explains more variance; the paper's own numbers say background fitness explains about 28% and
specific loci about 48% of a probe's variation). The decisive question is not the sign (the paper
already shows hardening in 10 of 12 regressions) but the SHAPE: does r rise as a straight line through
the pivot, as the hardening law needs, or as a step at the pivot? Then repeat on the Johnson 2019 panel
(91 x 163) as an independent replicate. This is a few thousand rows, no lab work, and it tests the
taking-in side only. It cannot test forgetting.

## Not checked
- Open-data landing pages, licences and sizes for every dataset above (search connector out of credits).
- Exact numbers in Dohare et al. Nature 2024 (only the arXiv text was read, and without the figures).
- Johnson 2019 Fig. 4A slope histogram (the share of probes with the opposite sign).
- Khan 2011, Chou 2011, Wünsche 2017, Bakerlee 2022, Couce 2024 beyond abstracts.
- Nguyen Ba 2019 re-barcoding, Blundell 2019, Venkataram 2016 (fitness of barcoded adaptive clones).
- Whether any study reports the establishment share of NEW mutations as a function of population
  fitness over long runs (the barcode studies stop at a few hundred generations).
- Reverse-evolution and compensatory-evolution literature as a possible forgetting analogue.
- Primacy-bias, dormant-neuron and transfer-scaling papers beyond titles.
